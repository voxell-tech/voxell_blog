# Voxell Blog

Source for [blog.voxell.dev](https://blog.voxell.dev), built with
[Tola](https://github.com/tola-rs/tola-ssg) 0.8 (Typst to HTML) and
[Tailwind CSS](https://tailwindcss.com) v4. The page shell, nav, footer,
SEO tags, sitemap and RSS feed come from the shared site kit in
`shared/` ([voxell_web_shared](https://github.com/voxell-tech/voxell_web_shared));
this repo keeps the blog's own views and posts.

## Writing a post

Add `content/blogs/<slug>.typ`. It is published at `/blogs/<slug>/`, listed
on the index, and added to `/feed.xml` once it has a `date`:

```typ
#import "@tola/source:0.0.0": tola-meta

#tola-meta((
  layout: "post",
  title: "Hello Universe!",
  author: "Nixon",
  date: datetime(year: 2026, month: 4, day: 11),
  tags: ("Meta",),
  summary: "Who we are, what we build, and what to expect.",
))

= First section

Text. `= ` and `== ` headings make the "On this page" list.
```

`updated: datetime(...)` marks an edit. A diagram built with
`html.frame()` bakes its colours in, so wrap it in `themed` from
`/components/palette.typ`, which renders one copy per theme.

## Development

Needs [Tola](https://github.com/tola-rs/tola-ssg) 0.8 and Tailwind:

```sh
git submodule update --init
npm install
tola dev     # http://127.0.0.1:5278
tola build   # the site, in public/
```

Pushing to `main` builds and deploys to GitHub Pages
(`.github/workflows/deploy.yml`).

## Layout

```
site.typ            #build(project, views: (blog:, post:))
project.typ         nav, social card, feed on
tola.toml           site title and origin, assets, Tailwind hook
content/            index.typ, 404.typ, blogs/*.typ
components/         blog.typ (the index and post views), palette.typ
assets/             styles/tailwind.css, js/blog.js, webfonts, images, favicon
scripts/            og-image.typ (the social card; see the file to regenerate)
shared/             the site kit (submodule)
```
