# Contributing to HappyAmos (`happyamos.github.io`)

Thank you for your interest in contributing! This guide explains how to set up the repository locally, run checks, and submit pull requests.

## Local Setup

1. Ensure you have Ruby `>= 3.2`, Bundler, and `make` installed.
2. Clone the repository and install gems:
   ```bash
   git clone https://github.com/HappyAmos/happyamos.github.io.git
   cd happyamos.github.io
   bundle install
   ```
3. Run the local verification suite to confirm everything passes:
   ```bash
   make check
   ```

## Branching & Release Cycle

This repository follows a **PR-only `dev` → `main` two-branch model**:

- **`main`**: Stable release branch deployed to GitHub Pages (`https://happyamos.github.io`). Strictly tracks published `v*.*.*` releases.
- **`dev`**: Active integration branch where all feature, fix, documentation, and dependency PRs merge.
- Direct pushes to `main` and `dev` are blocked by GitHub Repository Rulesets.

### Releases

- Versioning follows [Semantic Versioning](https://semver.org/) and changes are recorded in [CHANGELOG.md](CHANGELOG.md).
- An automated weekly release workflow runs on Friday evenings (`23:00 UTC`), checks for releasable commits (`feat`, `fix`, `perf`, `refactor`) on `dev` since the last tag, and opens a `chore(release): prepare vX.Y.Z` pull request into `main`.
- Merging the release PR into `main` tags `vX.Y.Z`, publishes the GitHub Release, and syncs the release commit back to `dev`.

## Pull Request Workflow

1. Create a descriptive branch from an up-to-date `origin/dev`:
   - `feat/<short-description>` — New pages, features, or layout enhancements
   - `fix/<short-description>` — Bug fixes or broken links/layouts
   - `docs/<short-description>` — Documentation updates
   - `chore/<short-description>` — Maintenance, CI, or dependency updates
2. Make your changes and run the full local check suite:
   ```bash
   make check
   ```
   Ensure zero errors or warnings before committing.
3. Write clear, concise commit messages using [Conventional Commits](https://www.conventionalcommits.org/) (e.g., `feat: add projects page`, `fix: correct header alignment`, `docs: update README`).
4. Push your branch and open a pull request targeting **`dev`**, linking any related GitHub Issues (e.g., `Closes #12`).
5. Wait for all required CI status checks to pass. Never bypass checks.

## Code of Conduct

All contributors are expected to follow our [Code of Conduct](CODE_OF_CONDUCT.md).
