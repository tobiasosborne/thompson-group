# Handoff: Numerical Display Layer

Bead: `thompson-group-pnk.13`

The numerical layer now converts exact projective points, matrices,
partitions, and piecewise maps into display data through an explicit embedding.
It is intentionally non-authoritative: exact constructors and domain methods
still decide equality, continuity, order, and breakpoint membership.

Next natural step: close parent bead `thompson-group-pnk` if all children pass
validation.
