# 006 - PSL_2(O_K) Theorem Status

Bead: `thompson-group-2ho`

## Purpose

This endpoint note summarizes the completed `PSL_2(O_K)` exact-action track.
It introduces no new mathematics beyond the cited notes, report shards, and
checked local tests.

The status is positive for the conditional exact homogeneous projective
action contract, and negative for any current Thompson-like
`PPSL(2,O_K)` theorem.

## What Is Proved

The project now has a local proof contract for determinant-one matrices over
algebraic-integer backends acting on homogeneous projective points over the
fraction field.  The precise theorem statement is
`notes/004-generic-psl2-domain-contract-proof.md`: if a
`NumberFieldDomain` backend supplies the stated exact coefficient domain,
fraction field, determinant, inverse, projective normalization,
determinant-one rejection, and scalar-center normalization/equivalence
obligations, then the generic `PSL2Element` layer acts exactly on
`ProjectivePoint` homogeneous classes over the fraction field `K`.

The proof is the local commutative-ring computation recorded in
`notes/004-generic-psl2-domain-contract-proof.md` and summarized in
`report/28-generic-psl2-domain-contract-proof.tex`: a determinant-one matrix
has inverse `[d -b; -c a]`, preserves nonzero homogeneous pairs, respects
scalar-equivalent representatives, composes according to matrix
multiplication, and has inverse action as expected.  Scalar matrices in the
identified determinant-one center act trivially on homogeneous projective
classes, so a compliant backend normalization/equivalence makes the quotient
action well-defined.

This is a conditional implementation/proof contract, not a source-backed
literature theorem about every possible notation for `PSL_2(O_K)`.  The
working project convention for this exact-action layer remains
`SL_2(O_K)` modulo scalar matrices in `SL_2(O_K)`, as recorded in
`CONVENTIONS.md` and `notes/003-psl2-ok-exact-action-conjectures.md`.

## What Is Computationally Checked

The contract has two exact quadratic-field backend checks.

- `Qsqrt2`: `report/28-generic-psl2-domain-contract-proof.tex` records the
  executable contract checks in `test/q_sqrt2_psl2_fixtures_test.jl`.
  These check product/action compatibility, inverse action, scalar-center
  action, center-normalized equality, determinant-one rejection, and points
  including `infty`.
- `Qsqrt5`: `report/29-q-sqrt5-second-backend.tex` records the second backend
  in the `Z[phi]` integral basis and its fixtures in
  `test/q_sqrt5_domain_test.jl`, `test/q_sqrt5_order_test.jl`,
  `test/q_sqrt5_breakpoints_test.jl`, and
  `test/q_sqrt5_psl2_fixtures_test.jl`.  These exercise exact arithmetic,
  determinant-one rejection, center normalization, product/action
  compatibility, inverse action, exact positive-embedding order, and explicit
  finite breakpoint membership.

Breakpoint-policy tests for both backends are intentionally negative about
finite whitelists.  As recorded in
`notes/005-psl2-ok-breakpoint-closure.md` and
`report/30-psl2-ok-breakpoint-closure.tex`, the translation `[1 1; 0 1]`
sends the admitted point `1` to `2`; a whitelist containing `1` but not `2`
rejects the image, while an enlarged whitelist accepts it.  This validates
the warning that finite explicit breakpoint policies are useful test
fixtures, not canonical closed breakpoint sets unless image closure is
supplied by construction.

## What Remains Blocked

No general `PPSL(2,O_K)` or Thompson-like theorem is proved.

The blockers are exactly the ones isolated in
`notes/003-psl2-ok-exact-action-conjectures.md` and
`notes/005-psl2-ok-breakpoint-closure.md`:

- breakpoint policy: no canonical `O_K` replacement for `PZ = Q union
  {infty}` has been fixed;
- topology/circle model: Blunck-Havlicek `P(O_K)` is source-backed as an
  algebraic projective line over a ring, but not as an ordered circle under
  one real embedding by itself;
- embedding policy: a chosen real embedding, multiple real embeddings, and an
  Archimedean product model are different choices;
- finite combinatorics: no local analogue of the Farey intervals,
  Minkowski-question-mark conjugacy, tree-pair calculus, or subdivision
  machinery has been proved for general `O_K`.

The safe endpoint headline is therefore:

> Conditional exact `PSL_2(O_K)` homogeneous projective action is proved for
> compliant backends and checked for `Qsqrt2` and `Qsqrt5`; a Thompson-like
> `PPSL(2,O_K)` theorem remains blocked by breakpoint, topology, embedding,
> and finite-combinatorics choices.
