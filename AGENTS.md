# AGENTS.md

## Scope

Product-agnostic documentation for the SENSE ecosystem (SENSE-O and its portal SENSE-P, SiteRM, RTMon): a Jekyll site
with docs pages, release posts, and articles.

- StackV (SENSE-O source) is private. Never link into its source, commits, PRs, or releases; quote the setting or
  behaviour instead.
- Verify commands, paths, keys, and UI labels against the product source. Do not invent operational steps.
- Follow `DESIGN.md` for casing, labels, page patterns, and visual design.

## Release docs intake

Each product's docs-impact skill (SENSE-O: `sense-docs-impact` in StackV) files one issue here per release: release
post content (unformatted), outdated pages with suggested text, and gaps with quoted evidence. Apply them in this
repository's style; write a page for a gap only from verified source. The skills read this file to find pages and
release-post templates, so keep these locations stated here.

- Pages directory: `_pages/`. SiteRM guides are in `_pages/siterm/`; SENSE-O and SENSE-P guides are in `_pages/sense-o/`.
- Release posts directory: `_posts/`. SENSE-O release post template: `templates/sense-o-release.md`.
- Use `_posts/2026-11-02-siterm-1.6.5.md` as the SiteRM release post example.

## Commands

Ruby 3.3 or 3.4, not 4. Homebrew's `ruby@3.3` is keg-only: put `$(brew --prefix ruby@3.3)/bin` on `PATH` before
`bundle`.

```bash
./start-local-dev.sh            # live-reload server at http://127.0.0.1:4000
bundle exec rake site:check     # CI's check: build, then links, structure, seo
bundle exec rake site:links     # or site:build, site:structure, site:seo, each building first
```

CI builds every PR and deploys `_site` from `main`.

Commit messages are one line: `docs:` for content, `agents:` for skills and agent guidance.

## Site architecture

- `_pages/` pages set explicit permalinks. The ecosystem docs hub is `/docs/`; guides use `/docs/<product>/...`.
  Preserve established public URLs with `redirect_from` when moving them. Legacy redirects for the initial product
  reorganization are deferred.
- The docs sidebars are hand-maintained in `_data/navigation.yml`; add new guides under the corresponding product.
- `_posts/` mixes release posts (`layout: release`, `categories: [releases]`, `product: <product>`,
  `permalink: /releases/<product>/<version>/`) and articles (`layout: article`, `/blog/<slug>/`, excerpt at
  `<!--more-->`). Every post needs a local cover;
  `scripts/generate-blog-covers.rb` makes title cards.
- The site is served under `/sense/` (`baseurl`), so link internally with `{{ '/path/' | relative_url }}`; a bare
  `/path/` breaks.
- Root files that are not site content, such as this one, go in `exclude` in `_config.yml`, or Jekyll publishes them.
- `scripts/validate-site-build.rb` hard-codes the required routes, blog entry counts per page, the newest post's title,
  and the presentation count. Update it with any post or route change.
- `/releases/` is the shared chronological release tracker. `/releases/<product>/` filters it by product.
  `_data/products.yml` defines display names and any explicitly maintained `stable_version` values. The SiteRM stable
  release page is `/docs/siterm/stable-release/`.
