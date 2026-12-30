---
name: Protected rules
description: Two standard active branch rulesets. Protected rules targets the default branch and needs one approval, code owner review, last-push approval, resolved conversations, signed commits, required CI, and a merge commit. QA rules targets qa with zero required human approvals, code owner review off, last-push approval off, and required CI plus high-risk-path-gate. On Protected rules and QA rules, each bypass list holds only the repository owner.
version: v202612.53.5
---

# Protected rules

The two standard branch rulesets on `<owner>/<repo>` are **Protected rules** and **QA rules**. Enforcement is **Active** on both. A merge lock, when allowed, is a separate ruleset described in [Merge lock](#merge-lock). **Protected rules** targets the default branch (`~DEFAULT_BRANCH`) only. **QA rules** targets `refs/heads/qa` only. On **Protected rules** and **QA rules**, each bypass list holds only the repository owner. Those lists never hold a GitHub App, and they never hold an agent. A bypass on those two rulesets exists only for the owner's own hand merges. Even then, the owner merges with a merge commit, never squash or rebase. When a merge lock is on, a hand merge follows [Merge lock](#merge-lock). Which long-lived branches are never deleted is in [rules/agentic/devbot.md](../agentic/devbot.md). [Creating rulesets for a repository](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#granting-bypass-permissions-for-your-branch-or-tag-ruleset).

[Creating rulesets for a repository](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository), [Available rules for rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets).

## Protected rules

**Protected rules** targets the default branch (`~DEFAULT_BRANCH`) only.

### Rules

- **Restrict deletions.** Only someone with bypass can delete a targeted branch. On **Protected rules** and **QA rules**, the only bypass is the repository owner, and a bypass exists only for that owner's own hand merges. Which long-lived branches are never deleted is in [rules/agentic/devbot.md](../agentic/devbot.md). See [Merge lock](#merge-lock).
- **Block force pushes.** This is the `non_fast_forward` rule. It is on by default. A push has to be a fast-forward.
- **Require signed commits.** A push to a targeted branch has to be signed and verified. Every head commit must be verified before the App merges, because an unsigned commit blocks the merge even with merge-commit-only.

**Require a pull request before merging.** Every change to a targeted branch comes in through a pull request.

- Required approving reviews: 1.
- **Dismiss stale pull request approvals when new commits are pushed.**
- **Require review from Code Owners.** The available-rules article calls this requiring reviews from code owners. It depends on a CODEOWNERS file in `.github/`, the repository root, or `docs/` that names the owner. This repository uses [`.github/CODEOWNERS`](../../.github/CODEOWNERS).
- **Require approval of the most recent reviewable push.** The last person to push cannot be the only approver.
- **Require conversation resolution before merging.** Every review thread on the pull request is resolved. The available-rules article calls this requiring all comments on the pull request to be resolved.
- Allowed merge methods: **merge** only. The article calls this a required merge type. Squash and rebase stay off on the rule. A bypass skips that rule, so turn off squash merging and rebase merging in the repository's merge settings. On the **General** settings page, under **Pull Requests**, clear **Allow squash merging** and **Allow rebase merging**, and leave **Allow merge commits** selected. A bypassing admin then cannot choose squash or rebase. [Configuring commit squashing for pull requests](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/configuring-commit-squashing-for-pull-requests), [Configuring commit rebasing for pull requests](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/configuring-commit-rebasing-for-pull-requests), [Configuring commit merging for pull requests](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/configuring-commit-merging-for-pull-requests), [About merge methods on GitHub](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/about-merge-methods-on-github).

**Require status checks to pass before merging.** `biome`, from the GitHub Actions app, is the baseline required check when the repository copied the workflow. `biome / biome` is the baseline required check when the repository calls the reusable workflow. [Biome](biome.md) names both. For a workflow, the check name is the job name. In [`.github/workflows/biome.yml`](../../.github/workflows/biome.yml) that job name is `biome`.

### Create it

1. On GitHub, open the main page of `<owner>/<repo>`.
2. Under the repository name, click **Settings**. If you cannot see the **Settings** tab, open the dropdown menu, then click **Settings**.
3. In the left sidebar, under **Code, planning, and automation**, click **Rulesets**, then click **Rulesets**.
4. Click **New ruleset**.
5. Click **New branch ruleset**.
6. Under **Ruleset name**, type `Protected rules`.
7. The form opens on **Disabled**. Click **Disabled** and select **Active**.
8. The **Bypass list** holds only the repository owner. Do not add a GitHub App, an agent, or any other role, team, or person.
9. Under **Target branches**, select **Add a target** and include the default branch. That target is `~DEFAULT_BRANCH`.
10. Under **Branch protections**, select **Restrict deletions**, **Block force pushes**, **Require signed commits**, **Require a pull request before merging**, and **Require status checks to pass before merging**. The creating-rulesets article calls the last one **Require status checks before merging**.
11. On the pull request rule, set one required approval, **Dismiss stale pull request approvals when new commits are pushed**, **Require review from Code Owners**, **Require approval of the most recent reviewable push**, **Require conversation resolution before merging**, and allowed merge methods **merge** only. Clear **Require an additional approval for unattributed Copilot pull requests**. GitHub turns it on by default.
12. On the status check rule, in **Additional settings**, enter the baseline check, set the source to GitHub Actions, and click the add control so the check is saved. Enter `biome` when the repository copied the workflow. Enter `biome / biome` when it calls the reusable workflow. On this repository, enter `GitGuardian Security Checks`, set the source to the GitGuardian app, and click the add control so the check is saved. On another repository, add a check only when it reports on every pull request. Clear **Require branches to be up to date before merging**. It is checked by default.
13. Click **Create**. **Active** takes effect immediately.

## QA rules

**QA rules** targets `refs/heads/qa` only.

### Rules

- **Restrict deletions.** Only someone with bypass can delete a targeted branch. On **Protected rules** and **QA rules**, the only bypass is the repository owner, and a bypass exists only for that owner's own hand merges. Which long-lived branches are never deleted is in [rules/agentic/devbot.md](../agentic/devbot.md). See [Merge lock](#merge-lock).
- **Block force pushes.** This is the `non_fast_forward` rule. It is on by default. A push has to be a fast-forward.
- **Require signed commits.** A push to a targeted branch has to be signed and verified. Every head commit must be verified before the App merges, because an unsigned commit blocks the merge even with merge-commit-only.

**Require a pull request before merging.** Every change to a targeted branch comes in through a pull request.

- Required approving reviews: 0.
- **Require review from Code Owners** is off (`require_code_owner_review: false`).
- **Require approval of the most recent reviewable push** is off (`require_last_push_approval: false`).
- **Require conversation resolution before merging.** Every review thread on the pull request is resolved. The available-rules article calls this requiring all comments on the pull request to be resolved.
- Allowed merge methods: **merge** only. The article calls this a required merge type. Squash and rebase stay off on the rule. A bypass skips that rule, so turn off squash merging and rebase merging in the repository's merge settings. On the **General** settings page, under **Pull Requests**, clear **Allow squash merging** and **Allow rebase merging**, and leave **Allow merge commits** selected. A bypassing admin then cannot choose squash or rebase. [Configuring commit squashing for pull requests](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/configuring-commit-squashing-for-pull-requests), [Configuring commit rebasing for pull requests](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/configuring-commit-rebasing-for-pull-requests), [Configuring commit merging for pull requests](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/configuring-commit-merging-for-pull-requests), [About merge methods on GitHub](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/about-merge-methods-on-github).

**Require status checks to pass before merging.** The same baseline CI checks as **Protected rules**, plus `high-risk-path-gate` from the GitHub Actions app. For a workflow, the check name is the job name. In [`.github/workflows/high-risk-path-gate.yml`](../../.github/workflows/high-risk-path-gate.yml) that job name is `high-risk-path-gate`. That check requires the repository owner's approval on the current head sha when a pull request touches a high-risk path.

A low-risk merge into `qa` needs 0 required human approvals. It requires green CI, a passing `high-risk-path-gate`, and a clean code review by a reviewing agent or lead. A pull request that touches a high-risk path on `qa`, and a `qa` -> `master` release, requires the repository owner's human approval.

On `qa`, [`.github/workflows/high-risk-path-gate.yml`](../../.github/workflows/high-risk-path-gate.yml) runs on `pull_request`, so a pull request can edit that workflow file itself. That is an accepted residual risk: `master` still enforces the repository owner's human approval, Code Owners, and last-push approval, and every `qa` pull request receives a clean code review by a reviewing agent or lead before merge.

### Create it

1. On GitHub, open the main page of `<owner>/<repo>`.
2. Under the repository name, click **Settings**. If you cannot see the **Settings** tab, open the dropdown menu, then click **Settings**.
3. In the left sidebar, under **Code, planning, and automation**, click **Rulesets**, then click **Rulesets**.
4. Click **New ruleset**.
5. Click **New branch ruleset**.
6. Under **Ruleset name**, type `QA rules`.
7. The form opens on **Disabled**. Click **Disabled** and select **Active**.
8. The **Bypass list** holds only the repository owner. Do not add a GitHub App, an agent, or any other role, team, or person.
9. Under **Target branches**, select **Add a target** and include the `qa` branch by pattern. That ref is `refs/heads/qa`. The pattern examples in the docs are branch names, so the pattern is `qa`.
10. Under **Branch protections**, select **Restrict deletions**, **Block force pushes**, **Require signed commits**, **Require a pull request before merging**, and **Require status checks to pass before merging**. The creating-rulesets article calls the last one **Require status checks before merging**.
11. On the pull request rule, set required approvals to 0, leave **Require review from Code Owners** off, leave **Require approval of the most recent reviewable push** off, select **Require conversation resolution before merging**, and allowed merge methods **merge** only. Clear **Require an additional approval for unattributed Copilot pull requests**. GitHub turns it on by default.
12. On the status check rule, in **Additional settings**, enter the baseline check, set the source to GitHub Actions, and click the add control so the check is saved. Enter `biome` when the repository copied the workflow. Enter `biome / biome` when it calls the reusable workflow. Enter `high-risk-path-gate`, set the source to GitHub Actions, and click the add control so the check is saved. On this repository, enter `GitGuardian Security Checks`, set the source to the GitGuardian app, and click the add control so the check is saved. On another repository, add a check only when it reports on every pull request. Clear **Require branches to be up to date before merging**. It is checked by default.
13. Click **Create**. **Active** takes effect immediately.

## Optional

Turn **Require code scanning results** and **Require code quality results** on only where that analysis is already configured and the repository's languages are supported. This repository is Shell and Markdown, and code scanning is not enabled, so both stay off.

**Require code scanning results.** Under **Required tools and alert thresholds**, add a tool, for example CodeQL. Next to that tool, set **Alerts** to **Errors** and **Security alerts** to **High or higher**. The rule prevents a merge when a required tool finds a code scanning alert of the severity defined in the ruleset, when that tool's analysis is still in progress, or when a required tool is not configured for the repository. Code scanning is available for public repositories on GitHub.com, and for organization-owned repositories on GitHub Team, GitHub Enterprise Cloud, or GitHub Enterprise Server, with GitHub Code Security enabled. [Available rules for rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#require-code-scanning-results), [Set code scanning merge protection](https://docs.github.com/en/code-security/how-tos/find-and-fix-code-vulnerabilities/manage-your-configuration/set-merge-protection).

**Require code quality results.** Set **Severity** to **Errors**. That blocks a pull request with unresolved code quality errors. The threshold has an impact only when GitHub Code Quality is enabled and the repository has code in a supported language. Rule-based analysis covers C#, Go, Java, JavaScript, Python, Ruby, and TypeScript. GitHub Code Quality is available on GitHub Team and GitHub Enterprise Cloud. [Available rules for rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#require-code-quality-results), [GitHub Code Quality](https://docs.github.com/en/code-security/concepts/code-quality/code-quality), [Setting code quality thresholds for pull requests](https://docs.github.com/en/code-security/how-tos/maintain-quality-code/set-pr-thresholds).

**Require branches to be up to date before merging.** Leave it off. With **Dismiss stale pull request approvals when new commits are pushed** or **Require approval of the most recent reviewable push** on, GitHub dismisses approvals when the merge base changes regardless of this checkbox. The checkbox only adds a required branch update and another CI run.

**Other required checks.** Anything beyond that baseline check is per repository. On `<owner>/<repo>`, read the check runs that already report on a recent pull request head, `GET /repos/<owner>/<repo>/commits/<sha>/check-runs`. Add each check that reports on every pull request. Enter its exact check name, and select that check's app as the expected source of status updates. The app must be installed on the repository with the `statuses:write` permission, must have recently submitted a check run, and must be associated with a pre-existing required status check in the ruleset. If another person or integration sets the status, merging is not allowed. This repository also has `GitGuardian Security Checks` from the GitGuardian app. A workflow check's name is the job name. Another app's check uses its check name. A required check that never reports leaves the pull request "Waiting for status to be reported" and blocks the merge, so leave off a check that does not run on every pull request. Remove a required check when its app or workflow is removed. [Available rules for rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#require-status-checks-to-pass-before-merging), [Troubleshooting rules](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/troubleshooting-rules#troubleshooting-required-status-checks), [Troubleshooting required status checks](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/troubleshooting-required-status-checks).

## Merge lock

A merge lock is allowed only when all of these hold:

1. The lock is its own ruleset, and its only rule is **Restrict updates**. The lock targets the default branch, which is the release branch.
2. The App is the only entry on that ruleset's bypass list, set to **For pull requests only**.
3. The App is never on the bypass list of a ruleset that holds approvals, checks, or signing, including **Protected rules** and **QA rules**.

[Available rules for rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#restrict-updates) says that if **Restrict updates** is selected, only users with bypass permissions can push to branches or tags whose name matches the pattern. [Creating rulesets for a repository](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#granting-bypass-permissions-for-your-branch-or-tag-ruleset) says that with **For pull requests only**, the selected actor is required to open a pull request to make changes, and can then choose to bypass any branch protections and merge that pull request. That is why the lock may hold no other rule.

Everything else stays forbidden, including the App on a classic branch protection bypass list.

This section only describes when a lock is allowed. A bot never creates, changes, or removes a lock without the repository owner's explicit yes.

Why this is allowed: the lock makes the App's merge the only way into the release branch, and the other rulesets still apply to that merge. [About rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets#about-rule-layering) says that if multiple rulesets target the same branch or tag, the rules in each of these rulesets are aggregated, and all rules apply.

Emergency off switch: the owner sets the lock ruleset to **Disabled**, merges by hand with a merge commit, then sets it back to **Active**. [Creating rulesets for a repository](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#using-ruleset-enforcement-statuses) names **Disabled** and **Active**: a **Disabled** ruleset is not enforced, and an **Active** ruleset is enforced.
