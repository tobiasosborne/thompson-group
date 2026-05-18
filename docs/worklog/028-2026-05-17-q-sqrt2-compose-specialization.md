# 2026-05-17 - Qsqrt2 Compose Specialization

Bead: `thompson-group-87x.7`

## Work

- Reproduced the omitted Qsqrt2 identity-composition call in a fresh Julia
  process.
- Confirmed that `compose(fixture.map, identity_map)` returned but spent about
  26 seconds almost entirely in compilation before the fix.
- Changed `src/piecewise_group_operations.jl` to use runtime vectors inside
  generic group-operation helpers and tuple conversion only at constructor
  boundaries.
- Added `Base.@nospecialize` barriers for generic map and partition arguments
  in the group-operation hot paths.
- Extended the Qsqrt2 piecewise fixture whitelist by `-sqrt2` and `-1`, the
  extra preimages needed for identity-after-translation composition.
- Added executable assertions for both left and right identity composition.
- Updated design and report shards.

## Validation

- Focused command passed:
  `timeout 120s julia --project=. -e 'using Test; include("test/q_sqrt2_piecewise_map_test.jl")'`.
- Full gate passed:
  `timeout 240s scripts/check_all.sh`.
- The full gate covered line counts, ASCII scan, Julia tests, and report
  build.

## Residual Risk

- The Qsqrt2 identity-composition test still has visible first-call
  compilation cost, roughly 16 seconds in the all-up test run.
- This bead checks identity composition for a selected explicit finite
  breakpoint policy. It does not prove a closed algebraic breakpoint policy.
