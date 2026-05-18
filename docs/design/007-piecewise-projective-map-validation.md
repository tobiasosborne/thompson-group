# Piecewise Projective Map Validation

Bead: `thompson-group-pnk.9`

## Purpose

`PiecewiseProjectiveMap` pairs a `CyclicPartition` with one `PSL2Element` per
cyclic interval. The constructor validates the data before any group
operations are allowed to use it.

## Validation Invariants

- Piece count equals interval count.
- Every piece is a `PSL2Element` over the partition domain.
- Adjacent pieces agree exactly at each shared breakpoint.
- Image breakpoints are distinct.
- The image breakpoint sequence preserves cyclic order.

Continuity is checked at breakpoint `i` by comparing the image under the
previous interval piece with the image under the interval that starts at `i`.

## Orientation Check

After continuity is established, image breakpoints are collected in source
cyclic order. They are valid only if that sequence is a cyclic rotation of the
sorted image partition. This catches folds or non-homeomorphic breakpoint
orders without introducing numerical tests.

## Scope

This bead adds validation and point application. Composition, inverse,
refinement-based equality, and reduction belong to later beads.
