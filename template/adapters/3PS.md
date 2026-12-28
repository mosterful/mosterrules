---
name: 3PS
description: Third-party skills and plugins to install before the first prompt on any agent platform.
version: v202612.52.2
source: rules/agentic/3PS.md
source_version: v202611.47.3
---

# 3PS

Optional adapter. Batteries included, but removable. Leave this file out of the applied project, and leave 3PS out of that project's AGENTS.md block, to skip it.

Third-party skills (3PS) are installed before the first prompt. Where the official page gives an install prompt, paste that. Otherwise follow the linked install page.

## I have ADHD

A skill for a coding assistant that stops it from burying the answer. Action first. Steps numbered. No "Hope this helps!" Source: [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd).

The [README](https://github.com/ayghri/i-have-adhd) install is this prompt. Paste it into the CLI:

```text
Install the i-have-adhd skill/plugin from https://github.com/ayghri/i-have-adhd, refer to the repo's AGENTS.md for instructions.
```

## ponytail

Ponytail puts a lazy senior developer inside the agent: write only what the task needs, and never cut validation, error handling, security, or accessibility. Source: [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail). Install only from that GitHub repo or `@dietrichgebert/ponytail` on npm.

Install from the README [Install](https://github.com/DietrichGebert/ponytail/blob/main/README.md#install) section and from [INSTALL.md](https://github.com/DietrichGebert/ponytail/blob/main/INSTALL.md).

## Context7

Context7 pulls up-to-date, version-specific documentation and code examples straight from the source into the coding agent. Source: [upstash/context7](https://github.com/upstash/context7).

The [installation guide](https://context7.com/docs/installation) install is this prompt. Paste it into the coding agent:

```text
Read https://context7.com/get-started.md and set up Context7
```

## Superpowers

Superpowers is a software development methodology for coding agents, built from composable skills and startup instructions that make the agent use them. Source: [obra/superpowers](https://github.com/obra/superpowers).

Install from the README [Installation](https://github.com/obra/superpowers/blob/main/README.md#installation) section.

## UI/UX Skills

On any repository doing frontend work, use these for new or redesigned UI, while bug fixes, cleanups, and pixel-identical work skip them.

### UI UX Pro Max

UI UX Pro Max is an agent skill that provides design intelligence for professional UI across platforms and frameworks. Source: [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill), [https://uupm.cc/](https://uupm.cc/).

Install from the README [Installation](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/main/README.md#installation) section.

### Taste

Taste Skill gives a coding agent art direction, reference images, and a browser check. Source: [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill).

Install from the README [Install](https://github.com/Leonxlnx/taste-skill/blob/main/README.md#install) section.

### Impeccable

Impeccable is a design vocabulary for a coding agent. Steer with `polish` and `bolder`, and review with `critique` and `audit`. Source: [pbakaus/impeccable](https://github.com/pbakaus/impeccable).

Install from the README [Installation](https://github.com/pbakaus/impeccable/blob/main/README.md#installation) section. The same install is in the [docs](https://impeccable.style/docs/).

### Skills For Designers and Engineers

Skills For Designers and Engineers is a pack of agent skills that help agents make better UI and animation decisions. The main skill is `emil-design-eng` (mostly animation, plus some design advice). Source: [emilkowalski/skills](https://github.com/emilkowalski/skills).

Install from the README [Install](https://github.com/emilkowalski/skills/blob/main/README.md#install) section with `npx skills@latest add emilkowalski/skills`. Each skill is documented at [aiforui.dev/skills](https://aiforui.dev/skills).

### Mobbin

Mobbin is a UI reference library of real product screens. Search it through its MCP with `search_screens`, `search_sections`, and `search_flows`. Source: [Mobbin MCP](https://docs.mobbin.com/mcp/introduction). That page limits the server to Pro, Team, and Enterprise plans.

Connect a client from [Other clients](https://docs.mobbin.com/mcp/clients/other). The server URL there is `https://api.mobbin.com/mcp`. The tools are listed in [Features](https://docs.mobbin.com/mcp/features).
