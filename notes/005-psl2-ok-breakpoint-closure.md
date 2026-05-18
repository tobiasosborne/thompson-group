# 005 - PSL_2(O_K) Breakpoint Closure

Bead: `thompson-group-6gp.5`

## Purpose

This note classifies candidate breakpoint policies for piecewise
`PSL_2(O_K)` maps.  It records only what is source-backed or checked locally.
It does not define a Thompson-like `PPSL(2,O_K)` group.

## Ground Truth

The exact determinant-one action contract is settled at the homogeneous
projective-point layer: a backend satisfying the obligations in
`notes/004-generic-psl2-domain-contract-proof.md` admits exact
`PSL2Element` multiplication, inverse, and action on `ProjectivePoint`
classes over the fraction field `K`.

`O_K` means the ring of integers of a number field, sourced to Milne
Definition 2.5; real embedding data is sourced to Milne Theorem 4.3 and
Proposition 4.26.  See
`references/papers/Milne2020-algebraic-number-theory-v3-08.pdf` and
`report/26-algebraic-number-ground-truth-ok.tex`.

Blunck-Havlicek define the projective line over a unital ring `R` as
`P(R) = R(1,0)^{GL_2(R)}`.  Points are free cyclic submodules of `R^2` with
a free cyclic complement; admissible pairs give coordinates.  For
commutative rings, admissible and unimodular pairs coincide.  A unital ring
homomorphism induces a map on projective lines compatible with the
`GL_2(R)` action.  Source:
`references/source/BlunckHavlicek2000-projective-representations-I-arxiv-source.tex.gz`,
lines 188-226 and 379-404.

The base `PSL_2(Z)` model uses `PZ = Q union {infty}` as breakpoints in the
`RP^1` Thompson model.  Source:
`references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
Definition 4.2.

## Candidate Policies

1. Finite explicit whitelist.

   This is the implemented policy for `Qsqrt2` and `Qsqrt5`.  It is useful
   for exact computation because membership is decidable by exact normalized
   tuple equality; see `docs/design/015-q-sqrt2-breakpoints.md` and
   `docs/design/019-q-sqrt5-second-backend.md`.

   It is not generally closed under arbitrary determinant-one action unless
   all required images are inserted.  The tests
   `test/q_sqrt2_breakpoints_test.jl` and
   `test/q_sqrt5_breakpoints_test.jl` check the translation
   `[1 1; 0 1]`: a whitelist containing `1` but not `2` admits the seed and
   rejects its image; the enlarged whitelist containing `2` accepts it.

2. All homogeneous `P^1(K)` under a chosen real embedding.

   If the policy means all nonzero homogeneous projective classes over the
   fraction field `K`, then determinant-one matrices over `O_K` preserve the
   set by the exact-action proof in
   `notes/004-generic-psl2-domain-contract-proof.md`.  A chosen real
   embedding can supply an order-sensitive display or interval model when
   such an embedding exists, but Milne's embedding theorem supplies data, not
   a canonical order.

   This candidate is the safest algebraically closed option currently
   available.  It is not by itself a finite Thompson-like combinatorial
   skeleton, nor does it supply a sourced circle topology, subdivision
   calculus, or analogue of the Farey/Minkowski mechanism used for `Z`.

3. Blunck-Havlicek `P(O_K)`.

   This is source-backed as a projective line over the ring: for the
   commutative ring `O_K`, points can be represented by unimodular/admissible
   pairs over `O_K`, and the `GL_2(O_K)` action preserves `P(O_K)` by the
   source definition.  Since `SL_2(O_K) <= GL_2(O_K)`, the determinant-one
   matrix layer preserves this algebraic set.

   What is not sourced is an ordered circle structure on `P(O_K)` from one
   real embedding.  Blunck-Havlicek's `P(R)` is an algebraic projective line
   over a ring, with distant relation and functoriality; it is not
   automatically the same object as the ordered `RP^1` used in the
   `PPSL_2(Z) ~= T` model.

4. Orbit of a finite seed under `PSL_2(O_K)`.

   The orbit of a chosen finite seed is invariant by construction under the
   same group action: applying another determinant-one matrix only gives
   another point in the orbit.  This is a valid algebraic closure operation
   once the acting group, seed set, and quotient convention are fixed.

   It may be infinite, and claims that it is discrete, dense, locally finite,
   or suitable for finite subdivisions need separate topology and arithmetic
   proof.  No such proof is local yet.

5. Arithmetic boundary or cusps.

   This remains source-needed for this project.  Morris locally grounds
   arithmetic-group notation and Archimedean product embeddings, but no local
   source has been registered that identifies an arithmetic boundary or cusp
   set as the correct breakpoint policy for piecewise `PSL_2(O_K)` maps.

## Current Conclusion

The exact `PSL_2(O_K)` action layer is ready for theorem prose only at the
contract level of `notes/004-generic-psl2-domain-contract-proof.md`.
Breakpoint closure is still the blocker for a `PPSL(2,O_K)` theorem.  For
now, theorem prose may safely use either an explicit finite whitelist with
stated image-closure requirements, or the algebraically closed all-`P^1(K)`
policy with an explicit embedding/topology policy and a warning that finite
Thompson-like combinatorics remain open.
