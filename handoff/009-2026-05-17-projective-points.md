# Handoff: Projective Points

Bead: `thompson-group-pnk.6`

`ProjectivePoint` now exists above the domain layer.  It stores normalized
homogeneous coordinates, tests equality by cross multiplication, exposes
affine and infinity constructors, and delegates ordering to the domain.

Next natural bead: `thompson-group-pnk.7`, `PSL2Element`.
