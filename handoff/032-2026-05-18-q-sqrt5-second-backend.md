# 2026-05-18 Qsqrt5 Second Backend Handoff

Bead: `thompson-group-6gp.4`.

## Completed

Added a second exact quadratic-field backend for `Q(sqrt(5))` using the
ring-of-integers basis `1, phi`, where `phi = (1 + sqrt(5))/2`.

Key formulas implemented:

```text
phi^2 = phi + 1
(a,b)(c,d) = (a*c + b*d, a*d + b*c + b*d)
conj(a,b) = (a+b, -b)
norm(a,b) = a^2 + a*b - b^2
```

`PositiveSqrt5Order` compares signs exactly via
`2(a + b*phi) = (2a + b) + b*sqrt5`. `ExplicitQsqrt5Breakpoints` is only a
finite caller-supplied whitelist.

Parent review removed accidental coupling to private `Qsqrt2` helpers, so the
backend now owns its scalar coercion and rational-sign helper locally.

## Source

Source gate `S`: Milne's archived PDF is registered in
`references/manifest/SOURCES.md`; the relevant basis fact is Milne Example
2.41 for square-free `m congruent 1 mod 4`. The local report trail is
`report/26-algebraic-number-ground-truth-ok.tex` and
`report/29-q-sqrt5-second-backend.tex`.

## Validation Gates

- `S`: local Milne source and report citation present.
- `D`: Qsqrt5 terms and policies recorded in glossary/design/conventions.
- `M`: arithmetic formulas are checked local derivations from
  `phi^2 = phi + 1`.
- `C`: focused arithmetic, PSL2, order, and breakpoint tests added.
- `B`: `scripts/check_all.sh` passed after the glossary index was trimmed
  under the line-count gate, and passed again after the helper-decoupling
  review edit.
- `R`: no independent review; this remains a core backend addition needing
  user/project review before being treated as settled research infrastructure.

## Residual Assumptions

The backend tests the generic exact PSL2 action contract. It does not claim a
canonical breakpoint set, circle topology, Thompson-like group, or theorem
about `PPSL(2,O_K)`.
