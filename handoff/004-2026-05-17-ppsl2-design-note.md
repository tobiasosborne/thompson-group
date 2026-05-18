# 004 - 2026-05-17 - PPSL2 Design Note Handoff

## Landed

- `thompson-group-pnk.1` design note is written.
- Report shard `03-computational-design.tex` records the durable findings.
- Glossary and conventions now define the design vocabulary.

## Design Summary

The core API should be parametric over a domain policy. The `Z` case supplies
integer/rational arithmetic and the `PZ` breakpoint policy. Number-field
experiments must explicitly choose coefficient, embedding/order, and
breakpoint policies.

## Next

Continue with `thompson-group-pnk.2` or `thompson-group-pnk.3`, depending on
whether we want to finish vocabulary/conventions or begin the Julia scaffold.
