# Cyclic Partitions

Bead: `thompson-group-pnk.8`

## Purpose

`CyclicPartition` stores the finite breakpoint set that cuts `RP^1` into
cyclic intervals. It is the combinatorial layer used by later piecewise
projective maps.

## Base Ordering

Breakpoints are normalized as `ProjectivePoint`s and sorted by the active
domain order. For `ZZDomain`, this is rational order with `infty` last.
The final interval in the sorted list is the cyclic wrap interval.

Example:

```text
-1, 0, 1, infty
```

enumerates intervals

```text
[-1, 0), [0, 1), [1, infty), [infty, -1).
```

The wrap interval contains `infty` and the branch through the projective
circle back to the first finite endpoint.

## Endpoint Convention

Point lookup uses a left-closed, right-open convention. A breakpoint belongs
to the interval that starts at that breakpoint. This convention is only for
deterministic interval lookup; valid piecewise projective maps must still
agree at breakpoints by continuity.

## Refinement

`refine_partition(partition, additions)` merges new breakpoints, drops
duplicates, and returns the sorted cyclic partition over the same domain.

## Number-Field Constraint

No new order is introduced here. The cyclic order is whatever
`compare_projective_pairs` supplies for the active domain.
