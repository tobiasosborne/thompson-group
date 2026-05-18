# Numerical Display Layer

Bead: `thompson-group-pnk.13`

## Purpose

The numerical layer is for plotting and debugging exact projective objects.
It is not part of the mathematical definition of a group action.

## Boundary

All equality, continuity, determinant, inverse, breakpoint, and cyclic-order
decisions remain in the exact `DomainPolicy` methods and constructors. The
numerical layer only converts already-constructed objects through an explicit
embedding function.

The default embedding is `Float64`, which is suitable for the current `ZZ`
base case. Algebraic-number experiments must pass an embedding appropriate to
the chosen number-field backend.

## API

- `numerical_projective_coordinates(point; embedding)`.
- `numerical_affine_coordinate(point; embedding, infinity)`.
- `numerical_psl2_matrix(element; embedding)`.
- `numerical_image_coordinate(element, point; embedding, infinity)`.
- `numerical_breakpoints(partition; embedding, infinity)`.
- `numerical_piece_matrices(piecewise; embedding)`.
- `numerical_piecewise_data(piecewise; embedding, infinity)`.

## Guardrail

Tests include a deliberately collapsing embedding where distinct exact points
have the same numerical display value. Exact equality remains unchanged.
