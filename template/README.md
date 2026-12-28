---
name: Template
description: Apply guide for the portable mosterrules template. A portable change to a rule in rules/ is mirrored here in the same pull request.
version: v202612.53.4
---

# Template

This folder is the portable cookie cutter. The mosterrules repository stays the one home. `rules/`, `scripts/open-pr.sh`, and `AGENTS.md` stay where they are, as the filled-in instance for that repository.

A project that applies this template carries the rules in its own `AGENTS.md`. It records the template version it came from, so a copy that falls behind can be spotted. Every project that applies this template also writes the required stamp.

Template version: `v202612.53.4`. That value follows [Date version](core/date.md). The released version is the `version` on this file on `master` after a release.

## Mirror

`template/` holds copies of the rules. A portable change to a rule in `rules/` is mirrored in `template/` in the same pull request. Setup-specific lines in `rules/` stay filled in for this repository. The matching lines in `template/` stay placeholders.

This file and each file under `core/`, `adapters/`, and `addons/` carries its own `version`. A copy of a source rule also points back, in front matter, to that source rule and the source's version. Apply step 3 strips front matter before pasting, so an applied project does not carry that pointer.

## Template version

Bump the template version in this file whenever a file in `template/` changes in a way a project should pick up. That includes a mirrored rule, this apply guide, [VALUES.md](VALUES.md), an adapter, or an add-on.

Use the same `vYYYYMM.WW.N` scheme as [Date version](core/date.md). `YYYY`, `MM`, and `WW` come from the ISO week of the change. For the template as a whole, `N` counts template changes, not changes to one rule. [Date version](core/date.md) says `N` counts per rule. That rule still applies to each rule file's own `version`. The folder version is separate.

- The first template change in an ISO week is `N` = `1`.
- Each further change to `template/` in that same ISO week raises `N` by 1.
- A new ISO week resets the template `N` to `1`.
- A change that only corrects a version number still counts as a template change.

When the template version changes, update the `version` in this file's front matter, the Template version line above, the stamp sample, and the marked `AGENTS.md` block example. A template file whose text changed also bumps that file's own `version`, with `N` counted for that file.

## Lessons

The repository owner alone approves a lesson for this template. A proposed lesson does not enter `template/` until that owner approves it.

## Layers

Apply the core. Add an adapter only for the host or tool the project uses.

- **Core, agent-agnostic.** [First principles](core/first-principles.md), [Date version](core/date.md), the [repo ADR template](core/adr.md), and [Roles and the release gate](core/release-gate.md).
- **Optional LLM Wiki add-on.** [LLM Wiki Harness](addons/llm-wiki-harness.md). Apply it only when the project is an LLM Wiki. It is not part of the base template.
- **Adapters.** [Dev bot](adapters/devbot.md), [GitHub Flow](adapters/github.md) or [Project GIT Flow](adapters/skullcandy.md), [Protected rules](adapters/ruleset.md), and [Biome](adapters/biome.md). Setup-specific lines are placeholders. Fill them from [VALUES.md](VALUES.md). Once the Biome adapter is chosen, Biome is required.
- **Optional 3PS.** [3PS](adapters/3PS.md) is batteries included, but removable. Leave that file out, and leave 3PS out of the project's `AGENTS.md` block, to skip it.

Left out of this folder: a copy of `scripts/open-pr.sh`, and this repository's own `AGENTS.md`. A project writes its own App-opening script from the steps in [Dev bot](adapters/devbot.md).

There is no generator, extra versioning scheme, or sync script.

## Apply

1. A project needs either a copied `template/` or access to this repository. Read `template/` from the mosterrules repository, or copy `template/` into the new repo. [LICENSE](LICENSE) allows that copy. A copy includes every file in this folder, including optional [3PS](adapters/3PS.md) and [LLM Wiki Harness](addons/llm-wiki-harness.md). Copying those files does not apply them. Leave 3PS and the harness out of the `AGENTS.md` block unless the project chose them. Relative links inside a copied `template/` resolve among the files in that folder. This folder has no link to `scripts/open-pr.sh`.
2. Fill in [VALUES.md](VALUES.md). Copy `biome.json` from [Biome](adapters/biome.md) first, or otherwise have it in place, before the formatter runs. Without `biome.json`, the formatter uses default settings, which do not treat front matter as front matter, and it adds a blank line after the opening `---` of files that have front matter. `biome.json` from that adapter sets `frontmatter: true`. Then run the Biome formatter on the filled files, for example `npx @biomejs/biome@2.6.6 check --write .`. Filling the "Your value" column changes table padding.
3. Pick GitHub Flow or Project GIT Flow. Write the repo's `AGENTS.md` to match, with the marked template block and version below. Put the applied core and the chosen adapters in that block. Keep the project's own notes outside it. Strip each source file's front matter before pasting. When pasting into `AGENTS.md`, drop every apply-time `Fill <...> from [../VALUES.md]` sentence. Replace remaining placeholders from [VALUES.md](VALUES.md). After pasting, drop every relative markdown link in the block and keep the link text. When that text is a path that exists only inside `template/`, replace the whole link with the applied section name of the target file: `../VALUES.md` becomes Values, `../core/release-gate.md` becomes Roles and the release gate, and `../adapters/devbot.md` becomes Dev bot. Keep `https://` links. Do not leave a relative link that only resolved inside `template/`. The applied block then has no broken relative links. After filling placeholders, keep `biome.json` in place and run the Biome formatter again on `AGENTS.md` and on [VALUES.md](VALUES.md).
4. Write the required stamp to the project root. The project chooses the file name `.<name>rules.yml`, where `<name>` is their last name or any name they want. `.mosterrules.yml` is the name for Moster.
5. Write an App-opening script from the steps in [Dev bot](adapters/devbot.md). This folder does not include that script. Once the Biome adapter is chosen, add the Biome files. Add **Protected rules** from [Protected rules](adapters/ruleset.md). Under Project GIT Flow, also add **QA rules** and create `.github/workflows/high-risk-path-gate.yml` from the inlined YAML in [Protected rules](adapters/ruleset.md).
6. If the project is an LLM Wiki, also apply [LLM Wiki Harness](addons/llm-wiki-harness.md).
7. Check that the pull request author is the App and the ruleset requires the named checks.
8. Land it through the target's normal reviewed pull request.

For a non-repo agent or tool, the core text is the reference, and the adapter is whatever instruction file that tool reads.

The stamp is required for every project that applies this template. The sample in this folder is named `.mosterrules.yml`, which is the name for Moster. Copy the sample to the project root under the name the project chose:

```yaml
template: mosterful/mosterrules
template_version: v202612.53.4
applied: YYYY-MM-DD
git_flow: github
adapters:
  - devbot
  - protected-rules
addons: []
core_changes: []
```

Required stamp adapter names are `devbot` and `protected-rules`. Add `biome` under `adapters` only when the Biome adapter is chosen. `git_flow` is `github` or `project`. Add `3ps` under `adapters` only when 3PS is applied. Add `llm-wiki-harness` under `addons` only when that add-on is applied. Nothing reads this file automatically. The `template` field is provenance for the stamp.

A downstream project records a core change it made in that stamp. Each recorded core change names the core rule, says what changed, and says whether it is a feature request or a bug report. Each recorded core change is one entry with `rule` (the core rule), `changed` (what changed), and `kind`. `kind` is `feature_request` or `bug_report`. A project with no local core changes leaves the list empty.

## Marked AGENTS.md block

```markdown
<!-- mosterrules-template begin version="v202612.53.4" -->

Applied from the mosterrules template v202612.53.4.

The core rules, the chosen git flow, and the chosen adapters live in this block.

<!-- mosterrules-template end -->
```

Replace the version with the template version being applied. Paste the applied rule text inside the markers. Handle relative markdown links as in apply step 3.

## Check the recorded version

A downstream project checks upstream by comparing its recorded template version with the released template version on `master`. This check assumes mosterrules is accessible. The behind check is a manual comparison. The person or agent updating the project runs it. The recorded version is the one in the marked `AGENTS.md` block and in the project's stamp. A project is behind when its recorded version is older than the released version. There is no sync script.

If the project is behind, refresh the marked block from the released `template/`, keep the project's own notes outside it, update the stamp, and open a reviewed pull request. If the project kept a copied `template/` folder, refresh that copy from the released `template/` in the same update. An update that refreshes only the `AGENTS.md` block leaves a stale copy of the rules in that folder.

## Propose a core change

A downstream project proposes a core change back by opening a GitHub issue on mosterrules when it can. If it cannot open an issue, it sends the proposal to the repository owner instead. Either way the change stays a proposal until the repository owner approves it. The repository owner alone approves lessons for the template.
