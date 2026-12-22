// SPDX-License-Identifier: GPL-3.0-or-later

//! Search page, from the index that Pagefind writes after the site is
//! built.  The search lives in the address, as in ?q=bach&type=composer,
//! so that the form of the home page can start one and a search can be
//! bookmarked.  The results follow the words as they are typed, and the
//! address follows the results in place of the current entry of the
//! history.  A filter adds an entry, and a filter, Enter, or the Back
//! button keeps the entry that it shows, so that the words typed next go
//! into a new entry and Back returns to the kept one.  The links of the
//! language menu lead to the same search in each language, without the
//! filters, whose values are names in the language of the page.  The
//! links under the box switch between the categories of pages, each with
//! the number of its results, and the filters narrow down the pieces.  A
//! search for pieces needs no words when a filter is chosen.  The pieces
//! come in the order of Pagefind, the best match first, and the other
//! categories by their number of pieces, the most first.  The messages,
//! in the language of the page, are data attributes of the elements that
//! show them, with each {name} for a value.

use std::cell::Cell;
use std::collections::HashMap;
use std::rc::Rc;

use futures_util::future::try_join_all;
use js_sys::{Array, Function, JsString, Object};
use wasm_bindgen::prelude::*;
use web_sys::{
    Document, Element, FormData, HtmlAnchorElement, HtmlElement, HtmlFormElement, HtmlInputElement,
    HtmlOListElement, HtmlOptionElement, HtmlSelectElement, UrlSearchParams, Window,
};

use crate::dom::{self, fill};
use crate::pagefind::{Counts, Found, Hit, Options, Page, Pagefind};

/// Results on a page of results
const PER_PAGE: usize = 20;

/// Pause after the last key before the search starts, in milliseconds.
/// Each key loads at once the parts of the index that the words need.
const TYPING_PAUSE: i32 = 150;

/// Category of pages that the search finds, with its link under the box
struct Category {
    key: String,
    /// Text of the link before it counts the results
    label: String,
    link: HtmlAnchorElement,
}

/// Search page, with what it read when it loaded and the state of its
/// searches
struct Search {
    window: Window,
    document: Document,
    form: HtmlFormElement,
    words: HtmlInputElement,
    status: Element,
    categories_box: HtmlElement,
    filters_box: HtmlElement,
    list: HtmlOListElement,
    pager: Element,
    languages: Vec<HtmlAnchorElement>,
    categories: Vec<Category>,
    /// Key of the category of the page
    category: String,
    selects: Vec<HtmlSelectElement>,
    pagefind: Pagefind,
    /// Number of pages with each value of each filter, without a search
    everything: Counts,
    /// Number of the latest search, so that an earlier one that ends
    /// after it draws nothing
    latest: Cell<u32>,
    /// Whether the current entry of the history is kept, so that the next
    /// search goes into a new one
    kept: Cell<bool>,
    /// Timer that starts the search after the last key
    typing: Cell<Option<i32>>,
}

/// Starts the search page `document`, with `import` to import Pagefind
pub async fn start(document: Document, import: Function) -> Result<(), JsValue> {
    let window = web_sys::window().ok_or("no window")?;
    let form: HtmlFormElement = dom::by_id(&document, "search-form")?;
    let words: HtmlInputElement = dom::by_id(&document, "q")?;
    let status: Element = dom::by_id(&document, "search-status")?;
    let languages = dom::all(&document, ".languages a")?;
    let categories: Vec<Category> = dom::all(&document, "#search-categories a")?
        .into_iter()
        .map(|link: HtmlAnchorElement| Category {
            key: dom::data(&link, "category"),
            label: link.text_content().unwrap_or_default(),
            link,
        })
        .collect();
    let params = address_params(&window)?;
    let category = params
        .get("type")
        .filter(|key| categories.iter().any(|category| &category.key == key))
        .or_else(|| categories.first().map(|category| category.key.clone()))
        .ok_or("no category")?;

    words.set_value(&words_in(&params));
    form.query_selector("input[name=type]")?
        .ok_or("no type")?
        .unchecked_into::<HtmlInputElement>()
        .set_value(&category);
    keep_search(&languages, &params)?;
    if words.value().is_empty() {
        words.focus()?;
    }

    // Pagefind counts the results of each value of only the filters that
    // it has loaded, which Pagefind::filters does for every filter
    let loaded = async {
        let pagefind = Pagefind::import(&import, &dom::data(&form, "pagefind")).await?;
        let everything = pagefind.filters().await?;
        Ok::<_, JsValue>((pagefind, everything))
    };
    let Ok((pagefind, everything)) = loaded.await else {
        status.set_text_content(Some(&dom::data(&status, "missing")));
        return Ok(());
    };

    let search = Rc::new(Search {
        categories_box: dom::by_id(&document, "search-categories")?,
        filters_box: dom::by_id(&document, "search-filters")?,
        list: dom::by_id(&document, "search-results")?,
        pager: dom::by_id(&document, "search-pages")?,
        selects: dom::all(&document, "#search-filters select")?,
        window,
        document,
        form,
        words,
        status,
        languages,
        categories,
        category,
        pagefind,
        everything,
        latest: Cell::new(0),
        kept: Cell::new(false),
        typing: Cell::new(None),
    });

    let later: Function = Closure::<dyn FnMut()>::new({
        let search = Rc::clone(&search);
        move || search.update(false)
    })
    .into_js_value()
    .unchecked_into();
    dom::listen(&search.words, "input", {
        let search = Rc::clone(&search);
        move |_| search.typed(&later)
    })?;
    dom::listen(&search.form, "submit", {
        let search = Rc::clone(&search);
        move |event| {
            event.prevent_default();
            search.update(true);
        }
    })?;
    search.selects.iter().try_for_each(|select| {
        dom::listen(select, "change", {
            let search = Rc::clone(&search);
            move |_| {
                search.kept.set(true);
                search.update(true);
            }
        })
    })?;
    dom::listen(&search.window, "popstate", {
        let search = Rc::clone(&search);
        move |_| {
            search.kept.set(true);
            match address_params(&search.window) {
                Ok(params) => search.words.set_value(&words_in(&params)),
                Err(error) => dom::report(Err(error)),
            }
            search.redraw();
        }
    })?;
    search.redraw();
    Ok(())
}

impl Search {
    fn pieces(&self) -> bool {
        self.category == "piece"
    }

    fn category_of(&self, key: &str) -> Option<&Category> {
        self.categories.iter().find(|category| category.key == key)
    }

    /// Noun of the category `key` after the number `count`
    fn noun(&self, count: usize, key: &str) -> String {
        self.category_of(key)
            .map(|category| dom::data(&category.link, if count == 1 { "one" } else { "other" }))
            .unwrap_or_default()
    }

    /// Address of the search page with the nonempty values of `params`
    fn address(&self, params: &[(&str, &str)]) -> Result<String, JsValue> {
        let action = self.form.action();
        let base = action.split('?').next().unwrap_or_default();
        let kept = UrlSearchParams::new()?;
        params
            .iter()
            .filter(|(_, value)| !value.is_empty())
            .for_each(|(name, value)| kept.append(name, value));
        let query = String::from(kept.to_string());
        Ok(if query.is_empty() {
            base.to_owned()
        } else {
            format!("{base}?{query}")
        })
    }

    /// Options of a search in the category with the filters `chosen`, but
    /// the filter `except`, in the order of `sort`
    fn options(&self, chosen: &[(String, String)], except: Option<&str>, sort: bool) -> Options {
        Options {
            filters: std::iter::once(("category".to_owned(), self.category.clone()))
                .chain(
                    chosen
                        .iter()
                        .filter(|(name, value)| !value.is_empty() && Some(name.as_str()) != except)
                        .cloned(),
                )
                .collect(),
            sort: sort.then(|| HashMap::from([("pieces".to_owned(), "desc".to_owned())])),
        }
    }

    fn stop_typing(&self) {
        if let Some(handle) = self.typing.take() {
            self.window.clear_timeout_with_handle(handle);
        }
    }

    /// Loads the index for the words in the box and starts the search
    /// `later` after a pause
    fn typed(&self, later: &Function) {
        self.stop_typing();
        let typed = self.words.value();
        if !typed.trim().is_empty() {
            let _ = self.pagefind.preload(typed.trim());
        }
        self.typing.set(
            self.window
                .set_timeout_with_callback_and_timeout_and_arguments_0(later, TYPING_PAUSE)
                .ok(),
        );
    }

    /// Search of the form, from its first page, put into the address and
    /// shown.  The address goes into a new entry of the history when the
    /// current entry is kept, and in place of it otherwise.  `keep` keeps
    /// the entry of the search.
    fn update(self: &Rc<Self>, keep: bool) {
        dom::report(self.put_in_address(keep));
        self.redraw();
    }

    fn put_in_address(&self, keep: bool) -> Result<(), JsValue> {
        self.stop_typing();
        let form = FormData::new_with_form(&self.form)?;
        let fields = pairs(&form)?;
        let url = self.address(
            &fields
                .iter()
                .map(|(name, value)| (name.as_str(), value.as_str()))
                .collect::<Vec<_>>(),
        )?;
        if url != self.window.location().href()? {
            let history = self.window.history()?;
            if self.kept.get() {
                history.push_state_with_url(&JsValue::NULL, "", Some(&url))?;
            } else {
                history.replace_state_with_url(&JsValue::NULL, "", Some(&url))?;
            }
        }
        self.kept.set(keep);
        Ok(())
    }

    /// Shows the results of the search in the address
    fn redraw(self: &Rc<Self>) {
        let search = Rc::clone(self);
        wasm_bindgen_futures::spawn_local(async move { dom::report(search.show().await) });
    }

    /// Results of the search in the address, drawn at once when every
    /// search that they need has ended
    async fn show(&self) -> Result<(), JsValue> {
        let run = self.latest.get() + 1;
        self.latest.set(run);
        let params = address_params(&self.window)?;
        keep_search(&self.languages, &params)?;
        let query = words_in(&params);
        let pieces = self.pieces();
        // Value of each filter in the address, which only a search for
        // pieces takes
        let chosen: Vec<(String, String)> = self
            .selects
            .iter()
            .map(|select| {
                let value = if pieces {
                    params.get(&select.name()).unwrap_or_default()
                } else {
                    String::new()
                };
                (select.name(), value)
            })
            .collect();
        let filtered = chosen.iter().any(|(_, value)| !value.is_empty());
        let term = (!query.is_empty()).then_some(query.as_str());
        let found = if term.is_some() || filtered {
            Some(
                self.pagefind
                    .search(term, &self.options(&chosen, None, !pieces))
                    .await?,
            )
        } else {
            None
        };

        // Values of each filter of the pieces that the other filters
        // leave, with the number of pieces of each
        let counts = if pieces {
            try_join_all(chosen.iter().map(|(name, value)| {
                let found = found.as_ref();
                let chosen = &chosen;
                async move {
                    Ok::<_, JsValue>(
                        match found {
                            None => self.everything.get(name).cloned(),
                            Some(_) if !value.is_empty() => self
                                .pagefind
                                .search(term, &self.options(chosen, Some(name), false))
                                .await?
                                .filters
                                .remove(name),
                            Some(found) => found.filters.get(name).cloned(),
                        }
                        .unwrap_or_default(),
                    )
                }
            }))
            .await?
        } else {
            Vec::new()
        };

        // One page of the results
        let total = found.as_ref().map_or(0, |found| found.hits.len());
        let pages = total.div_ceil(PER_PAGE).max(1);
        let page =
            usize::try_from(page_number(params.get("page")).clamp(1, pages as i64)).unwrap_or(1);
        let first = (page - 1) * PER_PAGE;
        let shown: Vec<Page> = match &found {
            Some(found) => {
                try_join_all(found.hits.iter().skip(first).take(PER_PAGE).map(Hit::data)).await?
            }
            None => Vec::new(),
        };
        if run != self.latest.get() {
            return Ok(());
        }

        self.draw_categories(&query, found.as_ref(), total)?;
        if pieces {
            self.draw_filters(&query, &chosen, &counts)?;
        }
        self.list.replace_children_with_node_0();
        self.pager.replace_children_with_node_0();
        if found.is_some() {
            self.draw_results(total, pages, first, &shown)?;
            self.draw_pager(&query, &chosen, page, pages)
        } else {
            self.draw_prompt();
            Ok(())
        }
    }

    /// Links to the categories, each with the number of its results, which
    /// for the current category counts its filters too, and the current
    /// category marked as the current page
    fn draw_categories(
        &self,
        query: &str,
        found: Option<&Found>,
        total: usize,
    ) -> Result<(), JsValue> {
        let counts = if query.is_empty() {
            Some(&self.everything)
        } else {
            found.map(|found| &found.total_filters)
        };
        let totals = counts.and_then(|counts| counts.get("category"));
        let template = dom::data(&self.form, "count");
        self.categories.iter().try_for_each(|category| {
            let current = category.key == self.category;
            let count = if current && found.is_some() {
                total
            } else {
                totals
                    .and_then(|totals| totals.get(&category.key))
                    .map_or(0, |&count| count as usize)
            };
            category.link.set_text_content(Some(&fill(
                &template,
                &[("label", &category.label), ("count", &count.to_string())],
            )));
            if current {
                category.link.set_attribute("aria-current", "page")?;
                category.link.set_href(&self.window.location().href()?);
            } else {
                category
                    .link
                    .set_href(&self.address(&[("q", query), ("type", &category.key)])?);
            }
            Ok::<_, JsValue>(())
        })?;
        self.categories_box.set_hidden(false);
        Ok(())
    }

    /// Filters of the pieces, each with its values, the most pieces first,
    /// and a link that clears them when one is chosen
    fn draw_filters(
        &self,
        query: &str,
        chosen: &[(String, String)],
        counts: &[HashMap<String, u32>],
    ) -> Result<(), JsValue> {
        let template = dom::data(&self.form, "count");
        self.selects
            .iter()
            .zip(chosen)
            .zip(counts)
            .try_for_each(|((select, (_, value)), counts)| {
                select.set_length(1);
                let mut values: Vec<(&String, &u32)> = counts
                    .iter()
                    .filter(|&(option, &count)| count > 0 || option == value)
                    .collect();
                values.sort_by(|(a, m), (b, n)| n.cmp(m).then_with(|| locale_order(a, b)));
                values.into_iter().try_for_each(|(option, count)| {
                    let selected = option == value;
                    let text = fill(&template, &[("label", option), ("count", &count.to_string())]);
                    select.add_with_html_option_element(
                        &HtmlOptionElement::new_with_text_and_value_and_default_selected_and_selected(
                            &text, option, selected, selected,
                        )?,
                    )
                })
            })?;
        if let Some(link) = self.filters_box.query_selector("a")? {
            link.remove();
        }
        if chosen.iter().any(|(_, value)| !value.is_empty()) {
            let href = self.address(&[("q", query), ("type", &self.category)])?;
            let link = dom::link(
                &self.document,
                &dom::data(&self.filters_box, "clear"),
                &href,
            )?;
            self.filters_box.append_with_node_1(&link)?;
        }
        self.filters_box.set_hidden(false);
        Ok(())
    }

    fn plural(&self) -> String {
        self.category_of(&self.category)
            .map(|category| dom::data(&category.link, "plural"))
            .unwrap_or_default()
    }

    /// Prompt for a search when there is none
    fn draw_prompt(&self) {
        let prompt = if self.pieces() {
            dom::data(&self.status, "prompt-piece")
        } else {
            fill(
                &dom::data(&self.status, "prompt"),
                &[("category", &self.plural())],
            )
        };
        self.status.set_text_content(Some(&prompt));
    }

    /// Results as an ordered list that counts on from the pages before
    /// it, each on a line as in the lists of pieces
    fn draw_results(
        &self,
        total: usize,
        pages: usize,
        first: usize,
        shown: &[Page],
    ) -> Result<(), JsValue> {
        let status = if total == 0 {
            fill(
                &dom::data(&self.status, "none"),
                &[("category", &self.plural())],
            )
        } else {
            fill(
                &dom::data(
                    &self.status,
                    if pages > 1 { "found-range" } else { "found" },
                ),
                &[
                    ("count", &total.to_string()),
                    ("noun", &self.noun(total, &self.category)),
                    ("first", &(first + 1).to_string()),
                    ("last", &(first + shown.len()).to_string()),
                ],
            )
        };
        self.status.set_text_content(Some(&status));
        self.list
            .set_start(i32::try_from(first + 1).unwrap_or(i32::MAX));
        shown.iter().try_for_each(|page| {
            let item = self.document.create_element("li")?;
            let link = dom::link(&self.document, &page.meta.title, &page.url)?;
            item.append_with_node_1(&link)?;
            let about = self.about(page);
            if !about.is_empty() {
                item.append_with_str_1(&format!(" {about}"))?;
            }
            self.list.append_with_node_1(&item)
        })
    }

    /// Composer and instrument of a piece, or number of pieces of a group
    fn about(&self, page: &Page) -> String {
        if self.pieces() {
            [
                page.filters
                    .get("composer")
                    .and_then(|composers| composers.first()),
                page.meta.instrument.as_ref(),
            ]
            .into_iter()
            .flatten()
            .filter(|text| !text.is_empty())
            .map(String::as_str)
            .collect::<Vec<_>>()
            .join(", ")
        } else {
            let count = page
                .meta
                .pieces
                .as_deref()
                .and_then(|count| count.parse().ok())
                .unwrap_or(0);
            format!("{count} {}", self.noun(count, "piece"))
        }
    }

    /// Links to the pages of results before and after this one
    fn draw_pager(
        &self,
        query: &str,
        chosen: &[(String, String)],
        page: usize,
        pages: usize,
    ) -> Result<(), JsValue> {
        let address = |number: usize| {
            let number = if number > 1 {
                number.to_string()
            } else {
                String::new()
            };
            let params: Vec<(&str, &str)> = [("q", query), ("type", self.category.as_str())]
                .into_iter()
                .chain(
                    chosen
                        .iter()
                        .map(|(name, value)| (name.as_str(), value.as_str())),
                )
                .chain([("page", number.as_str())])
                .collect();
            self.address(&params)
        };
        if page > 1 {
            let previous = dom::data(&self.pager, "previous");
            let link = dom::link(&self.document, &previous, &address(page - 1)?)?;
            self.pager.append_with_node_1(&link)?;
            self.pager.append_with_str_1(" ")?;
        }
        if pages > 1 {
            self.pager.append_with_str_1(&fill(
                &dom::data(&self.pager, "page"),
                &[("page", &page.to_string()), ("pages", &pages.to_string())],
            ))?;
        }
        if page < pages {
            let next = dom::data(&self.pager, "next");
            let link = dom::link(&self.document, &next, &address(page + 1)?)?;
            self.pager.append_with_str_1(" ")?;
            self.pager.append_with_node_1(&link)?;
        }
        Ok(())
    }
}

/// Parameters of the address of the page
fn address_params(window: &Window) -> Result<UrlSearchParams, JsValue> {
    UrlSearchParams::new_with_str(&window.location().search()?)
}

/// Words of the search in `params`
fn words_in(params: &UrlSearchParams) -> String {
    params.get("q").unwrap_or_default().trim().to_owned()
}

/// Points the links of the language menu to the search in `params`,
/// without its filters
fn keep_search(languages: &[HtmlAnchorElement], params: &UrlSearchParams) -> Result<(), JsValue> {
    let same = UrlSearchParams::new()?;
    pairs(params)?
        .iter()
        .filter(|(name, _)| name == "q" || name == "type")
        .for_each(|(name, value)| same.append(name, value));
    let search = String::from(same.to_string());
    languages.iter().for_each(|link| link.set_search(&search));
    Ok(())
}

/// Names and values of `entries`, such as the parameters of an address or
/// the fields of a form
fn pairs(entries: &JsValue) -> Result<Vec<(String, String)>, JsValue> {
    js_sys::try_iter(entries)?
        .ok_or("not iterable")?
        .map(|entry| {
            let pair = Array::from(&entry?);
            Ok((
                pair.get(0).as_string().unwrap_or_default(),
                pair.get(1).as_string().unwrap_or_default(),
            ))
        })
        .collect()
}

/// Order of `a` and `b` in the language of the browser
fn locale_order(a: &str, b: &str) -> std::cmp::Ordering {
    JsString::from(a)
        .locale_compare(b, &Array::new(), &Object::new())
        .cmp(&0)
}

/// Number at the start of `text`, as parseInt reads it but limited to the
/// range of `i64`, or 1 for none or zero
fn page_number(text: Option<String>) -> i64 {
    text.and_then(|text| {
        let text = text.trim_start();
        let (sign, rest) = match text.strip_prefix('-') {
            Some(rest) => (-1, rest),
            None => (1, text.strip_prefix('+').unwrap_or(text)),
        };
        let digits = rest
            .split(|c: char| !c.is_ascii_digit())
            .next()
            .unwrap_or_default();
        (!digits.is_empty()).then(|| {
            digits.bytes().fold(0, |number: i64, digit| {
                number
                    .saturating_mul(10)
                    .saturating_add(sign * i64::from(digit - b'0'))
            })
        })
    })
    .filter(|&number| number != 0)
    .unwrap_or(1)
}

#[cfg(test)]
mod tests {
    use super::page_number;

    #[test]
    fn reads_the_page_as_parse_int() {
        let page = |text: &str| page_number(Some(text.to_owned()));
        assert_eq!(page("3"), 3);
        assert_eq!(page(" 12abc"), 12);
        assert_eq!(page("+2"), 2);
        assert_eq!(page("-4"), -4);
        assert_eq!(page("99999999999999999999"), i64::MAX);
        assert_eq!(page("-99999999999999999999"), i64::MIN);
        assert_eq!(page("0"), 1);
        assert_eq!(page("x"), 1);
        assert_eq!(page(""), 1);
        assert_eq!(page_number(None), 1);
    }
}
