# Project Invariants

> Keep this file concise (strictly **≤ 24,000 bytes**). Place deep architecture or developer references in `.agents/skills/happyamos-developer/SKILL.md`.

## 1. User Request Sanity & Clarification Gate

If a user request is ambiguous, contradictory, counterproductive, or conflicts with the existing repository state, **halt and ask for clarification** before making destructive or irreversible changes.

## 2. Mandatory Git PR & CI Workflow

- Follow `.agents/rules/git-workflow.md` strictly (`dev` → `main`, PR-only).
- **Zero Check-Bypass Policy:** Never use `git commit --no-verify`, `git push --no-verify`, `gh pr merge --admin`, or weaken/comment out failing checks or tests to force a green build. Fix the root cause.

## 3. Testing, Security Audit & Code Quality Invariants

Before committing or opening a PR, run the full local verification suite and ensure zero errors/warnings:

```bash
make check
make audit
wc -c .agents/rules/invariants.md   # must be <= 24000 bytes
```

- **Bug-Fix Reproduction & Cross-View Parity Gate:** Before fixing or closing any bug issue, reproduce the exact reported symptom against unmodified default config/state (not only mutated fixtures) in a failing test or reproducible build check. When two views render the same value, assert parity across all items.

## 4. Secrets & Path Hygiene

- Never commit `.env` files, API keys, tokens, credentials, personal hostnames, or hardcoded absolute user paths (e.g., `/home/<user>/...`).
- Use relative paths, environment variables, or dynamic path resolution.

## 5. GitHub Issues Task Execution & Lifecycle

- Use the GitHub Issue tracker (`gh issue list`, `gh issue view <n>`, `gh issue comment <n>`) as the authoritative backlog. Do **not** create local `TODO.md`, `DONE.md`, or root `AGENTS.md` files.
- Complete each issue end-to-end (reproduce/verify, PR to `dev`, CI green, squash-merge, sync `dev`) before starting the next. Include `Closes #<n>` in the PR body so merging auto-closes the issue.
- Task precedence when issues conflict:
  `CRITICAL` / `CRITICAL BUG` > `BUG` > `RESPONSIVENESS` > `UI` > `FEATURE` > `REQUEST` > `RESEARCH`.

## 6. Project-Specific Invariants

- **Jekyll Exclusion Parity:** Any non-site repository governance, tooling, or metadata file added at the repo root (e.g., `README.md`, `CONTRIBUTING.md`, `Makefile`, `.agents/`, `.github/`) **must** be listed under `exclude:` in `_config.yml` so Jekyll does not publish it to `_site/`.
- **Badge-to-Workflow Parity:** Every GitHub Actions badge in `README.md` must match an existing `.github/workflows/*.yml` file, and the `Release` badge must remain first under `# HappyAmos`.
