# mosterrules

Every repo. Any agent. Mosterful standards.

Agent-agnostic engineering standards. The same rules hold for any agent, editor, or platform.

## Standards

- **Dev bot.** A private GitHub App is the pull request identity. The agent pushes. The App opens the pull request and merges it. [Dev bot](rules/agentic/devbot.md).
- **3PS.** Third-party skills and plugins to install before the first prompt. [3PS](rules/agentic/3PS.md).
- **First principles.** State the goal before naming a tool, separate facts from assumptions, and take the smallest version that does the job. [First principles](rules/agentic/first-principles.md).
- **LLM Wiki Harness.** How agents capture, synthesize, search, version, and audit a personal LLM Wiki, where one agent may hold the Capturer and Curator roles, the Auditor stays read-only, with a human-gated learnings pipeline, local-only history, and QA. [LLM Wiki Harness](rules/agentic/llm-wiki-harness.md).
- **Git flows.** [GitHub Flow](rules/gitflow/github.md) for one long-lived branch. [Project GIT Flow](rules/gitflow/skullcandy.md) when the project keeps a `qa` branch.
- **Protected rules.** The branch ruleset template. **Protected rules** targets the default branch: deletions and force pushes are blocked, commits are signed, and a merge needs one approval, code owner review, resolved conversations, the Biome check, and a merge commit. **QA rules** targets `qa` with 0 required human approvals. A low-risk merge needs green CI, a passing `high-risk-path-gate`, and a clean code review by a reviewing agent or lead. High-risk paths on `qa` and `qa` -> `main` releases require the repository owner's human approval. [Protected rules](rules/github/ruleset.md).
- **Biome.** The configuration and the workflow, including the reusable workflow, and which status check to require. [Biome](rules/github/biome.md).
- **Date version.** Any version is `vYYYYMM.WW.N`: `v`, the ISO week-numbering year, that week's Thursday month, the ISO week, and an iteration. [Date version](rules/versioning/date.md).
- **Intake.** Agent skill for intake on the Mosterful Linear team. [Intake](skills/intake/SKILL.md).

[`rules/README.md`](rules/README.md) indexes every rule.

## Layout

- `rules/` holds the standards. [`rules/README.md`](rules/README.md) is the index.
- `rules/agentic/` holds the dev bot, the 3PS list, first principles, and the LLM Wiki harness.
- `rules/gitflow/` holds GitHub Flow and Project GIT Flow.
- `rules/github/` holds the ruleset template and Biome.
- `rules/versioning/` holds date versioning.
- `skills/` holds agent skills.
- `docs/learning/` holds the learning notes. [`docs/learning/karpathy-curriculum.md`](docs/learning/karpathy-curriculum.md) is the Karpathy curriculum.
- `docs/adr/` holds the repo-specific architecture decision records.
- `template/` holds the portable cookie cutter. [`template/README.md`](template/README.md) is the apply guide.
- `biome.json` is the Biome configuration. [`.github/workflows/biome.yml`](.github/workflows/biome.yml) is the workflow, and other repositories can call it.
- [`.github/workflows/high-risk-path-gate.yml`](.github/workflows/high-risk-path-gate.yml) is the high-risk path gate.
- `scripts/open-pr.sh` is the dev bot's pull request script.
- `AGENTS.md` is how to work in this repository.
- `CONTRIBUTING.md` is how to contribute. `LICENSE` is the MIT License. `SECURITY.md` is how to report a vulnerability. The templates under `.github/` are the issue and pull request templates.

## Use these standards

Follow the standard that matches the work.

Biome is the part a repository copies or calls.

- Copy `biome.json` and `.github/workflows/biome.yml`. The required check is `biome`.
- Or call the reusable workflow. The required check is `biome / biome`.

This repository runs `.github/workflows/biome.yml` directly on pull requests, so its check here is `biome`.

Any repository can call the workflow when the repository that holds it is public. The caller repository's Actions permissions must allow that public reusable workflow. The details are in [Biome](rules/github/biome.md). Require the check in [Protected rules](rules/github/ruleset.md).

## Release

This repository uses [Project GIT Flow](rules/gitflow/skullcandy.md). `main` and `qa` are the protected long-lived branches. Cut the feature branch from `qa`. The pull request into `qa` comes from the feature branch. A release is a pull request from `qa` into `main`.

## Work in this repository

[AGENTS.md](AGENTS.md) covers work in this repository.
