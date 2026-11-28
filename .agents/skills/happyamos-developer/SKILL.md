---
name: happyamos-developer
description: Core developer guidelines for happyamos.github.io. Use when modifying
  Jekyll site content, layouts, configurations, Makefile targets, or CI workflows
  in this repository.
---

# HappyAmos Developer Skill

## Intent, Scope & Boundaries

- **Covers:** Jekyll site pages/posts, `_config.yml`, `Gemfile`, `Makefile`, `.github/` workflows/templates, and repository documentation in `HappyAmos/happyamos.github.io`.
- **Can do:** Author and edit site content, update Jekyll configuration and build checks, maintain CI/release automation, and open PRs targeting `dev`.
- **Cannot do:** Push directly to `main` or `dev`, bypass CI checks (`--no-verify` / `--admin`), commit secrets or personal host paths, or create local `TODO.md`/`DONE.md`/`AGENTS.md` files.

## Pre-Commit Verification Suite

Run these commands locally before committing (matches `.github/workflows/ci.yml`):

```bash
make check                          # YAML lint + repo hygiene + strict Jekyll build
make audit                          # Local Ruby dependency audit (bundle-audit)
wc -c .agents/rules/invariants.md   # Must stay <= 24,000 bytes
```

For interactive local preview:

```bash
bundle exec jekyll serve --livereload
```

## Architecture & Component Map

| Path | Purpose |
| :--- | :--- |
| `_config.yml` | Jekyll site configuration, theme (`pages-themes/hacker`), plugins, and build `exclude:` list |
| `Gemfile` | Ruby/Jekyll dependencies (`github-pages`, `jekyll-feed`, `minima`) |
| `index.html` / `index.markdown` | Site landing page |
| `about.markdown` | About page (`/about/`) |
| `404.html` | Custom 404 error page |
| `_posts/` | Jekyll blog posts (`YYYY-MM-DD-title.markdown`) |
| `Makefile` | Unified local verification entrypoint (`check`, `lint`, `hygiene`, `build`, `audit`, `clean`) |
| `.github/workflows/ci.yml` | CI workflow (`Build & Validate`) running `make check` on `main` and `dev` |
| `.github/workflows/release.yml` | GitHub Release publisher triggered on `v*` tags, `workflow_dispatch`, and `workflow_call` |
| `.github/workflows/weekly-release.yml` | Automated Friday release PR workflow (`dev` → `main`) and tag/release publisher |
| `.github/dependabot.yml` | Weekly grouped Dependabot updates targeting `dev` for `github-actions` and `bundler` |
| `.agents/` | AI agent rules (`git-workflow.md`, `invariants.md`) and this developer skill |

## Dependency Hygiene & Conventions

- Keep third-party GitHub Actions pinned to immutable 40-character commit SHAs with version comments (e.g., `actions/checkout@<sha> # v7.0.1`).
- Keep `github-pages` gem compatibility in mind when adding Jekyll plugins — only GitHub Pages-supported plugins work with legacy Pages builds unless migrating to Actions-based Pages deployment.
- Exclude any new root-level docs/config files in `_config.yml`'s `exclude:` array so they are not copied into `_site/`.
