# 2026-05-17 Projective Points

Bead: `thompson-group-pnk.6`

## Work Done

- Added `src/projective_point.jl`.
- Exported `ProjectivePoint` and point helper functions.
- Added exact point tests for the `ZZDomain` base case.
- Added design and report shards for the point layer.

## Design Decisions

- Store domain-normalized homogeneous coordinates.
- Keep equality projective by cross multiplication.
- Delegate finite/infinity normalization and point order to the domain.
- Do not choose any number-field embedding or breakpoint policy here.

## Validation

- Julia package tests passed: 14 scaffold, 16 domain interface, 22 `ZZDomain`,
  and 18 `ProjectivePoint` tests.
- Report CI passed via `scripts/check_report.sh`.
- Line-count and ASCII checks passed.
