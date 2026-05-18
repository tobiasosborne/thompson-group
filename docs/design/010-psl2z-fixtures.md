# PSL2Z Generator Fixtures

Bead: `thompson-group-pnk.11`

## Purpose

The source-backed fixture functions `psl2z_a()` and `psl2z_b()` encode the
two `PSL_2(Z)` generators used by Fossas:

```text
a = [ 0 -1 ; 1 0 ]
b = [ 0 -1 ; 1 1 ]
```

The local source is
`references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1-19`.

## API

- `PSL2Z_GENERATOR_SOURCE` records the local citation.
- `psl2z_a_matrix()` returns Fossas's displayed integer tuple for `a`.
- `psl2z_b_matrix()` returns Fossas's displayed integer tuple for `b`.
- `psl2z_a()` returns the source-backed generator `a`.
- `psl2z_b()` returns the source-backed generator `b`.
- `psl2z_generators()` returns a named tuple `(a = ..., b = ...)`.

## Tests

The fixture tests verify the source citation string, displayed matrix entries,
center equivalence of stored projective representatives, and the relations
`a^2 = 1` and `b^3 = 1` in the implemented projective convention.
