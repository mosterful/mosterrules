---
name: Project GIT Flow
description: Two protected long-lived branches, master and qa, plus an optional long-lived dev. Features are cut from qa, promoted from the feature branch into qa, then released from qa to master.
version: v202612.53.2
---

# Project GIT Flow

Use this flow when the project keeps a `qa` branch. It has two protected long-lived branches (`master`, `qa`). Add an unprotected `dev` branch only if the project needs an integration branch. When `dev` exists, it is long-lived. The diagram shows `dev` for that case. Feature branches are cut from `qa`. Test by merging into `dev` only when that branch exists, then promote the feature branch into `qa` and release to `master`.

This write-up calls the release branch `master`. If the repo ships from `main`, use that name in its place.

```mermaid
%%{init: {'gitGraph': {'mainBranchName': 'master', 'showCommitLabel': true}}}%%
gitGraph
    commit id: "prod"
    branch qa
    checkout qa
    commit id: "qa-base"
    commit id: "qa-current"
    branch dev
    checkout qa
    branch feature/example
    checkout feature/example
    commit id: "work"
    commit id: "more-work"
    checkout dev
    merge feature/example tag: "test"
    checkout qa
    merge feature/example tag: "promote"
    checkout master
    merge qa tag: "release"
```

## Branches

- **master** Protected branch. A pull request and the repository owner's approval are required. What counts as approval is in [rules/github/ruleset.md](../github/ruleset.md). The pull request may only come from **qa**.
- **qa** Protected branch. A pull request is required. A low-risk merge needs 0 required human approvals, green CI, a passing `high-risk-path-gate`, and a clean code review by a reviewing agent or lead. A pull request that touches a high-risk path needs the repository owner's human approval, enforced by `high-risk-path-gate`. What counts as approval is in [rules/github/ruleset.md](../github/ruleset.md). Cut every feature branch from here. The pull request into **qa** comes from the feature branch, not from **dev**. After the feature merges to **qa**, retarget and then delete the remote feature branch, as in [rules/agentic/devbot.md](../agentic/devbot.md).
- **dev** Optional, only if the project needs an integration branch. When it exists, it is unprotected, long-lived, and never deleted ([rules/agentic/devbot.md](../agentic/devbot.md)). Open a pull request from the feature branch into **dev** and merge it for testing. Follow step 8 of [rules/agentic/devbot.md](../agentic/devbot.md).

## Branch Naming Convention

Feature branches are created from **qa**.

- **With a ticket:** `feature/<ticket-id>`, optionally plus a short kebab-case description. Example: `feature/1234-add-export`.
- **Without a ticket:** `feature/<short-description>` in kebab-case. Example: `feature/update-catalog-system`.

## Merge Conflicts

A conflict while merging into `dev` means do not take `dev` commits onto the feature branch.

- Reset `dev` to `qa`, then merge the feature again. The person who can write to the repo does the reset. The branch stays.
- If it still conflicts, branch from `qa` and reapply only your own edits, the diff against `qa`. Do not merge or cherry-pick the old branch.
