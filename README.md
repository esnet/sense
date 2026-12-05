# SENSE Documentation

Documentation for the SENSE ecosystem, published at <https://software.es.net/sense/>. This site holds information
about the SENSE architecture, services, and use cases, as well as full documentation for each SENSE component product.

## Local Development

Use Ruby 3.3 or 3.4 (the GitHub Pages gem set does not support Ruby 4).

```bash
./start-local-dev.sh
```

The launcher picks an installed Ruby 3 runtime, installs missing gems, and starts a live-reloading server at
<http://127.0.0.1:4000/sense/>. Select another runtime with `SENSE_RUBY=/path/to/ruby ./start-local-dev.sh`, pass
Jekyll server options after the command (`./start-local-dev.sh --port 4100`), or run
`./start-local-dev.sh --check-runtime` to see which Ruby it would use.

## Validation

Run the production build and the checks CI runs:

```bash
bundle exec rake site:check
```

It builds `_site` and validates internal links, accessibility and route contracts, and SEO metadata. The narrower
tasks are `site:build`, `site:links`, `site:structure`, and `site:seo`.

GitHub Actions builds pull requests without deploying them. A successful build on `main` deploys the validated `_site`
to GitHub Pages.
