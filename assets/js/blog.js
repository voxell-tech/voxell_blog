// The index's search box and tag filters, and the contents list's
// current section. Pages without them do nothing.

const list = document.getElementById("post-list");
if (list) {
  const input = document.getElementById("search-input");
  const empty = document.getElementById("search-empty");
  const filters = [...document.querySelectorAll(".tag-filter")];
  const rows = [...list.querySelectorAll("a[data-title]")];
  let tag = "";

  const apply = () => {
    const q = input.value.trim().toLowerCase();
    let shown = 0;
    for (const row of rows) {
      const tags = row.dataset.tags.split(" ");
      const match =
        (!q || row.dataset.title.includes(q) || row.dataset.tags.includes(q)) &&
        (!tag || tags.includes(tag));
      row.hidden = !match;
      if (match) shown++;
    }
    empty.hidden = shown > 0;
  };

  input.addEventListener("input", apply);
  for (const button of filters) {
    button.addEventListener("click", () => {
      tag = tag === button.dataset.tag ? "" : button.dataset.tag;
      for (const b of filters) {
        b.setAttribute("aria-pressed", String(b.dataset.tag === tag));
      }
      apply();
    });
  }
}

// Mark the section being read in the wide screen's contents list.
const toc = document.querySelector(".post-toc-aside .post-toc");
if (toc && "IntersectionObserver" in window) {
  const links = new Map(
    [...toc.querySelectorAll("a")].map((a) => [a.getAttribute("href").slice(1), a]),
  );
  const heads = [...links.keys()]
    .map((id) => document.getElementById(id))
    .filter(Boolean);
  const visible = new Set();
  const observer = new IntersectionObserver(
    (entries) => {
      for (const e of entries) {
        if (e.isIntersecting) visible.add(e.target.id);
        else visible.delete(e.target.id);
      }
      const current = heads.find((h) => visible.has(h.id));
      for (const [id, a] of links) {
        a.setAttribute("aria-current", String(current?.id === id));
      }
    },
    { rootMargin: "-80px 0px -65% 0px" },
  );
  heads.forEach((h) => observer.observe(h));
}
