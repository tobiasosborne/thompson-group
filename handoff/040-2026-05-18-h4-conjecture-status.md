# 2026-05-18 H4 Conjecture Status Handoff

Bead: `thompson-group-yx3.6`.

## Completed

Added a status synthesis for the q=4 H4/PPH4 track:

- `report/37-h4-conjecture-status.tex`
- `RESEARCH_NOTES.md`
- `docs/worklog/040-2026-05-18-h4-conjecture-status.md`

The synthesis separates source-backed facts, exact checked computations,
numerical display artifacts, and conjectural PPH4 next steps.

## Main Conclusion

The current safe candidate is not ambient piecewise
`PSL_2(Zsqrt2)`. It is a conjectural piecewise-H4 boundary group whose pieces
preserve or finitely refine the Short-Walker `F_4` tessellation, with
breakpoints at sourced cusps/vertices. This still needs a finite
combinatorial model, breakpoint policy, replacement moves, closure proof,
normal form or cell-complex model, and sourced comparison to Ptolemy-like or
asymptotically rigid Thompson-type groups.

## Validation Gates

- `S`: reused local Short-Walker, Besbes-Hbaib-Jellali, Imbert, and registered
  Funar-Kapoudjian-Sergiescu source trails.
- `D`: no new definitions were introduced; existing H4 conventions were used.
- `M`: no theorem was claimed beyond sourced facts and checked computations.
- `C`: no new computation was added.
- `R`: this shard is ready for parent/user review.
- `B`: `scripts/check_all.sh` passed.

## Blockers

The next work must choose a finite tessellation-combinatorics model and prove
closure before any `PPH4` theorem can be stated.
