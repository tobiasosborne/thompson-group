# 006 - 2026-05-17 - Julia Scaffold

## Context

Claimed `thompson-group-pnk.3`, the Julia package and test scaffold bead.

## What Changed

- Added `Project.toml`.
- Added `src/ThompsonGroup.jl`.
- Added `test/runtests.jl`.
- Added report shard `report/04-julia-scaffold.tex`.

## Scope

The scaffold exports only stage and vocabulary metadata. It does not implement
projective points, matrices, partitions, or piecewise maps.

## Validation

Run:

```bash
julia --project=. -e 'using Pkg; Pkg.test()'
scripts/check_report.sh
```
