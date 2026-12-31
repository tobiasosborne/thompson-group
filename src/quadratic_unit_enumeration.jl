# Finite enumerations over positive units.  This file is included into the
# module `QuadraticUnitPolygons` (see `src/quadratic_unit_polygons.jl`).
#
# Mathematical purpose: sample the rooted unit-mediant polygons of
# `notes/008-unimodular-subdivision-derivations.md` and search for the short
# positive-unit relations `1 = sum of k positive units` used there.
#
# Invariant: both routines enumerate exactly the stated finite family; they
# prove nothing about polygons or relations outside it.
# Bead: `thompson-group-1m8`.

"""
    rooted_unit_polygons(e, n; exponents)

Column lists of all polygons with `n` vertices obtained from the root edge
`(0, infty)` by inserting unit mediants `e^j u + v`, `j in exponents`, between
consecutive columns `u, v`.  Every such polygon is triangulated by
construction, so it has at least one unimodular triangulation.
"""
function rooted_unit_polygons(e::QuadInt{D}, n::Integer; exponents = -1:1) where {D}
    Q = QuadInt{D}
    level = Set([[(qzero(Q), qone(Q)), (qone(Q), qzero(Q))]])
    powers = [unit_power(e, j) for j in exponents]
    for _ in 3:n
        next = Set{eltype(level)}()
        for V in level, i in 1:length(V)-1, p in powers
            mediant = (p * V[i][1] + V[i+1][1], p * V[i][2] + V[i+1][2])
            push!(next, vcat(V[1:i], [mediant], V[i+1:end]))
        end
        level = next
    end
    return collect(level)
end

"""
    least_positive_unit_relation(e; kmax, emax)

Least `k >= 2` such that `1` is a sum of `k` units `e^-j`, `1 <= j <= emax`,
or `nothing` if no such sum exists with `k <= kmax`.
"""
function least_positive_unit_relation(e::QuadInt{D}; kmax = 6, emax = 8) where {D}
    powers = [unit_power(e, -j) for j in 1:emax]
    target = qone(QuadInt{D})
    function search(total, first, left)
        left == 0 && return total == target
        return any(search(total + powers[j], j, left - 1) for j in first:emax)
    end
    for k in 2:kmax
        search(qzero(QuadInt{D}), 1, k) && return k
    end
    return nothing
end
