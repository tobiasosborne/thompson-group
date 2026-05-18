# Qsqrt2 PSL2 Fixtures

Bead: `thompson-group-87x.5`

## Purpose

The first PSL2 fixtures over `Zsqrt2` should exercise the generic
`PSL2Element` and `ProjectivePoint` machinery without adding a new public API
or a piecewise-map layer. They are checked examples for the exact arithmetic
implemented in `src/q_sqrt2_domain.jl`.

## Fixture Choice

Use the integral coefficient

```text
alpha = 1 + sqrt2
```

and the determinant-one matrices

```text
T_alpha = [1 alpha; 0 1]
L_alpha = [1 0; alpha 1]
T_alpha L_alpha = [1 + alpha^2 alpha; alpha 1].
```

The product is read with the project convention from `CONVENTIONS.md`:
`left * right` means `left` after `right` as a projective action.

## Checks

The test shard `test/q_sqrt2_psl2_fixtures_test.jl` verifies:

- exact determinant one for all three matrices;
- exact inverse and product identities through `PSL2Element`;
- sign-normalization modulo the projective center;
- rejection of fraction-field matrix entries;
- projective action on selected affine points and infinity.

## Guardrail

These fixtures are not a group definition and do not introduce a breakpoint
set. The domain used by the tests carries an empty explicit breakpoint policy
only because `NumberFieldDomain` requires the policy to be visible.
