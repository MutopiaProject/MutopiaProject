// SPDX-License-Identifier: GPL-3.0-or-later

//! Helpers for the elements and the events of a page

use wasm_bindgen::prelude::*;
use web_sys::{Document, Element, Event, EventTarget, HtmlAnchorElement};

/// Calls `run` with the document once the browser has parsed it, at once
/// if it already has
pub fn when_parsed(run: impl FnOnce(Document) + 'static) -> Result<(), JsValue> {
    let document = web_sys::window()
        .and_then(|window| window.document())
        .ok_or("no document")?;
    if document.ready_state() == "loading" {
        let target = document.clone();
        let callback = Closure::once_into_js(move || run(document));
        target.add_event_listener_with_callback("DOMContentLoaded", callback.unchecked_ref())
    } else {
        run(document);
        Ok(())
    }
}

/// Logs the error of a script to the console of the browser
pub fn report(result: Result<(), JsValue>) {
    if let Err(error) = result {
        web_sys::console::error_1(&error);
    }
}

/// Calls `handle` with each event of the type `kind` at `target` for as
/// long as the page lives
pub fn listen(
    target: &EventTarget,
    kind: &str,
    handle: impl FnMut(Event) + 'static,
) -> Result<(), JsValue> {
    let callback = Closure::<dyn FnMut(Event)>::new(handle).into_js_value();
    target.add_event_listener_with_callback(kind, callback.unchecked_ref())
}

/// Element of the page with the id `id`, as the type `T`
pub fn by_id<T: JsCast>(document: &Document, id: &str) -> Result<T, JsValue> {
    document
        .get_element_by_id(id)
        .and_then(|element| element.dyn_into().ok())
        .ok_or_else(|| format!("no element #{id} of the expected type").into())
}

/// First element under `parent` that `selector` matches, as the type `T`
pub fn find<T: JsCast>(parent: &Element, selector: &str) -> Result<T, JsValue> {
    parent
        .query_selector(selector)?
        .and_then(|element| element.dyn_into().ok())
        .ok_or_else(|| format!("no element {selector} of the expected type").into())
}

/// Value of the data attribute `name` of `element`, or the empty string
pub fn data(element: &Element, name: &str) -> String {
    element
        .get_attribute(&format!("data-{name}"))
        .unwrap_or_default()
}

/// Elements of the page that `selector` matches, as the type `T`
pub fn all<T: JsCast>(document: &Document, selector: &str) -> Result<Vec<T>, JsValue> {
    let nodes = document.query_selector_all(selector)?;
    (0..nodes.length())
        .filter_map(|index| nodes.item(index))
        .map(|node| {
            node.dyn_into()
                .map_err(|_| format!("{selector} matches an element of another type").into())
        })
        .collect()
}

/// Link with the text `text` to `href`
pub fn link(document: &Document, text: &str, href: &str) -> Result<HtmlAnchorElement, JsValue> {
    let link: HtmlAnchorElement = document.create_element("a")?.unchecked_into();
    link.set_text_content(Some(text));
    link.set_href(href);
    Ok(link)
}

/// `template` with each {key} replaced by the value of `key` in `values`,
/// and any other braces kept
pub fn fill(template: &str, values: &[(&str, &str)]) -> String {
    let mut parts = template.split('{');
    let start = parts.next().unwrap_or_default().to_owned();
    parts.fold(start, |text, part| {
        let value = part.split_once('}').and_then(|(key, rest)| {
            values
                .iter()
                .find(|(name, _)| *name == key)
                .map(|(_, value)| format!("{value}{rest}"))
        });
        text + &value.unwrap_or_else(|| format!("{{{part}"))
    })
}

#[cfg(test)]
mod tests {
    use super::fill;

    #[test]
    fn fills_each_key() {
        assert_eq!(
            fill(
                "{count} {noun} found, showing {first} to {last}.",
                &[
                    ("count", "45"),
                    ("noun", "pieces"),
                    ("first", "21"),
                    ("last", "40"),
                ]
            ),
            "45 pieces found, showing 21 to 40."
        );
        assert_eq!(fill("找到 {count} 首", &[("count", "3")]), "找到 3 首");
    }

    #[test]
    fn keeps_other_braces_and_values_as_they_are() {
        assert_eq!(
            fill("{label} ({count})", &[("label", "{count}")]),
            "{count} ({count})"
        );
        assert_eq!(fill("a {b c} d", &[]), "a {b c} d");
        assert_eq!(fill("no keys", &[("key", "value")]), "no keys");
    }
}
