// The site's entry. The shared site kit (shared/site/build.typ) turns
// every source under content/ into a page; the blog adds two views of
// its own, for the index and for a post.

#import "/shared/site/build.typ": build
#import "/project.typ": project
#import "/components/blog.typ": blog-view, post-view

#build(project, views: (blog: blog-view, post: post-view))
