# Handoff: Generic PSL2 Domain Contract Proof

Bead: `thompson-group-6gp.3`

## Completed

- Added `notes/004-generic-psl2-domain-contract-proof.md`.
- Added and included
  `report/28-generic-psl2-domain-contract-proof.tex`.
- Added `Qsqrt2 exact PSL2 domain contract checks` to
  `test/q_sqrt2_psl2_fixtures_test.jl`.
- Updated `RESEARCH_NOTES.md`, `notes/README.md`, and shard indexes.

## Main Result

The project now has a conditional proof contract: any `NumberFieldDomain`
backend satisfying the stated exact coefficient/fraction/domain obligations
gives exact action on homogeneous projective points for determinant-one
matrices with backend-supplied center normalization/equivalence. The proof
covers inverse, nonzero preservation, projective well-definedness,
product/action compatibility, inverse-action compatibility, and scalar-center
compatibility.

## Boundary

No breakpoint set, topology, cyclic order, finite combinatorics, or
Thompson-like `PPSL(2,O_K)` theorem is claimed. Equality modulo center is
implemented through backend normalization/equivalence, not by an automatic
generic quotient relation. Backend correctness is an obligation, not
something the generic layer proves for arbitrary future backends.

## Gates

- S: used local design/code/proof notes and existing archived mathematical
  sources through the prior exact-action note.
- D: existing glossary/convention terms covered the proof; no new term was
  introduced.
- M: added the local algebraic proof note and report shard.
- C: added exact `Qsqrt2` tests for the theorem obligations.
- R: no independent review was available; this remains a local proof contract.
- B: `scripts/check_all.sh` passed; report rebuilt at
  `build/report/report.pdf`.
