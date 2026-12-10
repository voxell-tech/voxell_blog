// The blog's two views, on top of the shared site kit's (see site.typ):
// - "blog": the index, a search box, tag filters, and every post.
// - "post": one article, with a contents list and the next posts.
// A view is `(project, page, body) => content`; styles are in
// assets/styles/tailwind.css.

#import "@tola/address:0.0.0": slugify
#import "@tola/document:0.0.0": headings
#import "/shared/site/utils.typ": cls, to-string

// A heading's id. Quotes and other punctuation are dropped first: the
// text in the contents list and the text on the heading disagree about
// curly and straight quotes.
#let heading-id(text) = slugify(to-string(text).replace(
  regex("[^\p{L}\p{N} -]"),
  "",
))

// "Jul 10, 2026".
#let show-date(d) = d.display("[month repr:short] [day padding:none], [year]")

// The posts among `pages`, newest first.
#let posts-of(pages) = (
  pages
    .filter(p => p.source.meta.date != none)
    .sorted(key: p => {
      let d = p.source.meta.date
      d.year() * 10000 + d.month() * 100 + d.day()
    })
    .rev()
)

// A tag, as the plain label on a post or as the filter on the index.
#let tag(name) = html.span(class: "tag")[#name]

#let post-row(p) = {
  let m = p.source.meta
  html.elem("a", attrs: (
    class: "post-row",
    href: p.route,
    "data-title": lower(m.title),
    // Not a space: a tag can have one in it.
    "data-tags": lower(m.tags.join("|", default: "")),
  ))[
    #html.elem("time", attrs: (class: "post-date", datetime: m.date.display()))[
      #show-date(m.date)
    ]
    #html.h2(class: "post-row-title")[#m.title #html.span(class: "post-row-arrow")[→]]
    #if m.summary != none { html.p(class: "post-row-summary")[#m.summary] }
    #if m.tags.len() > 0 {
      html.div(class: "post-tags")[#for t in m.tags { tag(t) }]
    }
  ]
}

#let blog-view(project, page, body) = {
  let posts = posts-of(page.pages)
  let tags = posts.map(p => p.source.meta.tags).flatten().dedup().sorted()

  html.div(class: "blog-index")[
    #body

    #if posts.len() == 0 {
      html.p(class: "text-muted")[No posts yet.]
    } else {
      html.elem("input", attrs: (
        id: "search-input",
        type: "search",
        placeholder: "Search posts",
        "aria-label": "Search posts",
        autocomplete: "off",
        class: "search",
      ))
      if tags.len() > 1 {
        html.div(class: "tag-filters", id: "tag-filters")[
          #for t in tags {
            html.elem("button", attrs: (
              type: "button",
              class: "tag-filter",
              "data-tag": lower(t),
            ))[#t]
          }
        ]
      }
      html.div(id: "post-list", class: "post-list")[
        #for p in posts { post-row(p) }
      ]
      html.elem("p", attrs: (
        id: "search-empty",
        class: "text-muted",
        hidden: "",
      ))[No posts match.]
    }
  ]
}

#let post-view(project, page, body) = {
  let m = page.source.meta
  let posts = posts-of(page.pages)
  let at = posts.position(p => p.route == page.route)
  // Newer first, so "next" is the older post.
  let newer = if at != none and at > 0 { posts.at(at - 1) }
  let older = if at != none and at < posts.len() - 1 { posts.at(at + 1) }

  // About 200 words a minute.
  let words = to-string(body).split(regex("\s+")).filter(w => w != "").len()
  let minutes = calc.max(1, calc.ceil(words / 200))

  // The reader's way to a section: its own link as well as an id.
  let anchored(level, it) = {
    let id = heading-id(it.body)
    let heading = if level == 1 { html.h2 } else { html.h3 }
    heading(class: "post-heading post-h" + str(level + 1), id: id)[
      #html.a(class: "anchor", href: "#" + id)[#it.body]
    ]
  }
  show heading.where(level: 1): it => anchored(1, it)
  show heading.where(level: 2): it => anchored(2, it)

  let contents = context {
    let hs = headings(depth: 2).filter(h => h.outlined)
    if hs.len() > 1 {
      html.elem("nav", attrs: (class: "post-toc", "aria-label": "Contents"))[
        #html.p(class: "post-toc-title")[On this page]
        #html.ol[
          #for h in hs {
            html.li(class: "toc-l" + str(h.level))[
              #html.a(href: "#" + heading-id(h.text))[#h.text]
            ]
          }
        ]
      ]
    }
  }

  let neighbour(label, p) = if p != none {
    html.a(class: "post-next", href: p.route)[
      #html.span(class: "post-next-label")[#label]
      #html.span(class: "post-next-title")[#p.source.meta.title]
    ]
  }

  html.div(class: "post-layout")[
    #html.article(class: "post")[
      #html.a(class: "back", href: "/")[← All posts]
      #html.header(class: "post-header")[
        #if m.tags.len() > 0 {
          html.div(class: "post-tags")[#for t in m.tags { tag(t) }]
        }
        #html.h1(class: "post-title")[#m.title]
        #if m.summary != none { html.p(class: "post-lede")[#m.summary] }
        #html.p(class: "post-meta")[
          #if m.author != none [#m.author #html.span(class: "dot")[·]]
          #html.elem("time", attrs: (datetime: m.date.display()))[
            #show-date(m.date)
          ]
          #html.span(class: "dot")[·]
          #minutes min read
        ]
      ]
      // On narrow screens the contents sit above the text, folded.
      #html.details(class: "post-toc-inline")[
        #html.summary[On this page]
        #contents
      ]
      #html.div(class: "post-body", id: "post-body")[#body]
      #html.footer(class: "post-footer")[
        #html.p(class: "post-edit")[
          #html.a(
            href: "https://github.com/voxell-tech/voxell_blog/blob/main/content/"
              + page.source.path,
          )[Edit this post on GitHub]
          #html.span(class: "dot")[·]
          #html.a(href: "/feed.xml")[Subscribe with RSS]
        ]
        #if newer != none or older != none {
          html.div(class: "post-nexts")[
            #neighbour("Newer", newer)
            #neighbour("Older", older)
          ]
        }
      ]
    ]
    // On wide screens they sit beside it, and follow along.
    #html.aside(class: "post-toc-aside")[#contents]
  ]
}
