# 2026-05-17 Piecewise Map Validation

Bead: `thompson-group-pnk.9`

## Work Done

- Added `src/piecewise_projective_map.jl`.
- Added `test/piecewise_projective_map_test.jl`.
- Added design, report, and handoff shards.
- Updated the report input list.

## Design Decisions

- Validate piece count and piece domains in the constructor.
- Check exact continuity at every breakpoint.
- Reject duplicate or cyclically misordered image breakpoints.
- Add point application, but not group composition or inverse.

## Validation

- Julia package tests passed: 14 scaffold, 17 domain interface, 22 `ZZDomain`,
  18 `ProjectivePoint`, 18 `PSL2Element`, 20 `CyclicPartition`, and 12
  `PiecewiseProjectiveMap` tests.
- Report CI passed via `scripts/check_report.sh`.
- Line-count and ASCII checks passed.
