# HappyAmos

[![Release](https://img.shields.io/github/v/release/HappyAmos/happyamos.github.io?label=Release)](https://github.com/HappyAmos/happyamos.github.io/releases/latest)
[![CI](https://github.com/HappyAmos/happyamos.github.io/actions/workflows/ci.yml/badge.svg)](https://github.com/HappyAmos/happyamos.github.io/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Overview

Personal GitHub Pages website for **HappyAmos**, built with [Jekyll](https://jekyllrb.com/) and hosted at [https://happyamos.github.io](https://happyamos.github.io).

## Features

- Static site generation powered by Jekyll and the `github-pages` gem
- Remote theme support via `jekyll-remote-theme` (`pages-themes/hacker`)
- Atom feed generation via `jekyll-feed`
- Automated CI validation, Dependabot updates, and SemVer release workflows

## Prerequisites

- Ruby `>= 3.2`
- Bundler (`gem install bundler`)
- GNU `make`

## Installation

Clone the repository and install Ruby dependencies:

```bash
git clone https://github.com/HappyAmos/happyamos.github.io.git
cd happyamos.github.io
bundle install
```

## Usage

Run the local Jekyll development server with live reload:

```bash
bundle exec jekyll serve --livereload
```

Then open `http://127.0.0.1:4000` in your browser.

To build the static site into `_site/`:

```bash
make build
```

## Development / Testing

Run the unified local verification suite (matches CI):

```bash
make check
```

Available targets:

- `make check` — Run YAML/config validation, repository hygiene checks, and a strict Jekyll build
- `make lint` — Validate YAML syntax for `_config.yml` and `.github/` workflows/templates
- `make build` — Build the site with `bundle exec jekyll build --strict_front_matter`
- `make audit` — Run local dependency vulnerability audit (`bundle-audit`, if installed)
- `make clean` — Remove generated `_site/` and `.jekyll-cache/` directories

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for the branching model (`dev` → `main`), pull request guidelines, and local verification instructions.

## Security

To report a security vulnerability privately, please see [SECURITY.md](SECURITY.md).

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.
