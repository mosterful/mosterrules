---
name: Repo ADR template
description: Repo-specific architecture and code decisions live in git under docs/adr/. They are never duplicated into an external wiki.
version: v202612.52.3
source: docs/adr/README.md
source_version: v202612.52.1
---

# Repo ADR template

Repo-specific architecture and code decisions live in git under `docs/adr/ADR-XXXX-<slug>.md`. They are never duplicated into an external wiki.

## Template

Each ADR is `docs/adr/ADR-XXXX-<slug>.md`.

```markdown
---
id: ADR-XXXX
status: proposed
date: YYYY-MM-DD
decider: ""
affects: []
superseded_by: ""
---

# ADR-XXXX: Title

## Context

The problem, constraints, and forces that make a decision necessary.

## Decision

The choice that was made.

## Rejected Alternatives

Options that were considered and ruled out, with why. Recording ruled-out options prevents agents from re-proposing them after context compaction.

## Consequences

What becomes easier, harder, or required after the decision.
```

`status` is one of `proposed`, `accepted`, `rejected`, or `superseded`.

## Governance & immutability

- **High bar.** Only structural or hard-to-reverse choices warrant an ADR.
- **Owner-only ratification.** Only the repo owner moves an ADR from `proposed` to `accepted`.
- **Immutability once accepted.** Never edit an accepted ADR's body. To supersede it, create a new ADR, prepend a `Superseded by` banner to the old ADR, and update its frontmatter (`status: superseded`, `superseded_by`).
