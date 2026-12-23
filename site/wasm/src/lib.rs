// SPDX-License-Identifier: GPL-3.0-or-later

//! Scripts of the website of the Mutopia Project, compiled to WebAssembly.
//! site/static/js/site.js loads the module and calls [`start`], which runs
//! the theme button of the header once the browser has parsed the page,
//! the players of the MIDI files, and the search on the search page.

mod dom;
mod pagefind;
mod player;
mod search;
mod theme;

use js_sys::Function;
use wasm_bindgen::prelude::*;

/// Starts the scripts of the page.  `import` is a JavaScript function
/// that imports the module at an address, such as Pagefind, since
/// WebAssembly cannot import a module itself.
#[wasm_bindgen]
pub fn start(import: Function) -> Result<(), JsValue> {
    dom::when_parsed(move |document| {
        dom::report(theme::start(&document));
        dom::report(player::start(&document));
        if document.get_element_by_id("search-form").is_some() {
            wasm_bindgen_futures::spawn_local(async move {
                dom::report(search::start(document, import).await);
            });
        }
    })
}
