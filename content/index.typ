#import "@tola/source:0.0.0": tola-meta

#tola-meta((
  layout: "blog",
  title: none,
  summary: "Thoughts and updates from the Voxell open-source organization: devlogs, deep dives, and release notes.",
))

#html.header(class: "blog-hero")[
  #html.p(class: "section-label")[The Voxell blog]
  #html.h1(class: "page-title")[Notes from the workshop.]
  #html.p(class: "section-lede")[
    Devlogs, deep dives, and release notes from the people building
    MotionGfx, Fynix, Velyst, and the rest of Voxell.
  ]
]
