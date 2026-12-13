// Search box of the search page, from the index that Pagefind writes after
// the site is built.  A query in the address, as the form of the home page
// sends it, starts the search.
window.addEventListener("DOMContentLoaded", () => {
  const ui = new PagefindUI({ element: "#search", showSubResults: false });
  const query = new URLSearchParams(window.location.search).get("q");
  if (query) {
    ui.triggerSearch(query);
  }
});
