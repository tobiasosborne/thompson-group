# 2026-05-18 H4 Tessellation TikZ

Bead: `thompson-group-yx3.4`.

## Scope

Added deterministic Julia numerics and a checked-in TikZ asset for the q=4
Hecke/Farey tessellation in the Poincare disk. No before/after generator
figures and no `PPH4` theorem were added.

## Source Decisions

- Used Short-Walker's disk map `psi_q`, specialized to `psi_4`.
- Used their explicit face-vertex formula with `q=4`, `b=0`, giving base
  ideal vertices `infty`, `0`, `sqrt2/2`, and `sqrt2`.
- Used the four source side involutions `rho^i sigma rho^(-i)`, translated to
  `(T*S)^i*S*(T*S)^(-i)` under local H4 conventions.

## Changes

- Added `scripts/generate_h4_tessellation.jl`.
- Added `report/figures/h4-tessellation-neighborhood.tikz`.
- Added `test/h4_tessellation_tikz_test.jl`.
- Added `report/35-h4-tessellation-tikz.tex` and included it from
  `report.tex`.
- Updated `CONVENTIONS.md`, `GLOSSARY.md`, and the H4 glossary shard.
- Updated `scripts/check_all.sh` to diff the generated TikZ against the
  checked-in asset.

## Validation

- Red check before implementation failed on the missing generator script.
- Targeted smoke test passed after implementation:
  `julia --project=. -e 'include("test/h4_tessellation_tikz_test.jl")'`.
- First full gate found an undeclared `Printf` stdlib dependency in the script;
  the generator was revised to use only Base formatting.
- `scripts/check_all.sh` passed after that fix, including the generated-TikZ
  diff and report build.
