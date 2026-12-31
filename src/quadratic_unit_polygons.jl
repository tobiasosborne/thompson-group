"""
    QuadraticUnitPolygons

Exact finite certificates for unimodular polygons over the maximal order of a
real quadratic field `Q(sqrt D)`, in the embedding with `sqrt D > 0`.

Mathematical purpose: `notes/008-unimodular-subdivision-derivations.md`
defines unimodular edges, polygons, triangulations, and unit mediants and
derives the fan lemma.  This module decides finite instances only: unit
membership of determinants, cyclic order of a list of cusps, and the complete
list of unimodular triangulations of a given polygon.

Terms: `docs/glossary/004-unimodular-subdivision.md`.  Conventions:
`CONVENTIONS.md`, section "Unimodular Polygons".  Integral basis: Milne,
`references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`, Example 2.41.
Design note: `docs/design/020-quadratic-unit-polygons.md`.
Bead: `thompson-group-1m8`.

Invariant: every predicate is decided in overflow-checked `Int128`
arithmetic.  No floating-point value decides a sign, an order, or a unit.
"""
module QuadraticUnitPolygons

using Base.Checked: checked_add, checked_sub, checked_mul

export QuadInt, qzero, qone, basis_trace, basis_product, qconj, qnorm, qsign
export is_unit, fundamental_unit, unit_power, column_det, is_unimodular_pair
export same_cusp, orientation, is_cyclically_ordered, has_unimodular_sides
export unimodular_triangulations, rooted_unit_polygons
export least_positive_unit_relation
export dominates_conjugate, canonical_associate, positive_generators
export is_coprime_pair, euclid_reachability

"""
    QuadInt{D}(a, b)

The algebraic integer `a + b*w` of `Q(sqrt D)`, `D > 1` squarefree, where
`w = sqrt D` if `D` is 2 or 3 mod 4 and `w = (1 + sqrt D)/2` if `D` is 1 mod
4.  In both cases `w^2 = s*w + m` with `s = basis_trace` and
`m = basis_product`.
"""
struct QuadInt{D}
    a::Int128
    b::Int128
end

basis_trace(::Type{QuadInt{D}}) where {D} = mod(D, 4) == 1 ? 1 : 0
basis_product(::Type{QuadInt{D}}) where {D} = mod(D, 4) == 1 ? div(D - 1, 4) : D
qzero(::Type{QuadInt{D}}) where {D} = QuadInt{D}(0, 0)
qone(::Type{QuadInt{D}}) where {D} = QuadInt{D}(1, 0)

Base.:+(x::QuadInt{D}, y::QuadInt{D}) where {D} =
    QuadInt{D}(checked_add(x.a, y.a), checked_add(x.b, y.b))
Base.:-(x::QuadInt{D}, y::QuadInt{D}) where {D} =
    QuadInt{D}(checked_sub(x.a, y.a), checked_sub(x.b, y.b))
Base.:-(x::QuadInt{D}) where {D} = QuadInt{D}(-x.a, -x.b)

# (a + b w)(c + d w) = (ac + m bd) + (ad + bc + s bd) w, using w^2 = s w + m.
function Base.:*(x::QuadInt{D}, y::QuadInt{D}) where {D}
    s = basis_trace(QuadInt{D}); m = basis_product(QuadInt{D})
    bd = checked_mul(x.b, y.b)
    first = checked_add(checked_mul(x.a, y.a), checked_mul(m, bd))
    cross = checked_add(checked_mul(x.a, y.b), checked_mul(x.b, y.a))
    return QuadInt{D}(first, checked_add(cross, checked_mul(s, bd)))
end

"Galois conjugate: `w' = s - w`, so `(a + b w)' = (a + s b) - b w`."
qconj(x::QuadInt{D}) where {D} =
    QuadInt{D}(checked_add(x.a, checked_mul(basis_trace(QuadInt{D}), x.b)), -x.b)

"Field norm `x * x' = a^2 + s a b - m b^2`, an ordinary integer."
qnorm(x::QuadInt{D}) where {D} = (x * qconj(x)).a

is_unit(x::QuadInt) = abs(qnorm(x)) == 1

"""
    qsign(x)

Exact sign of `x` in the embedding `sqrt D > 0`.  Writes `2x = A + B sqrt D`
with integers `A`, `B` and compares `A^2` with `D B^2` when the signs differ.
"""
function qsign(x::QuadInt{D}) where {D}
    s = basis_trace(QuadInt{D})
    A = checked_add(checked_mul(2, x.a), checked_mul(s, x.b))
    B = s == 1 ? x.b : checked_mul(2, x.b)
    (A >= 0 && B >= 0) && return (A == 0 && B == 0) ? 0 : 1
    (A <= 0 && B <= 0) && return -1
    return checked_mul(A, A) > checked_mul(D, checked_mul(B, B)) ? sign(A) : sign(B)
end

"""
    fundamental_unit(QuadInt{D})

The least unit `> 1`.  For a unit `x = a + b w > 1` one has `|x'| < 1`, hence
`b > 0`, and the `w`-coefficients of `x, x^2, ...` never decrease.  So the
least unit `> 1` occurs at the least `b >= 1` admitting a solution of
`a^2 + s a b - m b^2 = +-1`; ties at that `b` are broken by exact comparison.
"""
function fundamental_unit(::Type{QuadInt{D}}; bmax = 10^6) where {D}
    D > 1 && all(D % (p * p) != 0 for p in 2:isqrt(D)) ||
        throw(ArgumentError("D must be squarefree and > 1"))
    s = basis_trace(QuadInt{D}); m = basis_product(QuadInt{D})
    for b in 1:bmax
        found = QuadInt{D}[]
        for target in (1, -1)
            disc = s * s * b * b + 4 * (m * b * b + target)
            disc >= 0 || continue
            r = isqrt(disc)
            (r * r == disc && iseven(r - s * b)) || continue
            push!(found, QuadInt{D}(div(r - s * b, 2), b))
        end
        isempty(found) && continue
        best = found[1]
        for x in found; qsign(best - x) > 0 && (best = x); end
        (is_unit(best) && qsign(best - qone(QuadInt{D})) > 0) || error("unit search failed")
        return best
    end
    error("no unit found with b <= $bmax")
end

"`e^j` for a unit `e` and any integer `j`; `e^-1 = N(e) e'`."
function unit_power(e::QuadInt{D}, j::Integer) where {D}
    is_unit(e) || throw(ArgumentError("not a unit"))
    base = j >= 0 ? e : QuadInt{D}(qnorm(e), 0) * qconj(e)
    out = qone(QuadInt{D})
    for _ in 1:abs(j); out = out * base; end
    return out
end

# A cusp is represented by a column (p, q); see CONVENTIONS.md.
column_det(u, v) = u[1] * v[2] - u[2] * v[1]
is_unimodular_pair(u, v) = is_unit(column_det(u, v))
same_cusp(u, v) = column_det(u, v) == zero_like(u)
zero_like(u) = qzero(typeof(u[1]))

"""
    orientation(a, b, c)

Sign of `det(a,b) det(b,c) det(c,a)`.  Each column occurs twice, so the sign
does not depend on the chosen lifts.  It is `+1` exactly when `a, b, c` occur
in increasing cyclic order on `RP^1` (check with `0, 1, infty`).
"""
orientation(a, b, c) = qsign(column_det(a, b) * column_det(b, c) * column_det(c, a))

is_cyclically_ordered(V) =
    all(orientation(V[i], V[j], V[k]) > 0 for i in 1:length(V) for j in i+1:length(V) for k in j+1:length(V))

has_unimodular_sides(V) =
    all(is_unimodular_pair(V[i], V[mod1(i + 1, length(V))]) for i in 1:length(V))

"""
    unimodular_triangulations(V)

All triangulations of the convex polygon with cyclically ordered vertex
columns `V` whose diagonals are unimodular pairs.  Each triangulation is the
sorted list of its diagonals `(i, j)`, `i < j`, as indices into `V`.  The
recursion chooses the third vertex of the triangle on the edge `(i, j)`.
"""
function unimodular_triangulations(V)
    n = length(V)
    n >= 3 || throw(ArgumentError("a polygon needs at least three vertices"))
    edge = [i != j && is_unimodular_pair(V[i], V[j]) for i in 1:n, j in 1:n]
    memo = Dict{Tuple{Int,Int},Vector{Vector{Tuple{Int,Int}}}}()
    function triangulate(i, j)
        j == i + 1 && return [Tuple{Int,Int}[]]
        get!(memo, (i, j)) do
            out = Vector{Tuple{Int,Int}}[]
            for k in i+1:j-1
                (edge[i, k] && edge[k, j]) || continue
                for left in triangulate(i, k), right in triangulate(k, j)
                    diagonals = vcat(left, right)
                    k > i + 1 && push!(diagonals, (i, k))
                    k < j - 1 && push!(diagonals, (k, j))
                    push!(out, sort(diagonals))
                end
            end
            out
        end
    end
    return edge[1, n] ? triangulate(1, n) : Vector{Tuple{Int,Int}}[]
end

include("quadratic_unit_enumeration.jl")
include("quadratic_unit_reachability.jl")

end
