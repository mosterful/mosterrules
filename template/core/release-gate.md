---
name: Roles and the release gate
description: Keep builder, tester, auditor, and lead roles apart. A test pass covers one sha. Done is live.
version: v202612.53.2
source: rules/agentic/devbot.md
source_version: v202612.53.2
---

# Roles and the release gate

This core section is the "Roles and the release gate" part of the Dev bot rule. The rest of that rule is the GitHub App adapter in [`../adapters/devbot.md`](../adapters/devbot.md).

- **Keep roles apart.** The owner agent builds and opens pull requests. A tester is read-only on the integration branch. An auditor is read-only on the default branch. A lead reviews and gates the release. Default-branch releases still require the repository owner's human approval. High-risk pull requests into `qa` require the named approver's human approval, as in [Protected rules](../adapters/ruleset.md). A low-risk feature pull request into `qa` needs 0 required human approvals. It may merge on green CI, a passing `high-risk-path-gate`, and a clean code review by a reviewing agent or lead.
- **A pass is for one sha.** A test pass covers the head it ran on. Any move of the tested branch voids it. Hold other merges into that branch until the release merges, or test the new head.
- **Test what the user gets.** Each fix ships with a test that fails without it. Check status codes, content types, and sizes, not only rendered text: an unknown route returns a real 404, and a shipped file is the real file, not a placeholder.
- **Protected previews.** Use a short-lived access link. Never print or commit it. Delete the link, cookies, and saved auth state after the run.
- **Done is live.** After a release, fetch the production artifact and confirm the change is there.
- **Current docs.** Read the current docs for a library or API before using it.
