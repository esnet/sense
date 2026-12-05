---
name: sense-publish-post
description: >-
  Write and publish a blog article, practical guide, or conference presentation in _posts/ on the SENSE site,
  including its cover image and validator updates. Use when the user asks to write, add, or publish a blog post,
  guide, talk, or slide deck. For product release notes use sense-release-intake.
---

# Publish a SENSE Blog Post

Read `AGENTS.md` and `DESIGN.md` first. They cover source verification, private StackV source, `relative_url` links,
casing, and the article pattern. This skill adds the front matter, cover, and validator steps for posts.

## 1. Create the post

Create `_posts/YYYY-MM-DD-<slug>.md` with `permalink: /blog/<slug>/`, a `summary` for the blog card, and a
`description` of 40 to 180 characters (`site:seo`).

| Type             | Reference                                         | Front matter                                         |
|------------------|---------------------------------------------------|------------------------------------------------------|
| Article or guide | `_posts/2026-11-30-siterm-monitors-sense-o.md`    | `layout: article`, `categories: [guides]`            |
| Presentation     | `_posts/2026-10-22-scaling-sense-siterm-hepix.md` | `layout: presentation`, `blog_type: Presentation`, `categories: [presentations]`, and the reference's event and deck fields |

- Every article uses `categories: [guides]`. The cover generator labels any post that is not a release or a guide as a
  presentation.
- In an article, put `<!--more-->` after the opening paragraphs. Blog cards show the text before it.
- For a presentation, store the deck in `assets/presentations/` and set `file` and `cta_label`. Set `featured: true` to
  show it on the home page, which features the newest featured presentation.

## 2. Add the cover

Every post needs a local cover and `cover_alt`.

- **Article:** Leave out `cover` and run `bundle exec ruby scripts/generate-blog-covers.rb`. It writes
  `assets/images/blog/<slug>.svg` and adds `cover`, `cover_alt`, `cover_width`, and `cover_height` to the post.
- **Presentation:** Put the title slide in `assets/images/presentations/`. Set `cover`, `cover_width`,
  `cover_height`, and a `cover_alt` that names the talk, speakers, and event. Set `image` (`path`, `width`, `height`,
  `alt`) to the same slide for the social card.

## 3. Update validator contracts

In `scripts/validate-site-build.rb`:

- `blog_pages`: add one to the last page's count. Pages hold 10 posts; when the last page is full, add the next
  `blog/page/<N>/index.html` to `blog_pages`, `required_outputs`, and `pagination_contracts` (with a `next` link on the
  previous page), and to the `rel` map in `scripts/validate-seo.rb`.
- Newest entry: if the post is the newest by `date`, set the expected title of the first blog card to its `title`.
- Presentations: raise the presentation count and the number in its error message.

To list a flagship guide in the docs sidebar, add it under `docs:` in `_data/navigation.yml`.

## 4. Verify

Run `bundle exec rake site:check`. CI also runs markdownlint and codespell with the configs in `.github/linters/`.
