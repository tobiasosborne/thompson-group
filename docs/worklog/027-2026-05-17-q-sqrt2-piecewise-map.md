# 2026-05-17 - Qsqrt2 Piecewise Projective Map

Bead: `thompson-group-87x.6`

## Work

- Added a focused test shard for a nontrivial `Qsqrt2` piecewise projective
  fixture.
- The fixture uses the source partition `0, 1, sqrt2, infty` and the global
  translation by `1 + sqrt2` on each interval.
- The explicit breakpoint policy includes source breakpoints, image
  breakpoints, and the preimage needed by the refinement check.
- Added tests for constructor validation, exact point action, discontinuity
  rejection, refinement, coalescing, and non-whitelisted refinement rejection.
- Added matching design, report, and handoff shards.
- Excluded identity-composition assertions from CI after they spent too long
  in Julia specialization for the Qsqrt2 partition type.
- Registered follow-up bead `thompson-group-87x.7` for the generic compose
  specialization issue.
- Follow-up `thompson-group-87x.7` later re-enabled identity-composition
  assertions; see `docs/worklog/028-2026-05-17-q-sqrt2-compose-specialization.md`.

## Validation

- `scripts/check_all.sh` passed after excluding the slow identity-composition
  assertions from the executable test shard.
- The gate covered line counts, ASCII scan, Julia tests, and report build.
