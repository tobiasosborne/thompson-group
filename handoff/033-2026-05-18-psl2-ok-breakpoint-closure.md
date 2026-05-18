# 2026-05-18 PSL2 OK Breakpoint Closure Handoff

Bead: `thompson-group-6gp.5`.

## Completed

Added a conservative source-backed analysis of breakpoint closure candidates
for piecewise `PSL_2(O_K)` maps in
`notes/005-psl2-ok-breakpoint-closure.md`.

Main conclusions:

- Finite explicit whitelists are computational policies, not generally
  closed breakpoint sets unless required image points are included.
- All homogeneous `P^1(K)` is algebraically closed under the determinant-one
  action contract, but does not provide finite Thompson-like combinatorics or
  topology by itself.
- Blunck-Havlicek `P(O_K)` is source-backed as the algebraic projective line
  over the ring, with admissible/unimodular pairs for commutative rings, but
  is not automatically an ordered circle under one real embedding.
- Orbit policies are invariant by construction but need topology proof for
  discreteness, density, or local finiteness.
- Arithmetic-boundary or cusp policies remain source-needed.

## Tests

Added focused tests to:

- `test/q_sqrt2_breakpoints_test.jl`
- `test/q_sqrt5_breakpoints_test.jl`

Each test applies `[1 1; 0 1]` to the admitted point `1`, checks that the
image is `2`, verifies that the smaller whitelist rejects `2`, and verifies
that an enlarged whitelist accepts it.

## Validation Gates

- `S`: local Milne and Blunck-Havlicek sources are registered and cited.
- `D`: no new default convention was introduced; existing `BreakpointPolicy`,
  `EmbeddingOrderPolicy`, `O_K`, `P(R)`, and exact-action conventions were
  reused.
- `M`: closure claims are limited to the existing local determinant-one
  action proof and the sourced `GL_2(R)` orbit definition of `P(R)`.
- `C`: finite-whitelist non-closure is checked by focused executable tests.
- `B`: `scripts/check_all.sh` passed.
- `R`: no independent review; source-backed analysis is conservative, but
  any future `PPSL(2,O_K)` theorem still needs review.

## Residual Assumptions

The exact action layer is settled only at the project contract level.  A
general theorem about `PPSL(2,O_K)` remains blocked until breakpoint policy,
topology/circle model, embedding policy, and finite-combinatorial model are
fixed and sourced or proved.
