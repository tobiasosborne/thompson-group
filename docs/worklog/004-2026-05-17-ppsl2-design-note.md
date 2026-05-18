# 004 - 2026-05-17 - PPSL2 Design Note

## Context

Claimed `thompson-group-pnk.1`, the first child bead for the computational
representation milestone.

## What Changed

- Added `docs/design/001-computational-ppsl2-representation.md`.
- Added `docs/design/README.md`.
- Added computational terms to `GLOSSARY.md`.
- Added computational and number-field guardrail conventions to
  `CONVENTIONS.md`.
- Added `report/03-computational-design.tex` and imported it from
  `report.tex`.

## Main Design Decision

The representation is domain-parametric:

```text
DomainPolicy -> ProjectivePoint -> PSL2Element
             -> CyclicPartition -> PiecewiseProjectiveMap
```

The base `Z` case is one domain instance. Algebraic number fields must supply
their own coefficient, embedding/order, and breakpoint policies.
