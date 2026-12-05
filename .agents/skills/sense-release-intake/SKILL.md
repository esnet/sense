---
name: sense-release-intake
description: >-
  Publish a SENSE product release (SENSE-O/SENSE-P, SiteRM, or RTMon) on the SENSE site: the release post, affected
  guides, stable version, cover, and validator updates. Use when the user wants to publish release notes, apply a
  docs-impact issue (such as one filed by StackV's sense-docs-impact), or add a release to the tracker, even if they
  only paste raw release notes or an issue number.
---

# SENSE Release Intake

Read `AGENTS.md` and `DESIGN.md` first. They cover the docs-impact intake, source verification, private StackV source,
`relative_url` links, casing, and the release post pattern. This skill adds the release-specific steps.

## 1. Collect the inputs

Gather the product key from `_data/products.yml`, the version, the publication date, the release notes, outdated pages
with suggested text, and gaps with evidence. For an issue number, run `gh issue view <number> --repo esnet/sense`.
Apply suggested text only after checking it against product source or the evidence quoted in the issue. Write a page
for a gap only from verified source; otherwise list the gap in your report.

## 2. Draft the release post

Create `_posts/YYYY-MM-DD-<product>-<version>.md` with `layout: release`, `product`, `categories: [releases]`,
`version`, `permalink: /releases/<product>/<version>/`, a `summary`, a `description` of 40 to 180 characters
(`site:seo`), and up to three `highlights` (release cards show three).

- **SENSE-O:** Start from `templates/sense-o-release.md`.
- **SiteRM:** Follow `_posts/2026-11-02-siterm-1.6.5.md`, including `status`, `previous_version`, and a `release_url`
  for the public `sdn-sense/siterm` tag.
- Store screenshots in `assets/images/releases/<product>/`.

For a product's first release (such as RTMon), add it to `_data/products.yml` and create `_pages/<product>/releases.md`
modeled on `_pages/siterm/releases.md`. The release filter links to a page for every product, so `site:links` fails
without it. Add the product to `release_counts` and `releases/<product>/index.html` to `required_outputs` in
`scripts/validate-site-build.rb`.

## 3. Update the stable version and guides

- When the release becomes a product's stable release, set its `stable_version` in `_data/products.yml`. The release
  page badge and `/docs/siterm/stable-release/` read it.
- Apply the outdated-page updates. To add or move a page, follow `.agents/skills/sense-manage-docs-page/SKILL.md`.

## 4. Add the cover

Leave out `cover` and run `bundle exec ruby scripts/generate-blog-covers.rb`. It writes
`assets/images/blog/<slug>.svg` and adds the cover fields to the post.

## 5. Update validator contracts

Release posts appear in both `/releases/` and the `/blog/` archive. In `scripts/validate-site-build.rb`, add one to the
product in `release_counts`, then update `blog_pages` and the newest-entry title as in step 3 of
`.agents/skills/sense-publish-post/SKILL.md`.

## 6. Verify

Run `bundle exec rake site:check`. CI also runs markdownlint and codespell with the configs in `.github/linters/`.
Report any gaps you left unwritten.
