# Generic PSL2 Domain Contract Proof

Bead: `thompson-group-6gp.3`

## Scope

Promoted the exact-action conjecture note to a conditional project proof
contract for the generic `PSL2Element` and `ProjectivePoint` layers. The work
stays at the exact matrix/projective-action layer and does not define a
Thompson-like `PPSL(2,O_K)` group.

## Edits

- Added `notes/004-generic-psl2-domain-contract-proof.md`.
- Added report shard `report/28-generic-psl2-domain-contract-proof.tex` and
  included it from `report.tex`.
- Extended `test/q_sqrt2_psl2_fixtures_test.jl` with executable contract
  checks for nontrivial `Qsqrt2` matrices and points.
- Updated `RESEARCH_NOTES.md` to mark the exact-action proof contract as
  resolved while leaving breakpoint/topology/open convention questions.
- Updated note, worklog, and handoff indexes.

## Proof Boundary

The theorem is conditional on a backend satisfying exact coefficient-domain,
fraction-field, determinant, inverse, normalization, and scalar-center
normalization/equivalence obligations. The proof covers inverse, nonzero
preservation, projective well-definedness, product/action compatibility,
inverse-action compatibility, and scalar-center compatibility.

The generic code enforces constructor calls and rejection paths. Equality
modulo center is supplied through backend normalization/equivalence, not by an
automatic generic quotient relation. Backend arithmetic correctness and
center-equivalence completeness remain obligations of each concrete backend.

## Validation

Focused `Qsqrt2` fixture tests passed before the report/handoff edits. Final
all-up validation is recorded in handoff shard 031.
