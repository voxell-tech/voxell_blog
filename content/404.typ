#import "@tola/source:0.0.0": tola-meta

// GitHub Pages serves /404.html for any URL that doesn't exist, so
// this page is published at exactly that path.
#tola-meta((
  title: "Page Not Found",
  permalink: "/404.html",
  noindex: true,
))

#html.section(class: "not-found")[
  #html.p(class: "section-label")[404]
  #html.h1(class: "page-title")[Page not found.]
  #html.p(class: "section-lede")[This post doesn't exist, or it moved.]
  #html.a(class: "button button-primary", href: "/")[All posts]
]
