# Git & Pull Request Workflow

This repository enforces a **PR-only `dev` → `main` two-branch model** (`GH013` branch protection applies to everyone, including admins).

## Branch Model

- **`main`**: Stable release branch deployed to GitHub Pages (`https://happyamos.github.io`). Strictly tracks published `v*.*.*` releases. Default branch for `git clone`.
- **`dev`**: Active integration branch where all feature, fix, documentation, and dependency PRs merge.
- Direct pushes to `main` and `dev` are blocked for everyone (including admins). Never attempt to bypass checks or rulesets (`--no-verify`, `--admin`).

## Standard PR Lifecycle

1. **Branch from up-to-date `origin/dev`:**
   ```bash
   git fetch origin
   git checkout -b <type>/<short-description> origin/dev
   ```
   Use descriptive prefixes: `feat/`, `fix/`, `docs/`, `chore/`.
2. **Run the full local pre-commit verification suite:**
   ```bash
   make check
   make audit
   wc -c .agents/rules/invariants.md
   ```
   Ensure zero warnings/errors and that `.agents/rules/invariants.md` remains ≤ 24,000 bytes.
3. **Commit and push:**
   ```bash
   git add -A
   git commit -m "<type>: <concise summary>"
   git push -u origin <branch>
   ```
4. **Open a Pull Request targeting `dev`:**
   ```bash
   gh pr create --base dev --head <branch> --title "<title>" --body "<summary and Closes #<n>>"
   ```
   Always include `Closes #<n>` in the PR body for any resolved GitHub Issues.
5. **Watch all required CI checks until green:**
   ```bash
   gh pr checks <PR> --watch --interval 15
   ```
   *(For automated Release PRs opened by `GITHUB_TOKEN`, run `gh pr close <PR> && gh pr reopen <PR>` with a user token to trigger required `pull_request` status checks.)*
6. **Squash-merge and sync local `dev`:**
   ```bash
   gh pr merge <PR> --squash --delete-branch
   git checkout dev && git pull --ff-only origin dev
   ```

## Base Branch Drift

If `origin/dev` advances while a PR is open:

```bash
git fetch origin
git rebase origin/dev
git push --force-with-lease
```

Re-run `gh pr checks <PR> --watch --interval 15` and verify all checks pass before merging.

## Large Binary Asset Push Hygiene

Before pushing binary assets (images, GIFs, videos):

1. Inspect unpushed blobs:
   ```bash
   git rev-list --objects origin/dev..HEAD
   ```
2. Never push superseded large binaries or blobs > 100 MB.
3. Squash intermediate asset commits so only the final optimized asset is uploaded.
