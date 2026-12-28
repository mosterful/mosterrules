---
name: First principles
description: Reason from first principles when stuck or before a big or hard-to-undo change by stating the goal without a tool, separating facts from assumptions, and taking the smallest version that does the job.
version: v202612.52.1
source: rules/agentic/first-principles.md
source_version: v202612.51.1
---

# First principles

Routine work follows the patterns already in place. Reason from first principles when you are stuck, when a change is big or hard to undo, or when nobody can say why something is done a certain way.

Source: BookNoteApp, [How to Use First Principles Thinking to Solve Any Problem](https://x.com/BookNoteApp/status/2132830542512943392).

## Goal

Before designing, state the goal without naming a tool or a library. Label each constraint as a fact or an assumption. A fact counts only when a reliable source backs it, such as official docs, tests, or the code. Weigh how reliable the source is, and trust it in proportion to that weight.

## Smallest version

For a new dependency, new infrastructure, or a new document, work out the smallest version that does the job. Justify anything beyond that.

## Bugs and incidents

Keep asking why until you reach a cause you can change directly. Note the other contributing causes. One chain of whys misses causes that sit beside it.

## Legacy

Before deleting or refactoring legacy code, config, or a process, find out why it exists. Use git blame, the pull request history, or ask. When the reason is gone, it can go.

## Load-bearing assumption

For a high-stakes or hard-to-undo change, find the assumption the plan depends on most. Test that assumption cheaply before committing to the change.

## Plain words

Explain the design in plain words. Jargon marks where understanding stops. Finding the cheaper design is the easy part. Building it is most of the work.
