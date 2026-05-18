# 2026-05-17 - Qsqrt2 Compose Specialization Handoff

Bead: `thompson-group-87x.7`

## Completed

- Diagnosed the Qsqrt2 identity-composition slowdown as Julia specialization
  through tuple-heavy generic group-operation helpers.
- Updated `src/piecewise_group_operations.jl` to compute with runtime vectors
  in refinement, coalescing, inverse, equality, and composition paths.
- Added `Base.@nospecialize` barriers to the same generic helpers.
- Re-enabled executable identity-composition assertions in
  `test/q_sqrt2_piecewise_map_test.jl`.
- Added `docs/design/018-q-sqrt2-compose-specialization.md`.
- Added `report/25-q-sqrt2-compose-specialization.tex` and included it from
  `report.tex`.
- Added this handoff and the matching worklog shard.

## Validation

- `timeout 120s julia --project=. -e 'using Test; include("test/q_sqrt2_piecewise_map_test.jl")'`
  passed.
- `timeout 240s scripts/check_all.sh` passed.

## Residual Risk

First-call compilation is reduced enough for local CI but not eliminated.
Future closure or many-piece tests may still need deeper type erasure in
`CyclicPartition`, `PiecewiseProjectiveMap`, or `NumberFieldDomain`.

The checked identity laws are computational facts for the selected Qsqrt2
fixture and finite explicit whitelist only.
