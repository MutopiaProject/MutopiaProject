// SPDX-License-Identifier: GPL-3.0-or-later

//! Scripts of the website of the Mutopia Project, compiled to WebAssembly.
//! site/static/js/site.js loads the module and calls [`start`], which runs
//! the theme button of the header once the browser has parsed the page.

mod dom;
mod theme;

use wasm_bindgen::prelude::*;

/// Starts the scripts of the page
#[wasm_bindgen]
pub fn start() -> Result<(), JsValue> {
    dom::when_parsed(|document| dom::report(theme::start(&document)))
}
