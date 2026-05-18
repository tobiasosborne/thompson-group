# 2026-05-17 - Qsqrt2 Piecewise Projective Map Handoff

Bead: `thompson-group-87x.6`

## Completed

- Added `test/q_sqrt2_piecewise_map_test.jl`.
- Included the new test shard from `test/runtests.jl`.
- Added `docs/design/017-q-sqrt2-piecewise-map.md`.
- Added `report/24-q-sqrt2-piecewise-map.tex` and included it from
  `report.tex`.
- Added this handoff and the matching worklog shard.

## Fixture

The checked map is the translation by `1 + sqrt2` over the partition
`0, 1, sqrt2, infty`, represented as a multi-interval
`PiecewiseProjectiveMap` over `Qsqrt2`.

## Residual Risk

The breakpoint policy is still an explicit finite whitelist. This validates
the current machinery on a selected algebraic example but does not prove a
closed or canonical `PPSL(2,O_K)` breakpoint theory.

Identity-composition assertions should be revisited as a performance
follow-up bead: `thompson-group-87x.7`. The generic `compose` path reaches
the Qsqrt2 case, but Julia specialization was too slow for CI in this fixture.

Update: bead `thompson-group-87x.7` re-enabled identity-composition assertions;
see `handoff/028-2026-05-17-q-sqrt2-compose-specialization.md`.

## Validation

- `scripts/check_all.sh` passed after excluding the slow identity-composition
  assertions from the executable test shard.
