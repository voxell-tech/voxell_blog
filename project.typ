// What the shared site kit (shared/site/) needs to know about the blog.
// The site's title, description, and origin live in tola.toml's [site].

#import "/shared/links.typ": links

#let project = (
  // Not a single project: the home page describes Voxell.
  same-as: (
    links.github,
    links.youtube,
    links.linkedin,
    links.reddit,
    links.instagram,
  ),
  // Social preview card, 1200x630 (assets/images/og.png, made from
  // scripts/og-image.typ). Bump `v` whenever the image changes:
  // Discord, X, and others cache preview images by URL.
  og-image: "/images/og.png?v=1",
  og-image-alt: "Voxell Blog: thoughts and updates from the Voxell open-source organization.",
  theme-color: "#78dce8",
  // Publish /feed.xml from every page with a `date`.
  feed: true,
  // The Voxell logo and the blog's name.
  brand: html.span(class: "brand", {
    html.elem("img", attrs: (src: "/icons/voxell.svg", alt: ""))
    html.span[Voxell Blog]
  }),
  nav: parts => (
    (label: [Voxell ↗], href: links.website, external: true),
    (label: [RSS], href: "/feed.xml"),
    (separator: true),
    (
      label: (parts.nav-icon)("github.svg", "GitHub"),
      href: links.github,
      external: true,
    ),
    (
      label: (parts.nav-icon)("discord.svg", "Discord"),
      href: links.discord,
      external: true,
    ),
    (
      label: parts.donate-button,
      href: links.opencollective,
      external: true,
      pinned: true,
    ),
  ),
  // The blog's views pad and narrow their own content.
  main-class: "",
  chrome-width: "max-w-5xl",
  nav-gap: "gap-5",
  chapters: (),
  scripts: ("/js/blog.js",),
)
