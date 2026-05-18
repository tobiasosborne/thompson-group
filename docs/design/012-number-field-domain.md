# Number-Field Domain Extension Points

Bead: `thompson-group-pnk.14`

## Purpose

`NumberFieldDomain` is an extension stub for algebraic-number-field
experiments. It is intentionally not a mathematical definition of a new
Thompson-like group.

## Structure

A number-field domain carries:

- a backend object for exact algebraic arithmetic;
- an explicit `EmbeddingOrderPolicy`;
- an explicit `BreakpointPolicy`.

No default order, embedding, or breakpoint set is provided.

## Contract

Backend-specific code must still supply the ordinary `DomainPolicy` methods:
coefficient and fraction types, exact equality, determinant and inverse,
projective normalization, center normalization, point order, and breakpoint
membership.

The helper `number_field_extension_contract()` lists these obligations for
tests and documentation.

## Guardrail

Constructing `NumberFieldDomain` without explicit order and breakpoint
policies is rejected. The generic `DomainPolicy` methods still throw
`DomainInterfaceError` until a concrete backend implements them.
