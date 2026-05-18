# 003 - PSL_2(O_K) Exact-Action Conjectures

Bead: `thompson-group-6gp.2`

## Purpose

This note separates the algebraic exact-action layer that is already
source-backed or locally derived from the open choices needed before any
Thompson-like `PPSL(2,O_K)` group can be defined.

It does not claim a theorem identifying a piecewise projective group over
`O_K` with `F`, `T`, or a new Thompson-like group.

## Source-Backed Definitions

1. Ring of integers. For a number field `K`, `O_K` is the integral closure of
   `Z` in `K`. Milne also proves that an algebraic extension is the field of
   fractions of its integral closure in the relevant setup, which is the
   source layer used when `O_K` is embedded in `K`.
   Sources:
   `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
   Definition 2.5 and Corollary 2.7; glossary shard
   `docs/glossary/001-algebraic-number-ground-truth.md`.

2. Projective line over a ring. For a unital ring `R`, Blunck-Havlicek define
   `P(R)` as the `GL_2(R)` orbit of the free cyclic submodule `R(1,0)`.
   Points are the free cyclic submodules of `R^2` with a free cyclic
   complement, and admissible pairs give coordinates.
   Source:
   `references/source/BlunckHavlicek2000-projective-representations-I-arxiv-source.tex.gz`,
   lines 188-210.

3. Commutative-ring coordinate test. Every admissible pair is unimodular, and
   for commutative rings admissibility and unimodularity are equivalent.
   Since `O_K` is commutative, this is the coordinate criterion to use for
   `P(O_K)` statements when a projective-line-over-the-ring model is intended.
   Source:
   `references/source/BlunckHavlicek2000-projective-representations-I-arxiv-source.tex.gz`,
   lines 221-226.

4. Functoriality. A unital ring homomorphism `phi:R -> S` induces
   `bar(phi):P(R) -> P(S)` by applying `phi` to admissible coordinates;
   Blunck-Havlicek prove compatibility with the `GL_2(R)` action.
   Source:
   `references/source/BlunckHavlicek2000-projective-representations-I-arxiv-source.tex.gz`,
   lines 379-404.

5. Real embedding data. For a number field with `r` real embeddings and `2s`
   nonreal complex embeddings, Milne records the decomposition
   `K tensor_Q R ~= R^r x C^s` and the embedding map into that product.
   This supports explicit embedding/order policies, not a canonical order on
   `O_K`.
   Source:
   `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
   Theorem 4.3 and Proposition 4.26; report shard
   `report/26-algebraic-number-ground-truth-ok.tex`.

## Local Algebraic Lemma

Lemma A, determinant-one exact action. Let `R` be a commutative domain with
fraction field `F`, and let

```text
g = [ a  b ]
    [ c  d ]
```

have entries in `R` and determinant `ad - bc = 1`. Then:

- `g` is invertible over `R`, with inverse `[d -b; -c a]`;
- `g` sends every nonzero homogeneous pair `(x,y) in F^2` to
  `(a*x + b*y, c*x + d*y)`, again nonzero;
- equivalent pairs remain equivalent after applying `g`;
- on affine points `t = x/y`, this is the exact fractional action
  `t -> (a*t + b)/(c*t + d)`, with the usual projective rules when the
  denominator is zero or when the input is `infty`.

Proof status. The inverse formula is a direct commutative-ring computation
from `ad - bc = 1`. Nonzero preservation follows because an invertible linear
map has zero kernel. Compatibility with scalar-equivalent pairs follows from
linearity over `F`. The affine formula matches Fossas's `PSL_2(Z)` calculation
at
`references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:69-75`.

Lemma B, scalar-kernel contract. If a scalar matrix `u*I` lies in
`SL_2(O_K)`, then `u` is a unit of `O_K` and `u^2 = 1`; its homogeneous action
on `K^2 - {0}` is scalar multiplication, hence it is trivial on projective
points over `K`. Therefore the exact action in Lemma A descends through the
project-local quotient by scalar matrices in `SL_2(O_K)`.

Proof status. This is a local algebraic check: determinant of `u*I` is
`u^2`, and a scalar multiple does not change a projective class.

## Project Convention For PSL_2(O_K)

For exact-action contracts only, this project uses

```text
PSL_2(O_K) := SL_2(O_K) / { scalar matrices in SL_2(O_K) }.
```

This is a convention, not yet a sourced general theorem statement. It extends
the existing `PSL_2(Z)` sign quotient pattern in `CONVENTIONS.md`, but for a
general ring of integers the quotient convention still needs either a precise
source or a dedicated proof/review bead before it appears in theorem prose.

## Exact-Action Contracts

`ProjectivePoint`. Over a number-field domain, a point represents a normalized
homogeneous class `(x,y)` over the fraction field `K`, not a point of `P(O_K)`
unless the active note explicitly asks for Blunck-Havlicek admissible
coordinates over `O_K`. Equality is cross multiplication. Numeric embeddings
cannot decide equality.

`PSL2Element`. Entries lie in the active coefficient ring, determinant is
exactly `1`, multiplication is matrix multiplication, and `left * right`
means `left` after `right` as a projective function. Equality is modulo the
domain's scalar-center equivalence, which for `O_K` means the working quotient
above.

`NumberFieldDomain`. A concrete backend must provide exact arithmetic in
`O_K` and `K`, determinant/inverse operations, projective normalization,
center equivalence, and the policy hooks named in
`docs/design/012-number-field-domain.md`. The domain must not supply a default
breakpoint set or order.

Real embedding order policies. Ordering projective points is a separate
policy. A single real embedding, multiple real embeddings, or an Archimedean
product model are different choices. A complex embedding alone does not give
an `RP^1` interval order. Exact equality and group laws stay independent of
the order policy.

## Conjectures And Open Choices

Conjecture 1, exact global action. For any number field `K`, the working
quotient `PSL_2(O_K)` acts exactly on projective homogeneous points over `K`
by Lemma A, with scalar matrices in `SL_2(O_K)` acting trivially by Lemma B.
The remaining work is to turn the local algebraic check into a reviewed
project proof or cite a general source.

Conjecture 2, implementation contract. The generic `ProjectivePoint` and
`PSL2Element` APIs should not need to change for `O_K`; only the domain
backend and policy objects should vary. This matches the layered design in
`docs/design/001-computational-ppsl2-representation.md` and the
`Qsqrt2` shards `docs/design/014-q-sqrt2-domain.md` through
`docs/design/018-q-sqrt2-compose-specialization.md`.

Open choice A, breakpoint set. The `Z` model uses `PZ = Q union {infty}` by
Bonatti-Lodha-Triestino Definition 4.2. No canonical replacement has been
chosen for `O_K`. Finite explicit whitelists, `P(O_K)`, an orbit closure, or
another sourced set are distinct choices.

Open choice B, topology and circle model. Blunck-Havlicek's `P(R)` is an
algebraic projective line over a ring; it is not automatically a circle or an
ordered one-manifold. A Thompson-like model needs a sourced topology and
interval/circle convention.

Open choice C, embeddings. A single real embedding can give an `RP^1`-style
order when it exists. All Archimedean embeddings give a product target. These
models should not be conflated.

Open choice D, finite combinatorics. The `PPSL_2(Z) ~= T` proof uses Farey
intervals and the Minkowski question-mark conjugacy; see
`notes/002-ppsl2z-to-t-proof-reconstruction.md`. No finite tree-pair,
continued-fraction, tessellation, or subdivision model has been proved for a
general `O_K` replacement.

## Stop Conditions

Do not write a theorem about `PPSL_2(O_K)` until the breakpoint policy,
topology/circle model, embedding policy, and finite-combinatorial model are
fixed and sourced or locally proved. The current deliverable supports exact
matrix actions and implementation contracts only.
