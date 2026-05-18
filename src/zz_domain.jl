struct ZZDomain <: DomainPolicy end

const ZZ = ZZDomain()

coefficient_type(::ZZDomain) = BigInt

fraction_type(::ZZDomain) = Rational{BigInt}

domain_zero(::ZZDomain) = BigInt(0)

domain_one(::ZZDomain) = BigInt(1)

function _zz_integer(x)
    x isa Integer && return BigInt(x)
    throw(ArgumentError("expected integer coefficient"))
end

function _zz_fraction(x)
    if x isa Rational
        return BigInt(numerator(x)) // BigInt(denominator(x))
    elseif x isa Integer
        return BigInt(x) // BigInt(1)
    end
    throw(ArgumentError("expected integer or rational coordinate"))
end

function _zz_matrix(matrix)
    length(matrix) == 4 || throw(ArgumentError("expected four matrix entries"))
    return map(_zz_integer, Tuple(matrix))
end

function det2(::ZZDomain, matrix)
    a, b, c, d = _zz_matrix(matrix)
    return a * d - b * c
end

function inverse2(domain::ZZDomain, matrix)
    a, b, c, d = _zz_matrix(matrix)
    det2(domain, matrix) == domain_one(domain) || throw(ArgumentError("determinant must be one"))
    return (d, -b, -c, a)
end

function normalize_psl2_matrix(domain::ZZDomain, matrix)
    entries = _zz_matrix(matrix)
    det2(domain, entries) == domain_one(domain) || throw(ArgumentError("determinant must be one"))
    pivot = findfirst(entry -> entry != 0, entries)
    pivot === nothing && throw(ArgumentError("matrix must be nonzero"))
    return entries[pivot] < 0 ? map(-, entries) : entries
end

function normalize_projective_pair(::_ZZDomain, x, y) where {_ZZDomain <: ZZDomain}
    xq = _zz_fraction(x)
    yq = _zz_fraction(y)
    xq == 0 && yq == 0 && throw(ArgumentError("zero pair is not projective"))
    yq == 0 && return (BigInt(1) // BigInt(1), BigInt(0) // BigInt(1))
    return (xq / yq, BigInt(1) // BigInt(1))
end

function center_equivalent(::ZZDomain, left, right)
    left_matrix = _zz_matrix(left)
    right_matrix = _zz_matrix(right)
    return left_matrix == right_matrix || left_matrix == map(-, right_matrix)
end

function compare_projective_pairs(domain::ZZDomain, left, right)
    l = normalize_projective_pair(domain, left...)
    r = normalize_projective_pair(domain, right...)
    l[2] == 0 && r[2] == 0 && return 0
    l[2] == 0 && return 1
    r[2] == 0 && return -1
    return isless(l[1], r[1]) ? -1 : (l[1] == r[1] ? 0 : 1)
end

function is_breakpoint(domain::ZZDomain, point)
    try
        normalize_projective_pair(domain, point...)
        return true
    catch
        return false
    end
end
