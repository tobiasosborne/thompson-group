# GLOSSARY

Every mathematical term here or in an indexed shard must be backed by a local
source. Add new terms before using them in notes, code, or proofs.
Shards: `docs/glossary/001-algebraic-number-ground-truth.md`; `docs/glossary/002-q-sqrt5-backend.md`; `docs/glossary/003-h4-hecke-ground-truth.md`; `docs/glossary/004-unimodular-subdivision.md`.

## Thompson's Group T

The circular Thompson group. In the standard PL model it is the group of
orientation-preserving piecewise-linear homeomorphisms of `S^1 = R/Z` with
dyadic breakpoints and slopes powers of `2`.

Sources: `references/papers/CannonFloydParry1996-introductory-notes-thompson-groups.pdf`, Section 5; `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`, Definition 4.1.

## Thompson's Group F

The interval Thompson group. In the circular PL model used here, `F` is the
stabilizer of a basepoint in `T`. In the `RP^1` piecewise-projective model
below, the basepoint is `infty`.

Sources: `references/papers/CannonFloydParry1996-introductory-notes-thompson-groups.pdf`,
Sections 1 and 5; `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
Definitions 4.1 and 4.2.

## PSL_2(Z)

The projective special linear group over the integers: integer `2 x 2`
determinant-one matrices modulo sign. Fossas uses generators `a` and `b`
with relations `a^2 = b^3 = 1`.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1`.

## PPSL_2(Z)

The group of piecewise `PSL_2(Z)` homeomorphisms of the real projective line
in the `T` model. Fossas cites Imbert's Theorem 1.1 for
`PPSL_2(Z) ~= T` and gives the conjugation proof by Minkowski's question-mark
function.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:79`.

## Real Projective Line

The one-point compactification `RP^1 = R union {infty}` used as the domain
for fractional linear transformations in the `PSL_2(Z)` model.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:41`.

## Minkowski Question-Mark Function

The map used to conjugate the Farey/projective model to the dyadic PL model.
Fossas defines it recursively on rationals plus `infty` and extends it to
`RP^1 -> [0,1]`.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:22`.

## Farey Mediant And Farey Interval

For consecutive reduced fractions `p/q` and `r/s`, the Farey mediant is
`(p+r)/(q+s)`. The corresponding Farey intervals are the projective pieces
respected by the `PSL_2(Z)` action in the proof.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:35`.

## PZ

The breakpoint set in Bonatti-Lodha-Triestino's `RP^1` version of the
Thurston model: rational points together with `infty`.

Source: `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
Definition 4.2.

## Monod's Groups G(A) And H(A)

For a subring `A` of `R`, `G(A)` is a group of piecewise `PSL_2(A)` circle
homeomorphisms, and `H(A)` is the stabilizer of `infty`. This is future
ground truth for extension-field experiments, not yet a project convention.

Sources: `references/papers/Monod2012-groups-piecewise-projective-homeomorphisms-arxiv.pdf`;
`references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
Definition 5.1.

## Domain Policy

Project-local term for the arithmetic and order interface used by the
computational representation. It supplies coefficient arithmetic, projective
normalization, matrix-center normalization/equivalence, ordering, and
breakpoint validation.

Source: `docs/design/001-computational-ppsl2-representation.md`.

## Homogeneous Projective Point / ProjectivePoint

Project-local computational representation of a point of `RP^1` by a
nonzero homogeneous pair `(x, y)`, read as `x/y` when `y != 0` and `infty`
when `y = 0`. The planned code name is `ProjectivePoint`.

Sources: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:24`;
`references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:33`;
`docs/design/001-computational-ppsl2-representation.md`.

## PSL2Element / Projective Matrix Element

Project-local computational representation of a projective class of
determinant-one `2 x 2` matrices, with equality modulo the active domain's
projective center. The code name is `PSL2Element`.

Sources: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1`;
`CONVENTIONS.md`; `docs/design/001-computational-ppsl2-representation.md`.

## Cyclic Partition / CyclicPartition

Project-local computational representation of a finite cyclic breakpoint list
and its corresponding intervals in `RP^1`.

Sources: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:63`;
`CONVENTIONS.md`; `docs/design/001-computational-ppsl2-representation.md`.

## Breakpoint Policy

Project-local term for the rule deciding which projective points are allowed
as breakpoints for a piecewise projective map. In the base model the policy is
`PZ`; for algebraic number fields no default policy is allowed.

Sources: `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
Definition 4.2; `docs/design/001-computational-ppsl2-representation.md`.

## Embedding / Order Policy

Project-local term for the rule deciding how projective points are ordered
when an interval model is used. In the `Z` base case this is rational order on
`RP^1` with a cyclic convention at `infty`. In number-field experiments this
must be chosen explicitly, for example by a specified real embedding.

Source: `docs/design/001-computational-ppsl2-representation.md`.

## NumberFieldDomain

Project-local extension stub for algebraic-number-field experiments. It
carries a backend, an explicit embedding/order policy, and an explicit
breakpoint policy, but supplies no default arithmetic or Thompson-like group
definition.

Source: `docs/design/012-number-field-domain.md`.

## Qsqrt2

Project-local shorthand for the guiding field `Q(sqrt(2))`. Elements are
represented exactly in the basis `(1, sqrt2)`.

Source: `docs/design/014-q-sqrt2-domain.md`.

## Zsqrt2

Project-local shorthand for the explicit order with basis `(1, sqrt2)` used
inside the `Qsqrt2` guiding example. Milne's quadratic-field example now
grounds `Zsqrt2 = O_{Q(sqrt2)}` because `2` is square-free and congruent to
`2 mod 4`.

Sources: `docs/design/014-q-sqrt2-domain.md`;
`references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Example 2.41.

## Algebraic-Number Source Terms

Definitions for `O_K`, integral basis, field norm and trace, projective lines over rings, and admissible pairs are sharded at `docs/glossary/001-algebraic-number-ground-truth.md`.

Definitions for `Qsqrt5`, `Z[phi]`, `Qsqrt5Backend`, `PositiveSqrt5Order`, and `ExplicitQsqrt5Breakpoints` are sharded at `docs/glossary/002-q-sqrt5-backend.md`.

Definitions for `G_q`, `H4`, H4 side involutions, H4 base tiles, Rosen continued fractions, Hecke Farey graphs, Hecke fundamental domains, Poincare disk displays, and cusp/parabolic terminology are sharded at `docs/glossary/003-h4-hecke-ground-truth.md`.

## Qsqrt2Backend / Qsqrt2Integer / Qsqrt2Element

Project-local code names for the exact `Qsqrt2` arithmetic layer.
`Qsqrt2Integer` stores coefficients in `Zsqrt2`; `Qsqrt2Element` stores
fraction-field coordinates; `Qsqrt2Backend` plugs these operations into
`NumberFieldDomain`.

Source: `docs/design/014-q-sqrt2-domain.md`.

## Numerical Display Layer

Project-local non-authoritative conversion layer for plotting and debugging
exact projective points, matrices, partitions, and piecewise maps through a
chosen numerical embedding.

Source: `docs/design/013-numerical-display.md`.

## PositiveSqrt2Order

Project-local order policy for the first real embedding of `Qsqrt2`, mapping
`sqrt2` to the positive real square root and comparing signs algebraically.

Source: `docs/design/014-q-sqrt2-domain.md`.

## ExplicitQsqrt2Breakpoints

Project-local finite breakpoint policy for the `Qsqrt2` guiding example. It
admits exactly the normalized projective points supplied by the caller and is
not a canonical algebraic-integer analogue of `PZ`.

Source: `docs/design/015-q-sqrt2-breakpoints.md`.

## Projective Center Equivalence

Project-local term for equality of matrices after quotienting by the center
of the matrix group. In `PSL_2(Z)`, this identifies a matrix with its negative.

Sources: `GLOSSARY.md`, entry `PSL_2(Z)`;
`docs/design/001-computational-ppsl2-representation.md`.

## Piecewise Projective Map / PiecewiseProjectiveMap

Project-local computational representation of a cyclic partition together
with one `PSL2Element` for each interval. The constructor validates exact
continuity and cyclic order of image breakpoints.

Sources: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:55`;
`docs/design/001-computational-ppsl2-representation.md`.
