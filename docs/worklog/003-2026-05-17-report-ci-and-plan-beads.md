# 003 - 2026-05-17 - Report CI And Plan Beads

## Context

The user set a new policy: all findings must be recorded in a sharded
`report.tex` using `\input` or an equivalent mechanism. The report is part of
local CI.

## What Changed

- Added `report.tex` as the root LaTeX report.
- Added initial shards under `report/`.
- Added `scripts/check_report.sh` to check report shard line counts and compile
  the report with `latexmk`.
- Updated `AGENTS.md` to make report maintenance mandatory.
- Registered all computational representation plan steps as child beads of
  `thompson-group-pnk`.

## Beads

- Parent: `thompson-group-pnk`.
- Children: `thompson-group-pnk.1` through `thompson-group-pnk.15`.

## Validation

Run `scripts/check_report.sh` after report or LaTeX source changes.
