# AGENTS.md

## Scope

Product-agnostic documentation for the SENSE ecosystem (SENSE-O and its portal SENSE-P, SiteRM, RTMon): a Jekyll site
with docs pages, release posts, and articles.

- StackV (SENSE-O source) is private. Never link into its source, commits, PRs, or releases; quote the setting or
  behaviour instead.
- Verify commands, paths, keys, and UI labels against the product source. Do not invent operational steps.

## Release docs intake

Each product's docs-impact skill (SENSE-O: `sense-docs-impact` in StackV) files one issue here per release: release
post content (unformatted), outdated pages with suggested text, and gaps with quoted evidence. Apply them in this
repository's style; write a page for a gap only from verified source. The skills read this file to find pages and
release-post templates, so keep those locations stated here. Only SiteRM has a release-post shape so far (below).

## Commands

Ruby 3.3 or 3.4, not 4. Homebrew's `ruby@3.3` is keg-only: put `$(brew --prefix ruby@3.3)/bin` on `PATH` before
`bundle`.

```bash
./start-local-dev.sh            # live-reload server at http://127.0.0.1:4000
bundle exec rake site:check     # CI's check: build, then links, structure, seo
bundle exec rake site:links     # or site:build, site:structure, site:seo, each building first
```

CI builds every PR and deploys `_site` from `main`.

## Site architecture

- `_pages/` pages set explicit permalinks, which are public URLs: keep an old one with `redirect_from` when moving.
- The docs sidebar is hand-maintained in `_data/navigation.yml`; a new page needs an entry.
- `_posts/` mixes release posts (`layout: release`, `permalink: /releases/<version>/`, "Before upgrading" section) and
  articles (`layout: article`, `/blog/<slug>/`, excerpt at `<!--more-->`). Every post needs a local cover;
  `scripts/generate-blog-covers.rb` makes title cards.
- The site is served under `/sense/` (`baseurl`), so link internally with `{{ '/path/' | relative_url }}`; a bare
  `/path/` breaks.
- Root files that are not site content, such as this one, go in `exclude` in `_config.yml`, or Jekyll publishes them.
- `scripts/validate-site-build.rb` hard-codes the required routes, blog entry counts per page, the newest post's title,
  and the presentation count. Update it with any post or route change.
- Release handling assumes SiteRM is the only product: `/releases/<version>/`, `current_release` in `_config.yml`,
  `/docs/stable-release/`, the home page's latest release, and the "SiteRM ..." nav groups. Adding another product's
  releases needs a team decision on structure, not a post dropped into that namespace.
