---
name: Biome
description: The Biome configuration and workflow for any repository, including what front matter Biome checks and which status check to require.
version: v202612.53.1
source: rules/github/biome.md
source_version: v202612.53.1
---

# Biome

One Biome setup for any repository and any agent. Copy the configuration and the workflow. Calling the workflow is the alternative. Then require the status check named here.

## What Biome checks

[Language support](https://biomejs.dev/introduction/language-support). `https://biomejs.dev/internals/language-support/` redirects there. Parsing, formatting, and linting are Supported for Markdown and for YAML.

`files.includes` in the configuration is `**/*.md`, so a `.yml` file is not checked. A repository that wants those files checked adds their paths to `includes`. A `.yml` file with a YAML syntax error fails `biome ci` with a parse error once its path is included.

## Front matter

[markdown.parser.frontmatter](https://biomejs.dev/reference/configuration/#markdownparserfrontmatter) is a boolean and defaults to `false`. The configuration sets it to `true`. A leading `---` opens the front matter block. The same section says Biome formats and lints that block as YAML.

Which of those run is set by other keys on that page:

- [markdown.formatter.enabled](https://biomejs.dev/reference/configuration/#markdownformatterenabled) defaults to `true`. The configuration sets it to `true`.
- [markdown.formatter.formatEmbeds](https://biomejs.dev/reference/configuration/#markdownformatterformatembeds) defaults to `true`. It formats front matter, fenced code blocks, and HTML blocks with that language's formatter. A block with a syntax error is formatted verbatim, and Biome still formats the rest of the file.
- [markdown.linter.enabled](https://biomejs.dev/reference/configuration/#markdownlinterenabled) defaults to `true`.
- [markdown.analyzeEmbeds](https://biomejs.dev/reference/configuration/#markdownanalyzeembeds) defaults to `false`. It runs the linter and assist actions on front matter, fenced code blocks, and HTML blocks, with that language's rules and actions. The configuration sets it to `true`. Invalid YAML in front matter then fails `biome ci`.

`npx @biomejs/biome@2.6.6 ci` on scratch files, with this configuration, did the following. The scratch files were not committed.

- Valid YAML was formatted. Extra spaces were collapsed, and list items were indented. `biome ci` failed while the file differed from that output.
- Invalid YAML inside a front matter block that has both fences failed `biome ci`. `name: [unterminated` was a parse error, "Insufficient indentation in flow collection". A missing closing quote was a parse error, "Missing closing `"` quote".
- A duplicate key was not reported. `lint/nursery/noDuplicateMapKeys` reports it, and only while `analyzeEmbeds` is `true`. That nursery rule is left off.
- Front matter with only `title`, and no `name`, `description`, or `version`, passed. Biome does not require those keys. The configuration reference does not check them. This standard adds no tool that does.
- A missing closing fence is not front matter. The formatter treated the opening `---` as a thematic break and inserted a blank line after it. That was a format difference, not a front matter syntax error.

## Configuration

`biome.json` at the repository root. The `$schema` version is `2.6.6`, the version the workflow pins.

```json
{
	"$schema": "https://biomejs.dev/schemas/2.6.6/schema.json",
	"files": {
		"includes": ["**/*.md"]
	},
	"markdown": {
		"parser": {
			"frontmatter": true
		},
		"formatter": {
			"enabled": true
		},
		"analyzeEmbeds": true
	}
}
```

## Workflow

The workflow file runs on `pull_request` for every base branch, and on `workflow_call`. Top-level `permissions` is `contents: read`. The job id is `biome`. Biome is pinned to `2.6.6` through `biomejs/setup-biome`, and that action is pinned to a commit SHA. The check command is `biome ci .`. [The template LICENSE](../LICENSE) is the MIT License. The YAML copy below is updated manually. Dependabot updates the host repository's `.github/workflows/biome.yml` and does not sync this Markdown copy.

```yaml
name: Biome

on:
  pull_request:
  workflow_call:

permissions:
  contents: read

jobs:
  biome:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
        with:
          persist-credentials: false
      - name: Setup Biome
        uses: biomejs/setup-biome@77af1e9ce0cc32955e83b0c3e30c28ae3b81cab7 # v2.8.0
        with:
          version: 2.6.6
      - name: Run Biome
        run: biome ci .
```

On a direct run, the check name is the job name. This job sets no `name`, so the check is `biome`. [Troubleshooting required status checks](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/troubleshooting-rules#troubleshooting-required-status-checks). [Protected rules](ruleset.md) and **QA rules** require `biome`. Record that check name in [`../VALUES.md`](../VALUES.md).

## Caller

The alternative to copying the workflow file is to call it. `actions/checkout` in a called workflow checks out the repository that hosts the caller. [Reusing workflow configurations](https://docs.github.com/en/actions/concepts/workflows-and-actions/reusing-workflow-configurations).

```yaml
name: Biome

on:
  pull_request:

permissions:
  contents: read

jobs:
  biome:
    permissions:
      contents: read
    uses: <workflow-owner>/<workflow-repo>/.github/workflows/biome.yml@6b2c8ac6049e8619b9f49bc552bf13df59dd0829
```

`<workflow-owner>/<workflow-repo>` is the repository that contains the reusable workflow. Fill `<workflow-owner>` and `<workflow-repo>` from [`../VALUES.md`](../VALUES.md). The applying repository stays `<owner>/<repo>`.

A reusable workflow's check name is `<job name> / <reusable job name>`. The caller job sets no `name`, so its job name is the id `biome`, and the called job name is `biome`. Require `biome / biome`. If the caller job id is not `biome`, require `<that job id> / biome`.

A reusable workflow stored in a public repository can be called from any repository. The caller references it as `{owner}/{repo}/.github/workflows/{filename}@{ref}`. [Access to reusable workflows](https://docs.github.com/en/actions/reference/workflows-and-actions/reusing-workflow-configurations#access-to-reusable-workflows). [Reuse workflows](https://docs.github.com/en/actions/how-tos/reuse-automations/reuse-workflows).

The caller repository's Actions permissions must allow that public reusable workflow. [Managing GitHub Actions settings for a repository](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository).

## Adopt

1. Copy `biome.json` to the repository root and copy `.github/workflows/biome.yml`. The required check is `biome`. The caller below is the alternative. Its check is `biome / biome`.
2. Run `npx @biomejs/biome@2.6.6 ci .` and fix what it reports.
3. Require that check in [Protected rules](ruleset.md) and **QA rules**. The copied workflow uses `biome`. The caller uses `biome / biome`.
