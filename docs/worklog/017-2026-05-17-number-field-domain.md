# 2026-05-17 Number-Field Domain Stub

Bead: `thompson-group-pnk.14`

## Work Done

- Added `src/number_field_domain.jl`.
- Added `test/number_field_domain_test.jl`.
- Added `NumberFieldDomain`, `EmbeddingOrderPolicy`, and `BreakpointPolicy`.
- Added design, report, and handoff shards.

## Design Decisions

- No default embedding, order, or breakpoint set.
- The stub carries backend and policies but inherits throwing domain methods.
- Backend-specific code must implement the full `DomainPolicy` contract.

## Validation

- `scripts/check_all.sh` passed.
- Julia tests included the `NumberFieldDomain` extension-point tests.
