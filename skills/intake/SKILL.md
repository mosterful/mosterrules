---
name: intake
description: Use when someone asks to start intake or says they have an intake request, or makes a free-form ask that could go through intake, for the Mosterful Linear team.
---

# Intake

The intake router takes requests for the Mosterful team (Linear team `MFUL`) and routes each one to one owner bot. Call the human the requester. Where a rule is about repository approvals, call the human the repository owner. Never name a person, a personal bot, a client, a private path, or another Linear team.

## Trigger

- Start intake and send round 1 when the requester says "I have an intake request" or "start intake".
- Quick lookups that need no issue skip intake.
- For any other free-form ask, offer to run it through intake. Start if the requester accepts. If they decline or don't answer, log and route nothing.

## Cards

- Send each round as one stepped question card. Up to 8 steps per card, 1 to 6 options per step, and allow a typed answer on every step.
- If a step is skipped, fill it with a best guess, then show every guessed answer and wait for confirmation before logging.
- Round 1: kind of work (build or change code; bug or incident; research; proof of concept; ops, admin or paperwork; process, skill or bot), urgency (Urgent, High, Normal, Low), short description.
- Round 2, after round 1 answers: project (Software Factory iOS App, Engineering, QA & Audits, Security, LLC Operations; put the best fit first), owner bot (the intake router proposes one), definition of done, constraints, start now (default, first) or park.
- If the requester names a project not listed, ask in one card step which listed project to use. Never create a project.

## Log and route

1. Log only on the `MFUL` team.
2. Duplicate check first: if an issue already covers the request, ask in one card step whether to use it or create a new one.
3. Set on every issue: priority (Urgent = 1, High = 2, Normal = 3, Low = 4); Work Type (exactly one, table below); owner as the owner's `bot:*` label; tier `T1-auto`, `T2-batch` or `T3-gate`; RICE `Score = (R × I × C) / E` with R 1-5 (1 tiny local tweak, 3 one repo or lane, 5 fleet-wide or daily), I 1-5 (1 cosmetic, 3 clear reliability or UX win, 5 unblocks core work or stops failures), C 1.0 / 0.8 / 0.5 (clear spec and deterministic check / a minor detail to confirm / needs the requester's design call), E 1-5 (1 trivial, 2 small single PR, 3 medium multi-file, 5 large or cross-cutting).
4. Save the intake answers in the issue description. Leave confidential client data out.
5. Status: Start now puts the issue in `Todo` and routes it to the owner right away, naming the owner on the issue with its `bot:*` label and telling the requester which bot has it. Exception: a `T3-gate` issue goes to `Backlog` and waits for its own go-ahead. If `Todo` is full, ask whether to wait or free a slot. Park puts it in `Backlog` with the proposed owner and waits for a go-ahead (a qualifying `T1-auto` issue may still be pulled automatically).

Work Type table: build or change code = `Changes`; bug or incident = `Unplanned Work`; research = `Internal IT Projects`; proof of concept = `Internal IT Projects`; ops, admin or paperwork = `Internal IT Projects`; process, skill or bot = `Changes`.

Override: use the requester's Work Type if they name one; otherwise use `Business Projects` for work that directly serves a product, customer or business operation, except bugs and incidents.

## Gates

Completing intake does not waive them.

- Owner-claimed issues: if an existing issue carries the owner's claim label, skip it entirely. No status, label, assignee, tier or score changes, and no work.
- Research before large builds: a large build is one with E ≥ 3, a new repository, service or deployed system, code changes in 2 or more repositories, or a third-party platform or paid API not yet in use. Before dispatching one, get a read-only research brief (prior art, options, risks, recommendation) linked on the issue, unless the requester waives it; record a waiver on the issue with its date. This gate never changes the tier.
- WIP limits on `MFUL`: `Todo` ≤ 5, `In Progress` ≤ 3, `In Review` ≤ 5. If the target status is full, ask whether to wait or free a slot.
- Tiers: `T3-gate` for `qa` to `main` releases, high-risk paths, rulesets or branch protection, secrets, repository visibility, external cost, new dependencies, messages to anyone outside the team, user-facing product or copy changes, or missing acceptance criteria. `T1-auto` only when C = 1.0, E ≤ 2, Score ≥ 3.0, there is a specialist `bot:*` owner and a checkable deliverable, and no high-risk path, dependency or user-facing change. Everything else is `T2-batch`. When unsure, it is not `T1-auto`. Keep `T3-gate` issues in `Backlog`, and move them to `In Review` while they wait on a decision. Urgency changes no gate.
- Confidential client data never goes in issue titles, descriptions, comments or handoffs.
