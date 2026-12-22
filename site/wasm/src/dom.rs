// SPDX-License-Identifier: GPL-3.0-or-later

//! Helpers for the elements and the events of a page

use wasm_bindgen::prelude::*;
use web_sys::{Document, Element, Event, EventTarget};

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

/// Value of the data attribute `name` of `element`, or the empty string
pub fn data(element: &Element, name: &str) -> String {
    element
        .get_attribute(&format!("data-{name}"))
        .unwrap_or_default()
}
