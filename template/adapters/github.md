---
name: GitHub Flow
description: GitHub Flow on one long-lived branch, called `<default-branch>` here. Feature branches are cut from it and merge back through a reviewed pull request.
version: v202612.52.5
source: rules/gitflow/github.md
source_version: v202611.47.3
---

# GitHub Flow

Use this flow when the project has a single long-lived branch. Short-lived `feature/*` branches are cut from `<default-branch>`, and the work merges back through a reviewed pull request.

This write-up calls the release branch `<default-branch>`. Fill that name from [`../VALUES.md`](../VALUES.md).

```mermaid
%%{init: {'gitGraph': {'mainBranchName': '<default-branch>', 'showCommitLabel': true}}}%%
gitGraph
    commit id: "prod"
    branch feature/example
    checkout feature/example
    commit id: "work"
    commit id: "more-work"
    checkout <default-branch>
    merge feature/example tag: "release"
    branch feature/example-2
    checkout feature/example-2
    commit id: "work-2"
    checkout <default-branch>
    merge feature/example-2 tag: "release-2"
```

## Branches

- **`<default-branch>`** Protected branch. A pull request and an approval are required. What counts as approval is in [Protected rules](ruleset.md). Cut every feature branch from here. After the feature merges, retarget and then delete the remote feature branch, as in [Dev bot](devbot.md). Fill `<default-branch>` from [`../VALUES.md`](../VALUES.md).

## Branch Naming Convention

Feature branches are created from **`<default-branch>`**. Fill that name from [`../VALUES.md`](../VALUES.md).

- **With a ticket:** `feature/<ticket-id>`, optionally plus a short kebab-case description. Example: `feature/1234-add-export`.
- **Without a ticket:** `feature/<short-description>` in kebab-case. Example: `feature/update-catalog-system`.

## Keeping `<default-branch>` current

Before opening the pull request, and again when `<default-branch>` moves before the merge, bring the latest `<default-branch>` into the feature branch by merge so the pull request merges cleanly. Rebase after review only as in [Dev bot](devbot.md). Keeping feature branches short-lived is the best way to avoid conflicts in the first place. Fill `<default-branch>` from [`../VALUES.md`](../VALUES.md).
