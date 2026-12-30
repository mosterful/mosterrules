Push your branch, then run `scripts/open-pr.sh <branch> qa "<title>" "<body>"`. Don't use Cursor's create-PR action.

`MOSTERFUL_DEV_APP_ID` and `MOSTERFUL_DEV_PRIVATE_KEY_B64` must be set.

How to set up that GitHub App is in `rules/agentic/devbot.md`.

Any version, in any repository, follows `rules/versioning/date.md`: prepend `v` to the ISO week-numbering year, the two-digit month of that week's Thursday, the ISO week, and the iteration (`vYYYYMM.WW.N`).

Format Markdown with `npx @biomejs/biome@2.6.6 check --write .`.

Pull request CI runs `biome ci .` (check name `biome`); `shellcheck scripts/*.sh .github/workflows/high-risk-match.sh`, `actionlint -shellcheck=shellcheck`, and `bash scripts/test-high-risk-paths.sh` (check name `shell`); and `bash scripts/check-rule-drift.sh` (check name `rule-drift`).

Local equivalents:

```bash
npx @biomejs/biome@2.6.6 ci .
shellcheck scripts/*.sh .github/workflows/high-risk-match.sh
actionlint -shellcheck=shellcheck
bash scripts/test-high-risk-paths.sh
bash scripts/check-rule-drift.sh
```

Repo-level architecture decisions live in `docs/adr/`. See `docs/adr/README.md`.

A portable rule change is mirrored into `template/` in the same pull request.

## Git flow

This repo uses `rules/gitflow/skullcandy.md`. Feature branches are cut from `qa` and pull requests target `qa`. A release is a `qa` -> `main` pull request.
