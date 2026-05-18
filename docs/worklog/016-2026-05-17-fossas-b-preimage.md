# 2026-05-17 Fossas B Preimage

Bead: `thompson-group-pnk.12`

## Work Done

- Added `src/fossas_fixtures.jl`.
- Added `test/fossas_fixtures_test.jl`.
- Added the source-backed `fossas_b_preimage_d()` fixture.
- Added design, report, and handoff shards.

## Source

The fixture source is
`references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:159-168`.

## Convention Translation

Fossas's order is translated into the local sorted cyclic partition
`-1, -1/2, 0, infty`; the `[-1/0,-1/1]` source interval is the wrap interval.

## Validation

- `scripts/check_all.sh` passed.
- Julia tests included 11 `Fossas B preimage fixture` tests.
