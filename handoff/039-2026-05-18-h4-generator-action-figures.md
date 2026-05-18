# 2026-05-18 H4 Generator Action Figures Handoff

Bead: `thompson-group-yx3.5`.

## Completed

Implemented checked before/after figure generation for the sourced H4
generators:

- `scripts/generate_h4_generator_actions.jl`
- `report/figures/h4-generator-actions.tikz`
- `test/h4_generator_actions_tikz_test.jl`
- `report/36-h4-generator-action-figures.tex`

The script imports the tessellation display machinery from yx3.4, computes
the `S` and `T` image tiles exactly over `Q(sqrt2)`, then samples disk
geodesics numerically for TikZ output.

## Checked Claims

- `S` sends the ordered base vertices to
  `0, infty, -sqrt2, -sqrt2/2`.
- `T` sends the ordered base vertices to
  `infty, sqrt2, 3sqrt2/2, 2sqrt2`.
- The figure is only an H4 generator-action example on the sourced
  tessellation display. It is not a `PPH4` theorem and not a claim about all
  ambient `PSL_2(Zsqrt2)` elements.

## Validation Gates

- `S`: local report/source trail is cited in script and report shard.
- `D`: existing H4 conventions from `CONVENTIONS.md` were reused.
- `M`: exact image vertices are derived by the checked `PSL2Element` action.
- `C`: smoke test checks exact images and TikZ panel structure.
- `R`: parent agent review still needed for this bead.
- `B`: `scripts/check_all.sh` passed, including generated-TikZ diffs and
  report build.

## Blockers

No blocker for this bead. The next work should synthesize the PPH4 conjecture
status without upgrading these examples into a theorem.
