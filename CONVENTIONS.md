# CONVENTIONS

These conventions are provisional for the bootstrap stage. Change them only
with a source-backed note.

## Projective Action

Represent an element of `PSL_2(R)` by a matrix

```text
[ a  b ]
[ c  d ]
```

acting on `t in RP^1` by `(a t + b) / (c t + d)`, with the usual projective
rules at poles and `infty`. Matrices differing by sign represent the same
projective element.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:55`.

## Composition Order

Use standard function composition: `(f o g)(x) = f(g(x))`. When translating
from a paper or software package, record whether its word convention composes
left-to-right or right-to-left.

In code, `left * right` for `PSL2Element` means matrix multiplication and
therefore `left` after `right` as a projective function.

The same convention holds for `PiecewiseProjectiveMap`: `left * right`
means `left` after `right`.

Source for current base proof notation:
`references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:85`.

## Base Model For T

The current base model is `T ~= PPSL_2(Z)` on `RP^1`, conjugated to the
dyadic PL circle by Minkowski's question-mark function.

Sources: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:79`;
`references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
Definition 4.2.

## Base Model For F

In the `RP^1` model, treat `F` as the stabilizer of `infty` inside `T` unless
a note explicitly says otherwise.

Source: `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
Definition 4.2.

## PSL2Z Generators

When using Fossas's `PSL_2(Z)` generators, use `a = [0 -1; 1 0]` and
`b = [0 -1; 1 1]`. In code, use `psl2z_a()` and `psl2z_b()`.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1-19`.

## Fossas B Preimage Fixture

Fossas's `d` fixture is stored in local cyclic order
`-1, -1/2, 0, infty`; the source interval `[-1/0,-1/1]` is the wrap interval.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:159-168`.

## Breakpoints

For the base `PSL_2(Z)` model, breakpoints lie in `PZ = Q union {infty}`.
For future rings, do not guess the breakpoint set: define and source it before
using it.

## Computational Representation

Use the layered representation in
`docs/design/001-computational-ppsl2-representation.md`:

```text
DomainPolicy -> ProjectivePoint -> PSL2Element
             -> CyclicPartition -> PiecewiseProjectiveMap
```

All equality, determinant, continuity, and group-law checks are exact. Numeric
evaluation is only for display, debugging, or an explicitly chosen embedding
policy. The `Z` base case is implemented as a domain instance, not as a
special-case architecture.

## Computational Names

Use these names consistently in code and docs:

- `DomainPolicy` for arithmetic, normalization, order, and breakpoint rules.
- `ProjectivePoint` for homogeneous projective-point records.
- `PSL2Element` for determinant-one projective matrix classes.
- `CyclicPartition` for finite cyclic breakpoint partitions.
- `PiecewiseProjectiveMap` for one projective matrix per interval.
- `BreakpointPolicy` and `EmbeddingOrderPolicy` for future domain choices.

Do not introduce alternate names in code without updating `GLOSSARY.md`,
`CONVENTIONS.md`, and the report.

## Number-Field Guardrail

For algebraic number fields, the code may expose extension hooks before the
mathematics is settled, but it must not choose a breakpoint set, real
embedding, cyclic order, or Thompson-like group definition by default.

## Qsqrt2 Guiding Example

Use `Qsqrt2` for the field `Q(sqrt(2))` and `Zsqrt2` for the explicit order
with basis `(1, sqrt2)`. The archived Milne source grounds `Zsqrt2` as the
full ring of integers of `Q(sqrt(2))`.

When ordering `Qsqrt2` projective points, use `PositiveSqrt2Order` for the
embedding that sends `sqrt2` to the positive real square root. Exact order
decisions compare signs in the basis `(1, sqrt2)`, not floating-point values.

For experimental `Qsqrt2` cyclic partitions, use `ExplicitQsqrt2Breakpoints`
as a finite caller-supplied whitelist. Do not identify this policy with a
canonical algebraic-integer breakpoint set or with `PZ`.

## Qsqrt5 Second Backend

Use `Qsqrt5` for the field `Q(sqrt(5))` and `Z[phi]` for the ring of
integers with basis `(1, phi)`, where `phi = (1 + sqrt(5))/2`. Milne's
quadratic ring-of-integers example grounds this as the full ring of integers
because `5` is square-free and congruent to `1 mod 4`.

Arithmetic is in the basis `(1, phi)` with `phi^2 = phi + 1`. For
`x = a + b*phi`, use conjugate `(a+b) - b*phi` and norm
`a^2 + a*b - b^2`.

When ordering `Qsqrt5` projective points, use `PositiveSqrt5Order` for the
embedding that sends `sqrt(5)` to the positive real square root. Exact order
decisions compare signs via `2(a + b*phi) = (2a + b) + b*sqrt5`, not by
floating-point values.

For experimental `Qsqrt5` cyclic partitions, use
`ExplicitQsqrt5Breakpoints` as a finite caller-supplied whitelist. Do not
identify this policy with a canonical algebraic-integer breakpoint set or
with `PZ`.

## H4 Hecke Source Track

Use `G_q` for the Short-Walker Hecke group convention on the upper half-plane.
In that source, `sigma(z) = -1/z`, `tau_q(z) = z + lambda_q`, and
`lambda_q = 2 cos(pi/q)`. For the q=4 source track, write `H4` only as a
project-local shorthand for this q=4 specialization, with
`lambda_4 = sqrt(2)`.

When translating to the common `S,T` notation, use `S = sigma` and
`T = tau_q` unless a cited source explicitly swaps names. With the project
matrix action convention, the q=4 representatives are
`S = [0 -1; 1 0]` and `T = [1 sqrt2; 0 1]`. Thus `T*S` is the project matrix
for Short-Walker's `rho = tau sigma`.

The exact model remains the upper-half-plane/projective-matrix model. For
Poincare-disk figures, use Short-Walker's display map
`psi_q(z) = (z - exp(pi*i/q))/(z - exp(-pi*i/q))`; for q=4 use `psi_4`.
Disk coordinates are display data only.

For the deterministic q=4 tessellation figure, use the Short-Walker face
incident to `infty` with `b=0` in their explicit face-vertex formula. In
cyclic order the base ideal vertices are `infty`, `0`, `lambda_4/2`, and
`lambda_4`, i.e. `infty`, `0`, `sqrt2/2`, and `sqrt2`. Generate neighboring
display tiles by applying the four side involutions `(T*S)^i*S*(T*S)^(-i)`,
`i = 0,1,2,3`, and bounded words in these involutions. This is a display
enumeration of the sourced `Gamma_4` tessellation, not a finite presentation
or theorem about `PPH4`.

Use `PPH4` only as project-local conjectural notation for future piecewise
maps with H4 pieces and a separately chosen Hecke/Farey breakpoint policy. Do
not state a Thompson-style theorem for `PPH4`.

Distinguish the sourced tessellation-preserving group `H4 = <S,T>` from the
ambient exact `PSL_2(Zsqrt2)` matrix layer. No current source-backed claim
says every ambient `PSL_2(Zsqrt2)` element preserves the Short-Walker
`F_4` tessellation.

## General O_K Source Track

Use `O_K` for the ring of integers of a number field only when the statement
is cited to the archived Milne source. Use explicit real embeddings or
embedding policies for order-sensitive constructions; do not infer a
canonical order from `O_K`.

For projective lines over a ring, use Blunck-Havlicek's `P(R)` source when
the statement is about the `GL_2(R)` orbit, admissible pairs, the distant
relation, or functoriality under ring homomorphisms. Do not state a general
`PPSL_2(O_K)` or Thompson-like theorem until the `PSL_2(O_K)` quotient
convention and breakpoint policy are separately sourced or explicitly fixed.

For exact-action contracts only, use the working convention
`PSL_2(O_K) := SL_2(O_K) / { scalar matrices in SL_2(O_K) }`. This quotient
convention is not yet theorem prose; it needs source or proof review before
being used as a settled general statement.

## Numerical Display

Numerical output is display data only. It may support plotting and debugging,
but it must not decide equality, continuity, cyclic order, breakpoint
membership, determinant normalization, or group laws. Algebraic-number
experiments must pass an explicit embedding function.

## Unimodular Polygons

For the real-quadratic subdivision track a cusp is a column `(p, q)` over
`O_K` up to units, `infty = (1, 0)`, in the embedding with `sqrt D > 0`;
`det(u, v) = u_1 v_2 - u_2 v_1`; polygon vertices are listed in increasing
cyclic order. Unit determinants of either sign are allowed, so the acting
group is `GL_2(O_K)` modulo scalars. Details: `notes/008`.

## Notation

- Use `PSL_2(Z)`, `PPSL_2(Z)`, `RP^1`, and `infty` in ASCII notes.
- Use `Z` for the integers in filenames and prose unless a source title
  requires a Unicode rendering.
- Avoid using `F`, `T`, or `V` without stating the model.
