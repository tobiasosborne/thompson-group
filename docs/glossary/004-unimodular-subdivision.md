# Unimodular Subdivision Terms

Bead: `thompson-group-1m8`. All entries are project-local terms for the
real-quadratic subdivision track; their defining derivations are in
`notes/008-unimodular-subdivision-derivations.md` (cited as `notes/008`).

## Fundamental Unit And Unit Trace

For a real quadratic field in the embedding `sqrt D > 0`, the fundamental
unit `e` is the least unit greater than `1`; every unit is `+- e^j`. The unit
trace is `t = e + e'`.

Sources: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Theorem 5.1 and Example 5.3; `src/quadratic_unit_polygons.jl`,
`fundamental_unit`.

## Positive Unit

A unit that is positive in the chosen embedding, i.e. a power `e^j`. It need
not be totally positive.

Source: `notes/008`, Section 1.

## Cusp Column And Primitive Cusp

A cusp is a nonzero column `(p, q)` over `O_K` up to unit scaling, with
`infty = (1, 0)`. It is primitive if `p` and `q` generate the unit ideal.

Sources: `notes/008`, Section 1; `CONVENTIONS.md`, "Unimodular Polygons".

## Unimodular Edge

A pair of cusps whose columns have unit determinant, equivalently form an
`O_K`-basis of `O_K^2`.

Source: `notes/008`, Section 1.

## Unimodular Polygon And Unimodular Triangulation

A unimodular polygon is a cyclically ordered list of at least three distinct
cusps whose consecutive pairs are unimodular edges. A unimodular
triangulation is a triangulation of it all of whose diagonals are unimodular
edges.

Sources: `notes/008`, Section 1; `src/quadratic_unit_polygons.jl`,
`unimodular_triangulations`.

## Unit Mediant

For a unimodular edge with lifts `u`, `v`, a cusp `u + h v` with `h` a unit.
These are exactly the cusps unimodular to both ends; on one side of the edge
they are indexed by the positive units `h = e^j`.

Source: `notes/008`, Section 1.

## Rooted Unit-Mediant Polygon

A unimodular polygon obtained from a root edge by repeated insertion of unit
mediants between consecutive vertices; equivalently a triangulated polygon
with a distinguished side.

Sources: `notes/008`, Section 1; `src/quadratic_unit_enumeration.jl`.

## Fan And Fan Increments

The fan at a vertex of a triangulated polygon is the ordered list of its
neighbours. In the chart sending the vertex to `infty` the neighbours are
integers of `O_K` and their successive differences, the fan increments, are
positive units.

Source: `notes/008`, Section 2.

## Relation Polygon

A unimodular polygon with at least two unimodular triangulations. It is
prime if two of its triangulations share no diagonal.

Sources: `notes/008`, Sections 4 and 5.

## Rigid Field

Project-local shorthand: a real quadratic field in which every unimodular
polygon has at most one unimodular triangulation.

Sources: `notes/008`, Section 3;
`notes/011-delegate-report-3-extensions-rigidity.md`, delegate Section 9.3.

## Reachable Cusp

A positive primitive cusp that is a vertex of a rooted unit-mediant polygon on
the root `(0, infty)`; equivalently one whose column reaches a pair of units
by positive unit subtractions.

Sources: `notes/008`, Section 6; `src/quadratic_unit_reachability.jl`.

## Strong Common Extension

For two triangulated polygons on the same root: a polygon containing both
vertex sets with two triangulations, one keeping every edge of the first and
one keeping every edge of the second.

Source: `notes/009-delegate-report-1-reductions-reachability.md`, "Sources
and conventions".
