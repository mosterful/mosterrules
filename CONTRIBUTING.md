# Contributing

Changes land through a pull request.

## Branch

This repository uses [Project GIT Flow](rules/gitflow/skullcandy.md). Cut the feature branch from `qa`.

- With a ticket: `feature/<ticket-id>`, optionally plus a short kebab-case description. Example: `feature/1234-add-export`.
- Without a ticket: `feature/<short-description>` in kebab-case. Example: `feature/update-catalog-system`.

Open the pull request into `qa`, from the feature branch. A release is a pull request from `qa` into `main`.

## Signed commits

[Protected rules](rules/github/ruleset.md) require signed commits. A push to `qa` or `main` has to be signed and verified.

## Checks

Format Markdown before you push:

```bash
npx @biomejs/biome@2.6.6 check --write .
```

Pull request workflows run these checks:

- `biome ci .` (check name `biome`)
- `shellcheck scripts/*.sh .github/workflows/high-risk-match.sh`, `actionlint -shellcheck=shellcheck`, and `bash scripts/test-high-risk-paths.sh` (check name `shell`)
- `bash scripts/check-rule-drift.sh` (check name `rule-drift`)

Local equivalents:

```bash
npx @biomejs/biome@2.6.6 ci .
shellcheck scripts/*.sh .github/workflows/high-risk-match.sh
actionlint -shellcheck=shellcheck
bash scripts/test-high-risk-paths.sh
bash scripts/check-rule-drift.sh
```

## Versions

Versions follow [Date version](rules/versioning/date.md).

A portable rule change is mirrored into `template/` in the same pull request.

## Review and merge

Review and merge follow [Protected rules](rules/github/ruleset.md). A `qa` -> `main` release needs the repository owner's human approval. A low-risk pull request into `qa` needs 0 required human approvals, green CI, a passing `high-risk-path-gate`, and a clean code review by a reviewing agent or lead. A pull request that touches a high-risk path on `qa` needs the repository owner's human approval.
