# PSL2 O_K Exact-Action Conjectures

Bead: `thompson-group-6gp.2`

## Scope

Wrote the conservative conjecture/contract note requested for the exact
`PSL_2(O_K)` action track. The work separates algebraic action facts and
project-local implementation contracts from the still-open definition of any
Thompson-like `PPSL(2,O_K)` group.

## Edits

- Added `notes/003-psl2-ok-exact-action-conjectures.md`.
- Added report shard `report/27-psl2-ok-exact-action-conjectures.tex` and
  included it from `report.tex`.
- Updated `CONVENTIONS.md` with a working quotient convention:
  `PSL_2(O_K) := SL_2(O_K) / { scalar matrices in SL_2(O_K) }`, for
  exact-action contracts only.
- Updated `docs/glossary/001-algebraic-number-ground-truth.md` for
  Archimedean embedding data and the working quotient term.
- Updated `RESEARCH_NOTES.md` with resolved status for this contract map and
  the remaining source/review gap before theorem statements.
- Updated `notes/README.md`, this worklog index, and the handoff index.

## Mathematical Boundary

The sourced layer is `O_K`, Blunck-Havlicek `P(R)`, admissible pairs,
functoriality of projective lines under ring homomorphisms, and Milne's
Archimedean embedding package. The local algebraic lemmas cover
determinant-one homogeneous action and scalar-kernel triviality.

The note explicitly leaves open the breakpoint set, topology/circle model,
single-vs-all embedding choice, and any finite combinatorial model.

## Validation

Validation was run after the edits. See handoff shard 030 for final gate
status and any blocker.
