// @license magnet:?xt=urn:btih:1f739d935676111cfff4b4693e3816e664797050&dn=gpl-3.0.txt GPL-3.0-or-later
// SPDX-License-Identifier: GPL-3.0-or-later
//
// Theme button of the header.  The page follows the color scheme of the
// browser until the visitor presses the button, which switches to the
// other theme and remembers the choice.  A choice that the browser would
// make anyway, then or when the color scheme of the browser changes, is
// forgotten, so that the page follows the browser again.  The choice is
// the color-scheme of the root element.  The labels of the button, in the
// language of the page, are its data-light and data-dark attributes.
const root = document.documentElement;
const dark = window.matchMedia("(prefers-color-scheme: dark)");
const browserTheme = () => (dark.matches ? "dark" : "light");
const currentTheme = () => root.style.colorScheme || browserTheme();

// Stored choice, which a browser that blocks storage keeps for the page
// only
const stored = () => {
  try {
    return localStorage.getItem("theme");
  } catch {
    return null;
  }
};
const store = (theme) => {
  try {
    if (theme) {
      localStorage.setItem("theme", theme);
    } else {
      localStorage.removeItem("theme");
    }
  } catch {
    // Choice for this page only
  }
};

// Choice of THEME, or of none when the browser makes it anyway
const choose = (theme) => {
  const choice = theme && theme !== browserTheme() ? theme : "";
  root.style.colorScheme = choice;
  store(choice);
};

choose(stored());

window.addEventListener("DOMContentLoaded", () => {
  const button = document.getElementById("theme");
  const label = () => {
    button.textContent =
      currentTheme() === "dark" ? button.dataset.light : button.dataset.dark;
  };
  button.addEventListener("click", () => {
    choose(currentTheme() === "dark" ? "light" : "dark");
    label();
  });
  dark.addEventListener("change", () => {
    choose(root.style.colorScheme);
    label();
  });
  label();
  button.hidden = false;
});

// @license-end
