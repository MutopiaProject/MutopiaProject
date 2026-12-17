// @license magnet:?xt=urn:btih:1f739d935676111cfff4b4693e3816e664797050&dn=gpl-3.0.txt GPL-3.0-or-later
// SPDX-License-Identifier: GPL-3.0-or-later
//
// Theme button of the header.  The page follows the color scheme of the
// browser until the visitor presses the button, which switches to the
// other theme and remembers the choice.  A choice that the browser would
// make anyway is forgotten, so that the page follows the browser again.
// The choice is the color-scheme of the root element.
const root = document.documentElement;
const dark = window.matchMedia("(prefers-color-scheme: dark)");
const browserTheme = () => (dark.matches ? "dark" : "light");
const currentTheme = () => root.style.colorScheme || browserTheme();

root.style.colorScheme = localStorage.getItem("theme") || "";

window.addEventListener("DOMContentLoaded", () => {
  const button = document.getElementById("theme");
  const label = () => {
    button.textContent = currentTheme() === "dark" ? "Light theme" : "Dark theme";
  };
  button.addEventListener("click", () => {
    const next = currentTheme() === "dark" ? "light" : "dark";
    if (next === browserTheme()) {
      root.style.colorScheme = "";
      localStorage.removeItem("theme");
    } else {
      root.style.colorScheme = next;
      localStorage.setItem("theme", next);
    }
    label();
  });
  dark.addEventListener("change", label);
  label();
  button.hidden = false;
});

// @license-end
