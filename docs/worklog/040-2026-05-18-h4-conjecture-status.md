# 2026-05-18 H4 Conjecture Status

Bead: `thompson-group-yx3.6`.

## Scope

Synthesized the q=4 H4/PPH4 state after source, convention, exact fixture,
tessellation, and generator-action beads. No implementation code or theorem
claim was added.

## Changes

- Added `report/37-h4-conjecture-status.tex` and included it from
  `report.tex`.
- Updated `RESEARCH_NOTES.md` to point at the new status shard and to replace
  the stale note that H4 disk conventions were unset.
- Added this worklog shard and the matching handoff shard.

## Status

- Source-backed: Short-Walker H4 conventions, `lambda_4 = sqrt2`, the
  `Gamma_4` ideal-square/Farey tessellation, cusp/parabolic vertices, and
  the `psi_4` disk display map.
- Computed exactly: H4 `S`/`T` matrices over `Z[sqrt2]`, projective relations,
  base tile vertices, side involutions, and exact generator image tiles.
- Numerical only: checked-in TikZ disk figures and sampled disk coordinates.
- Conjectural: `PPH4` as piecewise-H4 boundary maps preserving/refining the
  Short-Walker `F_4` tessellation.

## Validation

`scripts/check_all.sh` passed after the documentation updates.
