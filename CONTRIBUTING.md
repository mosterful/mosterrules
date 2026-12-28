# Contributing

Changes land through a pull request.

## Branch

This repository uses [Project GIT Flow](rules/gitflow/skullcandy.md). Cut the feature branch from `qa`.

- With a ticket: `feature/<ticket-id>`, optionally plus a short kebab-case description. Example: `feature/1234-add-export`.
- Without a ticket: `feature/<short-description>` in kebab-case. Example: `feature/update-catalog-system`.

Open the pull request into `qa`, from the feature branch. A release is a pull request from `qa` into `master`.

## Signed commits

[Protected rules](rules/github/ruleset.md) require signed commits. A push to `qa` or `master` has to be signed and verified.

## Biome

Format Markdown before you push:

```bash
npx @biomejs/biome@2.6.6 check --write .
```

The pull request workflow runs `biome ci .`. On this repository that check is named `biome`.

## Versions

Versions follow [Date version](rules/versioning/date.md).

A portable rule change is mirrored into `template/` in the same pull request.

## Review and merge

Review and merge follow [Protected rules](rules/github/ruleset.md). A `qa` -> `master` release needs the repository owner's human approval. A low-risk pull request into `qa` needs 0 required human approvals, green CI, a passing `high-risk-path-gate`, and a clean code review by a reviewing agent or lead. A pull request that touches a high-risk path on `qa` needs the repository owner's human approval.
