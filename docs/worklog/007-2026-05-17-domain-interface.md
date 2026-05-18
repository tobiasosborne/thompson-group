# 007 - 2026-05-17 - Domain Interface

## Context

Claimed `thompson-group-pnk.4`, the exact domain-interface bead.

## What Changed

- Added `src/domain.jl` and included it from `src/ThompsonGroup.jl`.
- Exported the domain-interface functions.
- Added a private `TestRationalDomain` in `test/runtests.jl`.
- Added `docs/design/002-domain-interface.md`.
- Added report shard `report/05-domain-interface.tex`.

## Scope

This defines the interface only. Production `ZZDomain` remains
`thompson-group-pnk.5`.

## Validation

Run:

```bash
julia --project=. -e 'using Pkg; Pkg.test()'
scripts/check_report.sh
```
