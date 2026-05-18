# Fossas B Preimage Fixture

Bead: `thompson-group-pnk.12`

## Purpose

Fossas proves surjectivity of the conjugation map by giving a piecewise
element `d` with `Inn_?(d) = B`. The local source is
`references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:159-168`.

## Partition Convention

Fossas lists the intervals as:

```text
[0, 1/0], [-1/0, -1/1], [-1/1, -1/2], [-1/2, 0/1].
```

In this codebase, finite breakpoints sort first and `infty` sorts last, so
the fixture partition is:

```text
-1, -1/2, 0, infty.
```

The pieces in code are therefore ordered as:

```text
[3 1; -1 0], [1 0; 1 1], [1 0; 0 1], [1 -1; 0 1].
```

The final piece is the cyclic wrap interval from `infty` to `-1`.

## Tests

The fixture tests validate the map, check its image partition, compare stored
projective pieces with the displayed source matrices modulo center, and test
breakpoint/sample values.
