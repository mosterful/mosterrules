---
name: Date version
description: A version is v, the ISO week-numbering year, that week's Thursday month, the ISO week, and an iteration, written vYYYYMM.WW.N.
version: v202612.52.2
source: rules/versioning/date.md
source_version: v202612.52.1
---

# Date version

Any version, in any repository and for any agent, is `vYYYYMM.WW.N`. The `v` is a prepend. `YYYY`, `MM`, and `WW` all come from the ISO week, so versions sort across New Year.

- `YYYY` is the ISO week-numbering year, four digits. It is the year of the Thursday of that ISO week. Use it together with `WW`. A date such as December 29 can fall in week 1 of the next ISO year. The calendar year would sort that week first (`v202512.01` before `v202512.52`).
- `MM` is the two-digit month of that same Thursday, from `01` to `12`. The Thursday's month keeps `YYYYMM` in order with `WW`.
- `WW` is the ISO week, two digits, from `01` to `53`. The ISO week starts on Monday. Week 1 is the week that contains the year's first Thursday. `WW` changes only when the ISO week changes.
- `N` counts per rule. It starts at `1` for that rule's first change in an ISO week. It goes up by 1 for each further change to that same rule in the same week, and `YYYYMM.WW` stays as it is. A new ISO week resets that rule's `N` to `1`. A change which only corrects a version number counts as a change to that rule.

Set the version from the date being versioned. 2026-11-14 is ISO week 46, so that rule's first change that week is `v202611.46.1` and the next change to that rule that week is `v202611.46.2`. 2026-11-16 is ISO week 47, so that rule's first change that week is `v202611.47.1`. 2025-12-29 is a Monday in ISO week 1 of 2026 (Thursday 2026-01-01), so a change to that rule that day is `v202601.01.1`.
