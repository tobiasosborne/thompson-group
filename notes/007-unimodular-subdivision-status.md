# 007 - Unimodular Subdivision Over Real Quadratic Fields: Status

Bead: `thompson-group-1m8`. Follow-up bead: see
`handoff/041-2026-12-31-unimodular-subdivision-real-quadratic.md`.

## Purpose

`notes/006-psl2-ok-theorem-status.md` lists "finite combinatorics" as a
blocker: no analogue of the Farey subdivision calculus was known for `O_K`.
This note records a candidate calculus, the unit-mediant subdivision of
unimodular edges, and where it does and does not work. Terms:
`docs/glossary/004-unimodular-subdivision.md`. Derivations:
`notes/008-unimodular-subdivision-derivations.md` (session agent, checked)
and `notes/009`-`notes/011` (delegate report, partly checked).

No Thompson-like group theorem is claimed. The statements are about
polygons, units, and cusps only.

## The Two Requirements

1. Reachability: every positive primitive cusp is a vertex of some
   triangulated polygon on the root `(0, infty)`.
2. Relations: two different triangles on one edge extend to triangulations
   of a common polygon. This needs a polygon with two triangulations.

## Results

`e` is the fundamental unit, `t = e + e'`.

| Field class | Reachability | Two triangulations of one polygon |
|---|---|---|
| `N(e) = +1` (e.g. `D = 3, 6, 7`) | fails | never |
| `N(e) = -1`, `t = 1` (`D = 5`) | holds | yes, 4-gon |
| `N(e) = -1`, `t = 2` (`D = 2`) | holds | yes, 6-gon |
| `N(e) = -1`, `t = 3` (`D = 13`) | holds | yes, 10-gon |
| `N(e) = -1`, `t = 5` (`D = 29`) | holds | open; at least 30 vertices |
| `N(e) = -1`, `t >= 6` | iff `O_K = Z[e]` | never |

`N(e) = -1` forces `K = Q(sqrt(t^2 + 4))`, and `t = 4` gives `Q(sqrt5)`
again, so the only fields that can carry relations are `D = 5, 2, 13` and
possibly `29`.

## Evidence By Statement

Gates: `M` derivation, `C` exact computation in the test suite, `R` review.

| Statement | Where | Gates |
|---|---|---|
| Fan lemma | `notes/008` Sec. 2 | M (session) |
| `N(e)=+1`: at most one triangulation | `notes/008` Sec. 3 | M (session), C (samples) |
| Fan sizes agree mod `t`; relation polygon has `>= 2t+2` vertices | `notes/008` Sec. 4 | M (session), C (first sizes) |
| `>= 2t+3` vertices for `t >= 3` | delegate Sec. 6.2 | M (delegate, read only) |
| Hexagon (`D=2`), two decagons and 12-gon (`D=13`) | `notes/008` Sec. 5 | M (hand determinants), C |
| Minimal size is exactly 10 for `t=3` | delegate Sec. 7.4 | C (delegate script, rows rerun) |
| Root triangles `(0, e^j, infty)` have strong common extensions, `t=1,2,3` | delegate Sec. 2, 7.5 | M (delegate), C (small ranges) |
| `N(e)=-1`, `t>=6`: at most one triangulation | delegate Sec. 9.1-9.3 | M (delegate; checked step by step, `notes/008` Sec. 7) |
| `t=5`: any relation polygon has `>= 30` vertices | delegate Sec. 9.5-9.6 | M (delegate, read only) |
| Reachability needs `N(e)=-1` and `O_K=Z[e]` | `notes/008` Sec. 6 | M (session), C (windows) |
| That condition suffices | delegate Sec. 4 | M (delegate, read only; uses MorganRapinchukSury2018 Thm 1.1) |
| Strict norm descent over `Z[sqrt2]` | delegate Sec. 3 | M (delegate, read only) |
| Bounded-determinant chain calculus is directed for every real quadratic field | delegate Sec. 5 | M (delegate, read only) |
| Hexagon moves connect all triangulations over `Z[sqrt2]` up to 13 vertices | delegate Sec. 7.4 | C (delegate script; sizes 6-9 rerun here) |

Gate `R` (independent review) has not been run for any row. "Read only"
means the session agent read the argument and found no error but did not
re-derive it.

## What Is Open

- Whether `D = 29` has any relation polygon.
- The full common-refinement (Ore) property for arbitrary triangulated
  polygons, even over `Z[sqrt2]`; delegate Section 8.2 isolates the missing
  step.
- Hexagon-move connectivity over `Z[sqrt2]` beyond 13 vertices.
- Fields of higher degree (delegate Sections 4.5 and 10: observations only).
- Any group-theoretic consequence. In particular nothing here identifies a
  piecewise `GL_2(O_K)` group with a known Thompson-like group, and the
  `PPH4` conjecture of `report/37-h4-conjecture-status.tex` is not affected.

## Safe Headline

> The unit-mediant triangle calculus can have confluence only over
> `Q(sqrt5)`, `Q(sqrt2)`, `Q(sqrt13)` and possibly `Q(sqrt29)`. Over the first
> three, triangles on a common edge have explicit common refinements; for all
> other real quadratic fields unimodular triangulations are unique. This is
> session and delegate mathematics with exact finite certificates, not yet
> independently reviewed.
