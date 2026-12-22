// SPDX-License-Identifier: GPL-3.0-or-later

//! Theme button of the header.  The page follows the color scheme of the
//! browser until the visitor presses the button, which switches to the
//! other theme and remembers the choice.  A choice that the browser would
//! make anyway, then or when the color scheme of the browser changes, is
//! forgotten, so that the page follows the browser again.  The choice is
//! the color-scheme of the root element, which site/static/js/site.js sets
//! from the stored choice before the first paint.  The labels of the
//! button, in the language of the page, are its data-light and data-dark
//! attributes.

use std::rc::Rc;

use wasm_bindgen::prelude::*;
use web_sys::{Document, HtmlButtonElement, HtmlElement, MediaQueryList, Storage};

use crate::dom;

/// Key of the stored choice, which site/static/js/site.js reads too
const KEY: &str = "theme";

#[derive(Clone, Copy, PartialEq, Eq)]
enum Theme {
    Light,
    Dark,
}

impl Theme {
    /// Theme of a value of color-scheme
    fn parse(value: &str) -> Option<Self> {
        match value {
            "light" => Some(Self::Light),
            "dark" => Some(Self::Dark),
            _ => None,
        }
    }

    /// Value of color-scheme, which names the data attribute of its label
    fn value(self) -> &'static str {
        match self {
            Self::Light => "light",
            Self::Dark => "dark",
        }
    }

    fn other(self) -> Self {
        match self {
            Self::Light => Self::Dark,
            Self::Dark => Self::Light,
        }
    }
}

/// Theme button with the root element whose theme it chooses
struct Button {
    button: HtmlButtonElement,
    root: HtmlElement,
    /// Media query that the dark color scheme of the browser matches
    dark: MediaQueryList,
    /// Local storage, or none where the browser blocks it, which keeps the
    /// choice for the page only
    storage: Option<Storage>,
}

impl Button {
    fn browser(&self) -> Theme {
        if self.dark.matches() {
            Theme::Dark
        } else {
            Theme::Light
        }
    }

    /// Theme of the root element, if one is chosen
    fn choice(&self) -> Option<Theme> {
        self.root
            .style()
            .get_property_value("color-scheme")
            .ok()
            .as_deref()
            .and_then(Theme::parse)
    }

    fn current(&self) -> Theme {
        self.choice().unwrap_or_else(|| self.browser())
    }

    fn stored(&self) -> Option<Theme> {
        self.storage
            .as_ref()?
            .get_item(KEY)
            .ok()
            .flatten()
            .as_deref()
            .and_then(Theme::parse)
    }

    /// Chooses `theme` and stores the choice, or chooses none when the
    /// browser makes the same choice.  A storage that is full keeps the
    /// earlier choice, so its error is ignored.
    fn choose(&self, theme: Option<Theme>) {
        let choice = theme.filter(|&theme| theme != self.browser());
        // An empty value removes the property, so this cannot fail
        let _ = self
            .root
            .style()
            .set_property("color-scheme", choice.map_or("", Theme::value));
        if let Some(storage) = &self.storage {
            let _ = match choice {
                Some(theme) => storage.set_item(KEY, theme.value()),
                None => storage.remove_item(KEY),
            };
        }
    }

    /// Labels the button with the theme that it switches to
    fn label(&self) {
        let label = dom::data(&self.button, self.current().other().value());
        self.button.set_text_content(Some(&label));
    }
}

/// Starts the theme button of `document`, which it shows
pub fn start(document: &Document) -> Result<(), JsValue> {
    let window = web_sys::window().ok_or("no window")?;
    let button = Rc::new(Button {
        button: dom::by_id(document, "theme")?,
        root: document
            .document_element()
            .ok_or("no root element")?
            .dyn_into()?,
        dark: window
            .match_media("(prefers-color-scheme: dark)")?
            .ok_or("no media query")?,
        storage: window.local_storage().ok().flatten(),
    });
    button.choose(button.stored());
    dom::listen(&button.button, "click", {
        let button = Rc::clone(&button);
        move |_| {
            button.choose(Some(button.current().other()));
            button.label();
        }
    })?;
    dom::listen(&button.dark, "change", {
        let button = Rc::clone(&button);
        move |_| {
            button.choose(button.choice());
            button.label();
        }
    })?;
    button.label();
    button.button.set_hidden(false);
    Ok(())
}
