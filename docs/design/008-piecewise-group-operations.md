# Piecewise Group Operations

Bead: `thompson-group-pnk.10`

## Purpose

This layer adds group-level operations for validated `PiecewiseProjectiveMap`
values: common refinement, composition, inverse, equality on refinements, and
coalescing of redundant adjacent pieces.

## Common Refinement

`common_refinement` merges breakpoint sets over the same domain and delegates
sorting and duplicate removal to `CyclicPartition`.

`refine_map(map, partition)` pulls a map onto a finer source partition by
choosing the piece attached to each refined interval's left endpoint.

## Composition

`compose(left, right)` means `left` after `right`. The source partition starts
from `right`; every breakpoint of `left` is pulled back through each
right-hand piece, and only preimages lying in that piece's source interval are
kept. On the refined interval starting at `x`, the composed piece is

```text
left_piece_at(right_piece(x)) * right_piece.
```

The resulting map is validated and then coalesced.

## Inverse

The inverse map uses the image partition of the original map. Each source
interval piece is inverted and attached to the image interval starting at the
image of the corresponding source breakpoint.

## Equality And Coalescing

Equality compares piece matrices after common source refinement. Coalescing
removes a breakpoint whenever the pieces on both sides are equal. If all
pieces are equal, the map is represented with one cyclic breakpoint.
