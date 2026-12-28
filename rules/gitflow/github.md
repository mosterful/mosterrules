---
name: GitHub Flow
description: GitHub Flow on one long-lived branch, called master here and main when that is the release branch. Feature branches are cut from it and merge back through a reviewed pull request.
version: v202611.47.3
---

# GitHub Flow

Use this flow when the project has a single long-lived branch. Short-lived `feature/*` branches are cut from `master`, and the work merges back through a reviewed pull request.

This write-up calls the release branch `master`. If the repo ships from `main`, use that name in its place.

```mermaid
%%{init: {'gitGraph': {'mainBranchName': 'master', 'showCommitLabel': true}}}%%
gitGraph
    commit id: "prod"
    branch feature/example
    checkout feature/example
    commit id: "work"
    commit id: "more-work"
    checkout master
    merge feature/example tag: "release"
    branch feature/example-2
    checkout feature/example-2
    commit id: "work-2"
    checkout master
    merge feature/example-2 tag: "release-2"
```

## Branches

- **master** Protected branch. A pull request and an approval are required. What counts as approval is in [rules/github/ruleset.md](../github/ruleset.md). Cut every feature branch from here. After the feature merges, retarget and then delete the remote feature branch, as in [rules/agentic/devbot.md](../agentic/devbot.md).

## Branch Naming Convention

Feature branches are created from **master**.

- **With a ticket:** `feature/<ticket-id>`, optionally plus a short kebab-case description. Example: `feature/1234-add-export`.
- **Without a ticket:** `feature/<short-description>` in kebab-case. Example: `feature/update-catalog-system`.

## Keeping `master` current

Before opening the pull request, and again when `master` moves before the merge, bring the latest `master` into the feature branch by merge so the pull request merges cleanly. Rebase after review only as in [rules/agentic/devbot.md](../agentic/devbot.md). Keeping feature branches short-lived is the best way to avoid conflicts in the first place.
