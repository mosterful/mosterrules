# Rules

Each folder has its own table. A row matches that rule's front matter: name, description, and version. Versions follow [Date version](versioning/date.md). Add a row when a rule is added.

## agentic/

| Name                                            | Description                                                                                                                                                                                                                              | Version      |
| ----------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------ |
| [Dev bot](agentic/devbot.md)                    | One platform-neutral process to register a private GitHub App and use it as the pull request author. The agent pushes. The App opens the pull request and merges it. Covers the release gate too.                                        | v202612.53.4 |
| [3PS](agentic/3PS.md)                           | Third-party skills and plugins to install before the first prompt on any agent platform.                                                                                                                                                 | v202612.52.2 |
| [First principles](agentic/first-principles.md) | Reason from first principles when stuck or before a big or hard-to-undo change by stating the goal without a tool, separating facts from assumptions, and taking the smallest version that does the job.                                 | v202612.52.1 |
| [LLM Wiki Harness](agentic/llm-wiki-harness.md) | How agents capture, synthesize, search, version, and audit a personal LLM Wiki, where one agent may hold the Capturer and Curator roles, the Auditor stays read-only, with a human-gated learnings pipeline, local-only history, and QA. | v202612.53.2 |

## gitflow/

| Name                                      | Description                                                                                                                                                                             | Version      |
| ----------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------ |
| [GitHub Flow](gitflow/github.md)          | GitHub Flow on one long-lived branch, called master here and main when that is the release branch. Feature branches are cut from it and merge back through a reviewed pull request.     | v202612.52.5 |
| [Project GIT Flow](gitflow/skullcandy.md) | Two protected long-lived branches, master and qa, plus an optional long-lived dev. Features are cut from qa, promoted from the feature branch into qa, then released from qa to master. | v202612.53.2 |

## github/

| Name                                 | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                 | Version      |
| ------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------ |
| [Protected rules](github/ruleset.md) | Two standard active branch rulesets. Protected rules targets the default branch and needs one approval, code owner review, last-push approval, resolved conversations, signed commits, required CI, and a merge commit. QA rules targets qa with zero required human approvals, code owner review off, last-push approval off, and required CI plus high-risk-path-gate. On Protected rules and QA rules, each bypass list holds only the repository owner. | v202612.53.6 |
| [Biome](github/biome.md)             | The Biome configuration and workflow for any repository, including what front matter Biome checks and which status check to require.                                                                                                                                                                                                                                                                                                                        | v202612.53.1 |

## versioning/

| Name                               | Description                                                                                                                    | Version      |
| ---------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ | ------------ |
| [Date version](versioning/date.md) | A version is v, the ISO week-numbering year, that week's Thursday month, the ISO week, and an iteration, written vYYYYMM.WW.N. | v202612.52.2 |
