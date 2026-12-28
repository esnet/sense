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

This repository is public. Do not push a post, or open a pull request for it, until the product release is published.

## 2. Draft the release post

Create `_posts/YYYY-MM-DD-<product>-<version>.md` with `layout: release`, `product`, `categories: [releases]`,
`version`, `permalink: /releases/<product>/<version>/`, a `summary`, a `description` of 40 to 180 characters
(`site:seo`), and up to three `highlights` (release cards show three).

- **SENSE-O:** Start from `templates/sense-o-release.md` and follow `_posts/2026-12-28-sense-o-26.12.0.md`. Drop empty
  sections.
- **SiteRM:** Follow `_posts/2026-11-02-siterm-1.6.5.md`, including `status`, `previous_version`, and a `release_url`
  for the public `sdn-sense/siterm` tag.
- Set `date` to the publication date, at a time that has already passed. Jekyll silently skips a post dated in the
  future.

Rewrite technical notes for operators and portal users instead of copying them:

- Check upgrade steps, settings, defaults, and UI labels against product source at the release tag. Notes can miss
  changes merged after they were drafted. Report each error or omission so the product's notes can be fixed.
- Leave out issue numbers, internal class names, developer tooling, test endpoints, and API specification corrections.
- For security changes, say what access is now required. Do not describe how an earlier version could be exploited;
  sites may still run it.
- StackV's technical notes have no known issues section. Ask the release owner for them, and never infer them.

### Recommend screenshots and command examples

Go through every entry under New features and recommend one of these to the release owner, in a table with the feature,
the recommendation, and where to capture or verify it:

- **Screenshot:** a new or changed screen, where seeing it helps the reader find or recognize the feature. Name the
  screen and the state to show.
- **Command example:** a new endpoint, setting, or CLI command the reader would run. Write the command.
- **Neither:** a change the sentence already explains. Give the reason in a few words.

Put the most useful first and mark three to five as worth adding to the post. Add only those the release owner picks.

- Capture screenshots from the product's Storybook at the release tag when it has a story for the screen (SENSE-O:
  `npm run storybook` in `StackV-web/src/main/webapp`), or from a test deployment. Mock data can show
  states the product never produces; correct it first. Check every image for real user names, email addresses,
  hostnames, and tokens. Use generic sample names, such as stars and constellations, not real experiments, projects, or
  groups.
- Save them as `assets/images/releases/<product>/<YYMM>_<feature>.png` (SiteRM: use the version in place of `YYMM`),
  and place each one under its feature with alt text that describes what it shows.
- For a SENSE-O endpoint, show the `sensectl` command first, then the `curl` equivalent.
- Take commands from the API specification or source at the release tag, run them against a test deployment, and use
  example values. If a command was not run, say so in the report.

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
`assets/images/blog/<slug>.svg` and adds the cover fields to the post. It also redraws covers for other posts: discard
any new or changed file that does not belong to this release. Rerun it if the title or date changes.

## 5. Update validator contracts

Release posts appear in both `/releases/` and the `/blog/` archive. In `scripts/validate-site-build.rb`, add one to the
product in `release_counts`, then update `blog_pages` and the newest-entry title as in step 3 of
`.agents/skills/sense-publish-post/SKILL.md`.

## 6. Verify

Run `bundle exec rake site:check`. CI also runs markdownlint and codespell with the configs in `.github/linters/`.
Report any gaps you left unwritten.
