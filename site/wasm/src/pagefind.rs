// SPDX-License-Identifier: GPL-3.0-or-later

//! Bindings to pagefind/pagefind.js, the module that Pagefind writes when
//! it indexes the site.  serde reads the objects that it returns as the
//! types of this module.

use std::collections::HashMap;

use js_sys::{Array, Function, Promise};
use serde::de::DeserializeOwned;
use serde::{Deserialize, Serialize};
use wasm_bindgen::prelude::*;
use wasm_bindgen_futures::JsFuture;

#[wasm_bindgen]
extern "C" {
    /// Module of Pagefind
    pub type Pagefind;

    #[wasm_bindgen(method, js_name = filters)]
    fn filters_promise(this: &Pagefind) -> Promise;

    #[wasm_bindgen(method, js_name = search)]
    fn search_promise(this: &Pagefind, term: &JsValue, options: &JsValue) -> Promise;

    /// Loads the parts of the index that `term` needs
    #[wasm_bindgen(method)]
    pub fn preload(this: &Pagefind, term: &str) -> Promise;

    /// Response of Pagefind to a search
    type Response;

    #[wasm_bindgen(method, getter)]
    fn results(this: &Response) -> Array;

    /// Page that a search found, whose data Pagefind loads on demand
    pub type Hit;

    #[wasm_bindgen(method, js_name = data)]
    fn data_promise(this: &Hit) -> Promise;
}

/// Number of pages with each value of each filter
pub type Counts = HashMap<String, HashMap<String, u32>>;

/// Filters of a search, and the order of its results if not the best
/// match first
#[derive(Serialize)]
pub struct Options {
    pub filters: HashMap<String, String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub sort: Option<HashMap<String, String>>,
}

/// Pages that a search found, with the number of them that have each
/// value of each filter, under the filters of the search and without
pub struct Found {
    pub hits: Vec<Hit>,
    pub filters: Counts,
    pub total_filters: Counts,
}

#[derive(Deserialize)]
#[serde(rename_all = "camelCase")]
struct FoundCounts {
    filters: Counts,
    total_filters: Counts,
}

/// Data of a page that a search found
#[derive(Deserialize)]
pub struct Page {
    pub url: String,
    pub meta: Meta,
    /// Values of the filters of the page
    #[serde(default)]
    pub filters: HashMap<String, Vec<String>>,
}

/// Metadata of a page: its title, and the data-pagefind-meta attributes
/// of the site
#[derive(Deserialize)]
pub struct Meta {
    #[serde(default)]
    pub title: String,
    pub instrument: Option<String>,
    /// Number of pieces of a composer, an instrument, or another group
    pub pieces: Option<String>,
}

impl Pagefind {
    /// Pagefind at `address`, which `import`, a function of JavaScript,
    /// imports, since WebAssembly cannot import a module itself
    pub async fn import(import: &Function, address: &str) -> Result<Self, JsValue> {
        let promise: Promise = import.call1(&JsValue::NULL, &address.into())?.dyn_into()?;
        Ok(JsFuture::from(promise).await?.unchecked_into())
    }

    /// Number of pages with each value of each filter, which loads every
    /// filter, so that a search counts them all
    pub async fn filters(&self) -> Result<Counts, JsValue> {
        read(JsFuture::from(self.filters_promise()).await?)
    }

    /// Pages that `term`, or no term for every page, and `options` find
    pub async fn search(&self, term: Option<&str>, options: &Options) -> Result<Found, JsValue> {
        let term = term.map_or(JsValue::NULL, JsValue::from);
        let options = options.serialize(&serde_wasm_bindgen::Serializer::json_compatible())?;
        let response: Response = JsFuture::from(self.search_promise(&term, &options))
            .await?
            .unchecked_into();
        let FoundCounts {
            filters,
            total_filters,
        } = read(JsValue::clone(&response))?;
        Ok(Found {
            hits: response
                .results()
                .iter()
                .map(JsCast::unchecked_into)
                .collect(),
            filters,
            total_filters,
        })
    }
}

impl Hit {
    /// Data of the page, which Pagefind loads now
    pub async fn data(&self) -> Result<Page, JsValue> {
        read(JsFuture::from(self.data_promise()).await?)
    }
}

/// `value` as the type `T`
fn read<T: DeserializeOwned>(value: JsValue) -> Result<T, JsValue> {
    Ok(serde_wasm_bindgen::from_value(value)?)
}
