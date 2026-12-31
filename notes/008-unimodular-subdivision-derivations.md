# 008 - Unimodular Subdivision: Checked Derivations

Bead: `thompson-group-1m8`. Status index: `notes/007-unimodular-subdivision-status.md`.

Every statement in Sections 1-6 is derived here and was checked by the session
agent; finite instances are asserted in
`test/quadratic_unit_polygons_test.jl`. Section 7 records which parts of the
delegate report (`notes/009`-`notes/011`) were checked. Nothing here has had
independent human review (gate R open).

## 1. Setting

`K = Q(sqrt D)`, `D > 1` squarefree, `O` its ring of integers with basis
`(1, w)` (Milne, `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Example 2.41), in the embedding `sqrt D > 0`; a prime denotes conjugation.
The units are `+- e^j` with `e > 1` the fundamental unit (Milne, Theorem 5.1
and Example 5.3); so the positive units are exactly the `e^j`. Put
`t = e + e'`. If `N(e) = e e' = -1` then `e^2 = t e + 1` and `e - 1/e = t`.

A cusp is a nonzero column `(p, q)` over `O` up to unit scaling; it is
primitive if `pO + qO = O`. `det(u, v) = u_1 v_2 - u_2 v_1`. An edge `{u, v}`
is unimodular if `det(u, v)` is a unit, that is, if `(u, v)` is an `O`-basis
of `O^2`. `GL_2(O)` permutes cusps, preserves unimodularity, and is transitive
on ordered unimodular pairs (send the standard basis to `(u, v)`).

A polygon is a cyclically ordered list of `n >= 3` distinct cusps whose
consecutive pairs are unimodular. A triangulation uses unimodular diagonals
only. A triangulated polygon with a distinguished side (the root) is the same
thing as a finite sequence of unit-mediant insertions starting from the root:
remove ears not containing the root one at a time.

Unit mediants. Let `{u, v}` be unimodular. A cusp `x = a u + b v` satisfies
`det(u, x) = b det(u, v)` and `det(x, v) = a det(u, v)`, so `x` is unimodular
to both `u` and `v` exactly when `a` and `b` are units, i.e. `x = u + h v`
with `h` a unit. With lifts chosen so that the open arc from `u` to `v` is the
set of positive combinations, the third vertices of triangles on that side of
the edge are exactly `u + e^j v`, `j` in `Z`.

## 2. Fan Lemma

Let `x` be a vertex of a triangulated polygon with neighbours `q_0, ..., q_k`
in order, `q_0` and `q_k` being its polygon neighbours. Choose lifts `u_j` of
`q_j` with `det(x, u_j) = 1`. Since `(x, u_0)` is a basis and
`det(x, u_j - u_0) = 0`, we get `u_j = u_0 + c_j x` with `c_j` in `O`,
`c_0 = 0`, and

    det(u_i, u_j) = (c_i - c_j) det(x, u_0) = c_i - c_j.

The edges `{q_j, q_{j+1}}` are unimodular, so the increments
`g_j = c_{j+1} - c_j` are units; in the chart sending `x` to `infty` the
`q_j` are the points `c_j`, monotone by cyclic order, so the `g_j` have one
sign, say positive. Hence: the fan at `x` is a list of `k` positive units,
and `{q_0, q_k}` is unimodular exactly when `g_0 + ... + g_{k-1}` is a unit.
The sum `c_k` depends only on `x` and its two polygon neighbours, so any two
triangulations of the same polygon give two lists of positive units with the
same sum at every vertex.

## 3. Rigidity When N(e) = +1

Claim A. If `N(e) = +1`, no unit is a sum of `k >= 2` positive units.
Proof: a positive unit `g = e^j` has `g' = 1/g > 0`, so
`N(g_1 + ... + g_k) = (sum g_i)(sum 1/g_i) >= k^2 >= 4` by Cauchy-Schwarz.

Claim B. If no unit is a sum of two or more positive units, every polygon
has at most one triangulation. Proof by induction on `n`. Let `T`, `T'`
triangulate an `n`-gon, `n >= 4`. `T` has an ear at some vertex `x`, so the
fan of `T` at `x` is one unit. The fan of `T'` at `x` is a list of positive
units with the same sum (Section 2), so it has one element: `x` is an ear of
`T'` with the same triangle. Remove `x` and induct.

Consequently, for `N(e) = +1`, two different triangles on one edge never
occur in triangulations of a common polygon.

## 4. Relation Lengths When N(e) = -1

Existence. `1 = t/e + 1/e^2`: a unit is a sum of `t + 1` positive units.

Congruence. If `e^{a_1} + ... + e^{a_k} = e^{b_1} + ... + e^{b_l}` then
`k = l (mod t)`. Proof: the Laurent polynomial
`P(x) = sum x^{a_i} - sum x^{b_j}` vanishes at `e`, so it is divisible in
`Z[x, 1/x]` by the monic minimal polynomial `x^2 - t x - 1`:
`P = (x^2 - t x - 1) Q`. At `x = 1`: `k - l = -t Q(1)`.

Corollary. Two triangulations of one polygon have, at every vertex, numbers
of triangles that agree modulo `t` (Section 2). An ear of one is a vertex
with `1` or at least `t + 1` triangles in the other.

Lower bound. If two triangulations `T`, `T'` of an `n`-gon share no diagonal
then `n >= 2t + 2`. Proof: `n >= 4`; `T'` has two ears `x`, `y`, which are not
adjacent. In `T` neither is an ear (the ear triangle would give a shared
diagonal), so each lies in at least `t + 1` triangles of `T`. A triangle
containing both contains the diagonal `xy`, and at most two triangles do.
So `n - 2 >= 2(t + 1) - 2`. A smallest polygon with two triangulations has no
shared diagonal (cut along one), so it has at least `2t + 2` vertices. The
delegate improves this to `2t + 3` for `t >= 3` (delegate Section 6.2).

## 5. Certificates

Trace 1, `D = 5`: `e^{j+1} - e^j = e^{j-1}`, so `(0, 1, e, infty)` has both
diagonals unimodular (the flip).

Trace 2, `D = 2`, `e = 1 + sqrt2`: the hexagon
`(0, 1/e, sqrt2/2, sqrt2, e, infty)` has exactly the two triangulations with
inner triangle `(0, sqrt2/2, e)` or `(1/e, sqrt2, infty)` (test, "hexagon").

Trace 3, `D = 13`, `e = (3 + sqrt13)/2`, `e^2 = 3e + 1`. Decagon, in order:

    b = 0, c = 1, d = e/(e-1), f = (2e+1)/(e+1), m = (e+1)/2,
    g = e^2/(e+1), h = 2e/(e-1), i = e, j = e+1, a = infty.

Triangulation `A`: `(a,b,c) (a,c,j) (c,d,f) (c,f,j) (f,m,h) (m,g,h) (f,h,j)
(h,i,j)`. Absolute determinants of columns, by hand with `e^2 = 3e + 1`:

    cd: 1   df: e   cf: e   fj: e^2   cj: e   fm: e   mh: e
    mg: e   gh: e   fh: e^2  hj: e    hi: 1   ij: 1   ab, bc, ac, aj: 1.

For example `fh`: `(2e+1)(e-1) - 2e(e+1) = -3e - 1 = -e^2`. The reflection
`s(X) = e + 1 - X` (matrix `[-1 e+1; 0 1]` in `GL_2(O)`) fixes `a` and `m`
and swaps `b,j`, `c,i`, `d,h`, `f,g`, so it preserves the decagon and
`B = s(A)` is a triangulation. `A` contains the triangle `(0, 1, infty)` and
`B` contains `s(a,c,j) = (infty, e, 0)`, so `A != B`. The test checks that
these are the only two triangulations and that they share no diagonal. A
second decagon (delegate Section 7.5) and a 12-gon with three triangulations
permuted by the order-3 matrix `[-1 w'; w 2]` are checked in the same test.

Common refinement of root triangles. In the decagon the side `(0, infty)`
carries the triangle with apex `1` in `A` and apex `e` in `B`. Scaled copies
are concatenated in delegate Sections 2.1 and 7.5; the test checks the ranges
`e^0..e^3` over `Z[sqrt2]` and `e^0..e^2` for `D = 13`.

## 6. Reachability

A positive primitive cusp `p/q` (`p, q > 0`) is reachable if it is a vertex of
a triangulated polygon with root `(0, infty)` lying in the arc `(0, infty)`.
Inserting the apex `u` (a positive unit) splits the arc. The maps
`X -> X - u` and `X -> X/(1 - X/u)` lie in `GL_2(O)` and carry `(u, infty)`
and `(0, u)` to `(0, infty)`; they send `(p, q)` to `(p - u q, q)` and to
`(p, q - p/u)`. A primitive pair is an apex of the root exactly when both
entries are units. So `p/q` is reachable if and only if steps
`p <- p - u q` or `q <- q - u p` (`u` a positive unit, result positive) lead
to a pair of units; `euclid_reachability` searches such chains.

Obstruction 1. If `N(e) = +1`, positive units are totally positive, and
reversing the steps from a pair of positive units keeps both entries totally
positive. So a reachable `x = p/q` has `x' > 0`; `sqrt3` is unreachable.

Obstruction 2. Reversing the steps keeps both entries in `Z[e]` (note
`1/e = +-(t - e)`). If `a` is in `O` but not in `Z[e]`, the cusp `a/1` is
unreachable. For `D = 17`, `e = 4 + sqrt17` and `Z[e] = Z[sqrt17]`, so
`(1 + sqrt17)/2` is unreachable although `N(e) = -1`.

So `N(e) = -1` and `O = Z[e]` (equivalently `t^2 + 4 = disc K`) is necessary
for all positive primitive cusps to be reachable. Sufficiency is the
delegate's theorem (delegate Sections 4.1-4.3, using Morgan-Rapinchuk-Sury,
Theorem 1.1); it was read but not re-derived here. Finite evidence: the test
windows give full reachability for `D = 2, 5, 13, 29` and failures for
`D = 3` and `D = 17`.

## 7. Review Record For The Delegate Report

Checked step by step, no gap found:

- Delegate Sections 9.1-9.3 (no polygon has two triangulations when
  `N(e) = -1`, `t >= 6`): the coefficient identity
  `q_{j+1} = p_{j+1} + t c_j + c_{j-1} - c_{j+1}`; exclusion of a coefficient
  `-M` (uses `t >= 5` and at most two terms on the short side); multiplicity
  at least `(t-2)M + 2 >= t`; regular spokes in a run share their `T'`-tip,
  so the increments of a block form a strictly monotone geometric
  progression because `|N(e^m - 1)|` is strictly increasing in `m` for
  `e > 3`; the slot count `3(a - 2)`; and the summed inequality
  `(t-3)(a+b+f+g) <= 3(a+b-4) + f + g`, impossible for `t >= 6`.
- Delegate Sections 1.1, 1.2, 6.1 and the first part of 6.2: agree with
  Sections 2-4 and 6 above.

Machine-checked instances: delegate Sections 2.1 and 7.5 (test, "chains" and
"decagon"). Reproduced rows of the delegate table in Section 7.4: trace 2
sizes 6-9, trace 3 sizes 8-10, trace 5 sizes 12-13
(`scripts/delegate_unimodular/README.md`).

Not checked beyond reading: delegate Sections 3, 4 (sufficiency), 4.5, 5,
the second part of 6.2, 7.1-7.3, 8, 9.5, 9.6.
