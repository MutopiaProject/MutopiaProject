// @license magnet:?xt=urn:btih:1f739d935676111cfff4b4693e3816e664797050&dn=gpl-3.0.txt GPL-3.0-or-later
// SPDX-License-Identifier: GPL-3.0-or-later
//
// Loader of the scripts of the website, which are written in Rust in
// site/wasm and compiled to WebAssembly.  The module loads after the first
// paint, so this script first gives the root element the theme that the
// visitor chose, which site/wasm/src/theme.rs stores, so that the page
// has that theme from the first paint.
try {
  const theme = localStorage.getItem("theme");
  if (theme) {
    document.documentElement.style.colorScheme = theme;
  }
} catch {
  // Storage that the browser blocks, which holds no choice
}

import("./mutopia.js").then(async (mutopia) => {
  await mutopia.default();
  mutopia.start();
});

// @license-end
