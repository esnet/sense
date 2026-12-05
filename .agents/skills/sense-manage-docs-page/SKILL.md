---
name: sense-manage-docs-page
description: >-
  Add, update, move, or retire a documentation page under _pages/ on the SENSE site (SENSE-O/SENSE-P, SiteRM, or
  ecosystem docs), including its permalink, sidebar entry, and redirects. Use when the user asks to write or edit a
  guide, add a docs page, reorganize documentation URLs, or change the docs sidebar. For blog posts use
  sense-publish-post; for release notes use sense-release-intake.
---

# Manage a SENSE Documentation Page

Read `AGENTS.md` and `DESIGN.md` first. They cover source verification, private StackV source, `relative_url` links,
casing, and the page patterns. This skill adds the steps and validator contracts specific to docs pages.

## 1. Place the page

| Scope             | Directory                   | Permalink                         | `sidebar.nav` |
|-------------------|-----------------------------|-----------------------------------|---------------|
| Ecosystem docs    | `_pages/docs/`              | `/docs/<slug>/`                   | `docs`        |
| SENSE-O & SENSE-P | `_pages/sense-o/<section>/` | `/docs/sense-o/<section>/<slug>/` | `sense-o`     |
| SiteRM            | `_pages/siterm/<section>/`  | `/docs/siterm/<section>/<slug>/`  | `siterm`      |

Front matter needs only `title`, `description`, `permalink` (with a trailing slash), and `sidebar.nav`; `_config.yml`
supplies the layout and social image. Reference: `_pages/sense-o/operations/user-administration.md`. Keep
`description` between 40 and 180 characters (`site:seo`), and keep heading text unique within a page so anchor IDs do
not collide.

## 2. Update the sidebar

Add the page to its product's section in `_data/navigation.yml`, with the permalink as `url` and a label that follows
`DESIGN.md`. Update or remove the entry when a page moves or is retired.

## 3. Move or retire a URL

1. Add the old path to `redirect_from:` on the destination page. When retiring a page with no successor, redirect to
   the closest page that remains.
2. Point every internal link at the new permalink. Links live in `_pages/`, `_posts/`, `_data/`, `_includes/`,
   `_layouts/`, and `index.md`.
3. `scripts/validate-seo.rb` requires every redirect page's canonical to be `/blog/sense-network-service-examples/`,
   so any new redirect fails `site:seo`. Extend that check to accept the new target.
4. If the old route is listed in `required_outputs` in `scripts/validate-site-build.rb`, replace it there.

## 4. Verify

Run `bundle exec rake site:check`. CI also runs markdownlint and codespell with the configs in `.github/linters/`.
