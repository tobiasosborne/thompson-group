# Handoff: PSL2 O_K Exact-Action Conjectures

Bead: `thompson-group-6gp.2`

## Completed

- Added `notes/003-psl2-ok-exact-action-conjectures.md`.
- Added and included
  `report/27-psl2-ok-exact-action-conjectures.tex`.
- Updated `CONVENTIONS.md` with a narrow working quotient convention for
  `PSL_2(O_K)` exact-action contracts.
- Updated the algebraic-number glossary shard and `RESEARCH_NOTES.md`.
- Updated note, worklog, and handoff indexes.

## Main Boundary

The note treats exact determinant-one homogeneous action over the fraction
field as the algebraic layer. It does not define or prove any Thompson-like
`PPSL(2,O_K)` group. Breakpoint set, topology/circle model, embedding model,
and finite combinatorial model remain open choices.

## Gates

- S: used archived local Milne, Blunck-Havlicek, Fossas, and design shards.
- D: updated conventions and glossary shard for introduced terms.
- M: added local algebraic lemmas and marked the quotient as a convention
  needing later source/proof review.
- C: no new computation was introduced.
- R: no independent review; quotient convention remains review-needed before
  theorem prose.
- B: `scripts/check_all.sh` passed; report rebuilt at
  `build/report/report.pdf`.

## Next Work

For the next proof bead, either source a general `PSL_2(O_K)` quotient
reference or promote the local scalar-quotient convention through explicit
review. Do not start a `PPSL(2,O_K)` theorem until breakpoint and topology
choices are fixed.
