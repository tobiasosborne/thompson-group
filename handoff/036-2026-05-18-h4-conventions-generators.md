# 2026-05-18 H4 Conventions And Generators Handoff

Bead: `thompson-group-yx3.2`.

## Completed

Added a source-backed convention/design shard for the q=4 Hecke/PPH4 track:

- `report/33-h4-conventions-generators.tex`
- `CONVENTIONS.md`
- `docs/glossary/003-h4-hecke-ground-truth.md`
- `docs/worklog/036-2026-05-18-h4-conventions-generators.md`

No implementation code was changed.

## Main Conventions

- `H4` is the q=4 Short-Walker Hecke group.
- `S = sigma` has matrix `[0 -1; 1 0]`.
- `T = tau_4` has matrix `[1 sqrt2; 0 1]`.
- With the project product convention, `T*S` is Short-Walker's
  `rho = tau sigma`.
- Poincare disk figures should use Short-Walker's disk map
  `psi_q(z) = (z - exp(pi*i/q))/(z - exp(-pi*i/q))`, with q=4.
- `PPH4` is conjectural project notation only.
- `H4 = <S,T>` must stay distinct from the ambient exact
  `PSL_2(Zsqrt2)` matrix layer.

## Validation Gates

- `S`: used local Short-Walker, Besbes-Hbaib-Jellali, and Milne PDFs.
- `D`: conventions updated in `CONVENTIONS.md`; glossary shard 003 updated.
- `M`: generator matrices are the local matrix representatives of the sourced
  transformations under the existing project action convention.
- `C`: no code added.
- `R`: no independent review in this bead.
- `B`: `scripts/check_all.sh` passed.

## Blockers

No implementation blocker in this bead. The next bead still needs executable
fixtures checking the q=4 relation and product convention before generating
figures or path algorithms.
