// @license magnet:?xt=urn:btih:1f739d935676111cfff4b4693e3816e664797050&dn=gpl-3.0.txt GPL-3.0-or-later
// SPDX-License-Identifier: GPL-3.0-or-later
//
// Search page, from the index that Pagefind writes after the site is built.
// The search lives in the address, as in ?q=bach&type=composer, so that the
// form of the home page can start one and a search can be bookmarked.  The
// results follow the words as they are typed, and the address follows the
// results in place of the current entry of the history.  A filter adds an
// entry, and a filter, Enter, or the Back button keeps the entry that it
// shows, so that the words typed next go into a new entry and Back returns
// to the kept one.  The links of the language menu lead to the same
// search in each language, without the filters, whose values are names in
// the language of the page.  The links under the box switch between the
// categories of pages, each with the number of its results, and the filters
// narrow down the pieces.  A search for pieces needs no words when a filter
// is chosen.  The pieces come in the order of Pagefind, the best match
// first, and the other categories by their number of pieces, the most first.

const perPage = 20;

// Pause after the last key before the search starts, in milliseconds.
// Each key loads at once the parts of the index that the words need.
const typingPause = 150;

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

// Message NAME from the data attributes of NODE, in the language of the
// page, with each {key} replaced by the value of key in VALUES
const message = (node, name, values = {}) =>
  node.dataset[name].replace(/\{(\w+)\}/g, (_, key) => values[key]);

// Noun of the category of LINK after the number COUNT
const noun = (count, link) =>
  count === 1 ? link.dataset.one : link.dataset.other;

window.addEventListener("DOMContentLoaded", async () => {
  const form = document.getElementById("search-form");
  const status = document.getElementById("search-status");
  const box = document.getElementById("search-filters");
  const list = document.getElementById("search-results");
  const pager = document.getElementById("search-pages");
  const languages = [...document.querySelectorAll(".languages a")];
  const links = [...document.querySelectorAll("#search-categories a")];
  const labels = Object.fromEntries(
    links.map((link) => [link.dataset.category, link.textContent]),
  );
  const type = new URLSearchParams(window.location.search).get("type");
  const category = Object.hasOwn(labels, type)
    ? type
    : links[0].dataset.category;
  const linkOf = (key) => links.find((link) => link.dataset.category === key);
  const plural = linkOf(category).dataset.plural;
  const selects = [...document.querySelectorAll("#search-filters select")];

  // Words of the search in the address
  const words = () =>
    (new URLSearchParams(window.location.search).get("q") || "").trim();

  // Links of the language menu to the search in the address, without its
  // filters
  const keepSearch = () => {
    const same = new URLSearchParams(
      [...new URLSearchParams(window.location.search)].filter(
        ([name]) => name === "q" || name === "type",
      ),
    );
    for (const link of languages) {
      link.search = same.toString();
    }
  };

  form.elements.q.value = words();
  form.elements.type.value = category;
  keepSearch();
  if (!form.elements.q.value) {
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
    status.textContent = message(status, "missing");
    return;
  }

  // Number of the latest search, so that an earlier one that ends after it
  // draws nothing
  let latest = 0;

  // Results of the search in the address, drawn at once when every search
  // that they need has ended
  const show = async () => {
    const run = ++latest;
    const params = new URLSearchParams(window.location.search);
    keepSearch();
    const query = words();
    const chosen = Object.fromEntries(
      selects.map((select) => [
        select.name,
        category === "piece" ? params.get(select.name) || "" : "",
      ]),
    );
    const filtered = Object.values(chosen).some(Boolean);

    // Filters of a search in the category, without the filter EXCEPT
    const filtersBut = (except) => ({
      category,
      ...Object.fromEntries(
        Object.entries(chosen).filter(
          ([name, value]) => value && name !== except,
        ),
      ),
    });
    const term = query || null;
    const searching = Boolean(query) || filtered;
    const sort = category === "piece" ? {} : { sort: { pieces: "desc" } };
    const search = searching
      ? await pagefind.search(term, { filters: filtersBut(), ...sort })
      : null;

    // Values of each filter of the pieces that the other filters leave,
    // with the number of pieces of each
    const counts =
      category === "piece"
        ? await Promise.all(
            selects.map(async (select) => {
              if (!searching) {
                return everything[select.name];
              }
              if (chosen[select.name]) {
                const filters = filtersBut(select.name);
                return (await pagefind.search(term, { filters })).filters[
                  select.name
                ];
              }
              return search.filters[select.name];
            }),
          )
        : [];

    // One page of the results
    const total = searching ? search.results.length : 0;
    const pages = Math.max(1, Math.ceil(total / perPage));
    const asked = Number.parseInt(params.get("page"), 10) || 1;
    const page = Math.min(pages, Math.max(1, asked));
    const first = (page - 1) * perPage;
    const shown = searching
      ? await Promise.all(
          search.results
            .slice(first, first + perPage)
            .map((result) => result.data()),
        )
      : [];
    if (run !== latest) {
      return;
    }

    // Links to the categories, each with the number of its results, which
    // for the current category counts its filters too, and the current
    // category marked as the current page
    const totals = (query ? search.totalFilters : everything).category ?? {};
    for (const link of links) {
      const key = link.dataset.category;
      const count = key === category && searching ? total : totals[key] || 0;
      link.textContent = message(form, "count", { label: labels[key], count });
      if (key === category) {
        link.ariaCurrent = "page";
        link.href = window.location.href;
      } else {
        link.href = searchUrl(form, { q: query, type: key });
      }
    }
    document.getElementById("search-categories").hidden = false;

    // Filters of the pieces, each with its values, the most pieces first
    if (category === "piece") {
      selects.forEach((select, i) => {
        select.length = 1;
        Object.entries(counts[i] || {})
          .filter(
            ([value, count]) => count > 0 || value === chosen[select.name],
          )
          .sort(([a, m], [b, n]) => n - m || a.localeCompare(b))
          .forEach(([value, count]) => {
            const selected = value === chosen[select.name];
            select.add(
              new Option(
                message(form, "count", { label: value, count }),
                value,
                selected,
                selected,
              ),
            );
          });
      });
      box.querySelector("a")?.remove();
      if (filtered) {
        box.append(
          element("a", box.dataset.clear, {
            href: searchUrl(form, { q: query, type: category }),
          }),
        );
      }
      box.hidden = false;
    }

    list.replaceChildren();
    pager.replaceChildren();
    if (!searching) {
      status.textContent =
        category === "piece"
          ? message(status, "promptPiece")
          : message(status, "prompt", { category: plural });
      return;
    }

    // Results as an ordered list that counts on from the pages before
    // it, each on a line as in the lists of pieces
    status.textContent =
      total === 0
        ? message(status, "none", { category: plural })
        : message(status, pages > 1 ? "foundRange" : "found", {
            count: total,
            noun: noun(total, linkOf(category)),
            first: first + 1,
            last: first + shown.length,
          });
    list.start = first + 1;
    for (const data of shown) {
      const item = document.createElement("li");
      item.append(element("a", data.meta.title, { href: data.url }));
      const pieces = Number(data.meta.pieces);
      const about =
        category === "piece"
          ? [data.filters.composer?.[0], data.meta.instrument]
              .filter(Boolean)
              .join(", ")
          : `${pieces} ${noun(pieces, linkOf("piece"))}`;
      if (about) {
        item.append(element("span", ` ${about}`, { className: "meta" }));
      }
      list.append(item);
    }

    const pageUrl = (number) =>
      searchUrl(form, {
        q: query,
        type: category,
        ...chosen,
        page: number > 1 && number,
      });
    if (page > 1) {
      pager.append(
        element("a", pager.dataset.previous, { href: pageUrl(page - 1) }),
        " ",
      );
    }
    if (pages > 1) {
      pager.append(message(pager, "page", { page, pages }));
    }
    if (page < pages) {
      pager.append(
        " ",
        element("a", pager.dataset.next, { href: pageUrl(page + 1) }),
      );
    }
  };

  // Search of the form, from its first page, put into the address and
  // shown.  The address goes into a new entry of the history when the
  // current entry is kept, and in place of it otherwise.  KEEP keeps the
  // entry of the search.
  let typing;
  let kept = false;
  const update = (keep) => {
    clearTimeout(typing);
    const url = searchUrl(form, Object.fromEntries(new FormData(form)));
    if (url !== window.location.href) {
      window.history[kept ? "pushState" : "replaceState"](null, "", url);
    }
    kept = keep;
    show();
  };
  form.elements.q.addEventListener("input", () => {
    clearTimeout(typing);
    const typed = form.elements.q.value.trim();
    if (typed) {
      pagefind.preload(typed);
    }
    typing = setTimeout(() => update(false), typingPause);
  });
  form.addEventListener("submit", (event) => {
    event.preventDefault();
    update(true);
  });
  for (const select of selects) {
    select.addEventListener("change", () => {
      kept = true;
      update(true);
    });
  }
  window.addEventListener("popstate", () => {
    kept = true;
    form.elements.q.value = words();
    show();
  });
  show();
});

// @license-end
