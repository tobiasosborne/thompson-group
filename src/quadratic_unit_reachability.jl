# Unit-subtractive Euclid reachability.  This file is included into the module
# `QuadraticUnitPolygons` (see `src/quadratic_unit_polygons.jl`).
#
# Mathematical purpose: `notes/008-unimodular-subdivision-derivations.md`,
# section "Reachability", shows that a positive primitive cusp `p/q` is a
# vertex of a rooted unit-mediant polygon on `(0, infty)` exactly when the pair
# `(p, q)` can be brought to a pair of units by steps
#     (p, q) -> (p - u q, q)   or   (p, q) -> (p, q - u p),
# with `u` a positive unit and the new entry positive.  Both entries may be
# rescaled independently by positive units without changing reachability.
#
# Invariant: a reported "reached" pair has an explicit finite chain inside the
# searched window.  A pair that is not reached is only unreached within the
# window; unreachability proofs are the invariants in the note, not this code.
# Bead: `thompson-group-1m8`.

"`x >= |x'|` in the embedding `sqrt D > 0`."
dominates_conjugate(x::QuadInt) = qsign(x - qconj(x)) >= 0 && qsign(x + qconj(x)) >= 0

"""
    canonical_associate(x, e)

For `x > 0` and the fundamental unit `e > 1`, the unique associate `y = x e^k`
with `y >= |y'|` and `y / e < |(y / e)'|`.  Multiplying by `e` increases `y`
and decreases `|y'|`, so both loops terminate.
"""
function canonical_associate(x::QuadInt{D}, e::QuadInt{D}) where {D}
    qsign(x) > 0 || throw(ArgumentError("canonical_associate needs x > 0"))
    inverse = unit_power(e, -1)
    while !dominates_conjugate(x); x = x * e; end
    while dominates_conjugate(x * inverse); x = x * inverse; end
    return x
end

"""
    positive_generators(e, bound)

All canonical associates `x > 0` with `|N(x)| <= bound`.  A canonical `x`
satisfies `|x'| <= x < e^2 |x'|`, hence `x^2 < e^2 |N(x)|`, and its
coordinates satisfy `|a|, |b| <= x`; so the box below contains all of them.
"""
function positive_generators(e::QuadInt{D}, bound::Integer) where {D}
    Q = QuadInt{D}
    ceiling = 1
    while qsign(Q(ceiling, 0) - e) <= 0; ceiling += 1; end
    box = ceiling * (isqrt(bound) + 1)
    out = Q[]
    for a in -box:box, b in -box:box
        x = Q(a, b)
        (qsign(x) > 0 && abs(qnorm(x)) <= bound) || continue
        canonical_associate(x, e) == x && push!(out, x)
    end
    return out
end

"""
    is_coprime_pair(p, q)

Whether `p` and `q` generate the unit ideal.  The ideal is the lattice
spanned by `p, p w, q, q w` in the basis `(1, w)`; its index is the gcd of
the 2 by 2 minors of that 4 by 2 integer matrix.
"""
function is_coprime_pair(p::QuadInt{D}, q::QuadInt{D}) where {D}
    w = QuadInt{D}(0, 1)
    rows = (p, p * w, q, q * w)
    minor(x, y) = x.a * y.b - x.b * y.a
    return gcd([minor(rows[i], rows[j]) for i in 1:4 for j in i+1:4]) == 1
end

"""
    euclid_reachability(QuadInt{D}; norm_bound, window, exponents)

Among coprime pairs of canonical positive elements of norm at most
`norm_bound`, count those joined to the unit pair `(1, 1)` by unit-subtractive
steps that stay inside norms at most `window`.  Returns `(reached, total)`.
"""
function euclid_reachability(::Type{QuadInt{D}}; norm_bound = 10, window = 60, exponents = -10:10) where {D}
    Q = QuadInt{D}
    e = fundamental_unit(Q)
    generators = positive_generators(e, window)
    nodes = [(p, q) for p in generators for q in generators if is_coprime_pair(p, q)]
    index = Dict(node => i for (i, node) in enumerate(nodes))
    predecessors = [Int[] for _ in nodes]
    units = [unit_power(e, j) for j in exponents]
    for (source, (p, q)) in enumerate(nodes), u in units
        for (r, target) in ((p - u * q, r -> (r, q)), (q - u * p, r -> (p, r)))
            (qsign(r) > 0 && abs(qnorm(r)) <= window) || continue
            i = get(index, target(canonical_associate(r, e)), 0)
            i > 0 && push!(predecessors[i], source)
        end
    end
    reached = falses(length(nodes))
    goal = index[(qone(Q), qone(Q))]
    reached[goal] = true
    queue = [goal]
    while !isempty(queue)
        for source in predecessors[pop!(queue)]
            reached[source] || (reached[source] = true; push!(queue, source))
        end
    end
    small = [i for (i, (p, q)) in enumerate(nodes) if abs(qnorm(p)) <= norm_bound && abs(qnorm(q)) <= norm_bound]
    return (count(i -> reached[i], small), length(small))
end
