# 2026-05-17 Piecewise Group Operations

Bead: `thompson-group-pnk.10`

## Work Done

- Added `src/piecewise_group_operations.jl`.
- Added `test/piecewise_group_operations_test.jl`.
- Added common refinement, map refinement, composition, inverse, equality,
  and adjacent-piece coalescing.
- Added design, report, and handoff shards.

## Design Decisions

- `left * right` composes as `left` after `right`.
- Composition refines by exact pullback of left-map breakpoints.
- Equality compares pieces on a common source refinement.
- Coalescing reduces global maps to one cyclic breakpoint.

## Validation

- Julia package tests passed: 14 scaffold, 17 domain interface, 22 `ZZDomain`,
  18 `ProjectivePoint`, 18 `PSL2Element`, 20 `CyclicPartition`, 12
  `PiecewiseProjectiveMap`, and 15 group-operation tests.
- Report CI passed via `scripts/check_report.sh`.
- Line-count and ASCII checks passed.
