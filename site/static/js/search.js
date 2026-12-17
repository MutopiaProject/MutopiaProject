// @license magnet:?xt=urn:btih:1f739d935676111cfff4b4693e3816e664797050&dn=gpl-3.0.txt GPL-3.0-or-later
// SPDX-License-Identifier: GPL-3.0-or-later
//
// Search page, from the index that Pagefind writes after the site is built.
// The search lives in the address, as in ?q=bach&type=composer, so that the
// form of the home page can start one and a search can be bookmarked.  The
// links under the box switch between the categories of pages, each with
// the number of its results, and the filters narrow down the pieces.  A
// search for pieces needs no words when a filter is chosen.  The pieces
// come in the order of Pagefind, the best match first, and the other
// categories by their number of pieces, the most first.

const perPage = 20;

// Address of the search page with the nonempty values of PARAMS
const searchUrl = (form, params) => {
  const kept = Object.entries(params).filter(([, value]) => value);
  const base = form.action.split("?")[0];
  return kept.length ? `${base}?${new URLSearchParams(kept)}` : base;
};

const element = (tag, text, attributes = {}) => {
  const node = Object.assign(document.createElement(tag), attributes);
  node.textContent = text;
  return node;
};

// COUNT and the singular or plural noun
const counted = (count, singular, plural) =>
  `${count} ${count === 1 ? singular : plural}`;

window.addEventListener("DOMContentLoaded", async () => {
  const form = document.getElementById("search-form");
  const status = document.getElementById("search-status");
  const params = new URLSearchParams(window.location.search);
  const query = (params.get("q") || "").trim();
  const links = [...document.querySelectorAll("#search-categories a")];
  const labels = Object.fromEntries(
    links.map((link) => [link.dataset.category, link.textContent]),
  );
  const category = Object.hasOwn(labels, params.get("type"))
    ? params.get("type")
    : links[0].dataset.category;
  const plural = labels[category].toLowerCase();
  const selects = [...document.querySelectorAll("#search-filters select")];
  const chosen = Object.fromEntries(
    selects.map((select) => [
      select.name,
      category === "piece" ? params.get(select.name) || "" : "",
    ]),
  );
  const filtered = Object.values(chosen).some(Boolean);

  form.elements.q.value = query;
  form.elements.type.value = category;
  form.addEventListener("submit", (event) => {
    event.preventDefault();
    window.location.assign(searchUrl(form, Object.fromEntries(new FormData(form))));
  });
  if (!query) {
    form.elements.q.focus();
  }

  // Pagefind counts the results of each value of only the filters that it
  // has loaded, which pagefind.filters does for every filter
  let pagefind;
  let everything;
  try {
    pagefind = await import(form.dataset.pagefind);
    everything = await pagefind.filters();
  } catch {
    status.textContent = "The search index is missing.";
    return;
  }

  // Filters of a search in the category, without the filter EXCEPT
  const filtersBut = (except) => ({
    category,
    ...Object.fromEntries(
      Object.entries(chosen).filter(([name, value]) => value && name !== except),
    ),
  });
  const term = query || null;
  const searching = Boolean(query) || filtered;
  const sort = category === "piece" ? {} : { sort: { pieces: "desc" } };
  const search = searching
    ? await pagefind.search(term, { filters: filtersBut(), ...sort })
    : null;

  // Links to the categories, each with the number of its results, and the
  // current category marked as the current page
  const totals = (query ? search.totalFilters : everything).category;
  for (const link of links) {
    const key = link.dataset.category;
    link.textContent = `${labels[key]} (${totals[key] || 0})`;
    if (key === category) {
      link.ariaCurrent = "page";
      link.href = window.location.href;
    } else {
      link.href = searchUrl(form, { q: query, type: key });
    }
  }
  document.getElementById("search-categories").hidden = false;

  // Filters of the pieces, each with the values that the other filters
  // leave and the number of pieces of each, the most first
  if (category === "piece") {
    for (const select of selects) {
      let counts;
      if (!searching) {
        counts = everything[select.name];
      } else if (chosen[select.name]) {
        const filters = filtersBut(select.name);
        counts = (await pagefind.search(term, { filters })).filters[select.name];
      } else {
        counts = search.filters[select.name];
      }
      Object.entries(counts || {})
        .filter(([value, count]) => count > 0 || value === chosen[select.name])
        .sort(([a, m], [b, n]) => n - m || a.localeCompare(b))
        .forEach(([value, count]) => {
          const selected = value === chosen[select.name];
          select.add(new Option(`${value} (${count})`, value, selected, selected));
        });
      select.addEventListener("change", () => form.requestSubmit());
    }
    const box = document.getElementById("search-filters");
    if (filtered) {
      box.append(element("a", "Clear filters", {
        href: searchUrl(form, { q: query, type: category }),
      }));
    }
    box.hidden = false;
  }

  if (!searching) {
    status.textContent = category === "piece"
      ? "Type words from the title, composer, instrument, style, or " +
        "typesetter of a piece, or choose a filter."
      : `Type a name to search the ${plural}.`;
    return;
  }

  // One page of the results, as an ordered list that counts on from the
  // pages before it, each on a line as in the lists of pieces
  const total = search.results.length;
  const pages = Math.max(1, Math.ceil(total / perPage));
  const asked = Number.parseInt(params.get("page"), 10) || 1;
  const page = Math.min(pages, Math.max(1, asked));
  const first = (page - 1) * perPage;
  const shown = await Promise.all(
    search.results.slice(first, first + perPage).map((result) => result.data()),
  );
  status.textContent = total === 0
    ? `No ${plural} found.`
    : `${counted(total, category, plural)} found` +
      (pages > 1 ? `, showing ${first + 1} to ${first + shown.length}.` : ".");

  const list = document.getElementById("search-results");
  list.start = first + 1;
  for (const data of shown) {
    const item = document.createElement("li");
    item.append(element("a", data.meta.title, { href: data.url }));
    const about = category === "piece"
      ? [data.filters.composer?.[0], data.meta.instrument]
          .filter(Boolean)
          .join(", ")
      : counted(Number(data.meta.pieces), "piece", "pieces");
    if (about) {
      item.append(element("span", ` ${about}`, { className: "meta" }));
    }
    list.append(item);
  }

  const pager = document.getElementById("search-pages");
  const pageUrl = (number) =>
    searchUrl(form, { q: query, type: category, ...chosen, page: number > 1 && number });
  if (page > 1) {
    pager.append(element("a", "Previous", { href: pageUrl(page - 1) }), " ");
  }
  if (pages > 1) {
    pager.append(`Page ${page} of ${pages}`);
  }
  if (page < pages) {
    pager.append(" ", element("a", "Next", { href: pageUrl(page + 1) }));
  }
});

// @license-end
