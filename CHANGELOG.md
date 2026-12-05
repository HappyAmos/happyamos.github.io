# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-12-05

### Fixed

- Removed duplicate root `index.html` that conflicted with `index.markdown` and produced an empty homepage.
- Updated `index.markdown`, `about.markdown`, and `404.html` layouts to `default` for compatibility with `pages-themes/hacker`.
- Replaced default Jekyll placeholder metadata in `_config.yml` and added starter homepage and about content.

### Added

- Initial Jekyll site scaffold (`_config.yml`, `Gemfile`, `index.html`, `index.markdown`, `about.markdown`, `404.html`, `_posts/`).
- Repository governance and community health files (`LICENSE`, `README.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, `ACCESSIBILITY.md`, `CHANGELOG.md`).
- GitHub issue templates, pull request template, Dependabot configuration, and CI/release workflows.
- `.agents/` workspace rules and developer skill.
