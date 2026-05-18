struct Qsqrt2Backend end

struct Qsqrt2Integer
    a::BigInt
    b::BigInt
end

struct Qsqrt2Element
    a::Rational{BigInt}
    b::Rational{BigInt}
end

zsqrt2(a::Integer, b::Integer=0) = Qsqrt2Integer(BigInt(a), BigInt(b))

function _big_rational(x)
    x isa Integer && return BigInt(x) // BigInt(1)
    x isa Rational && return BigInt(numerator(x)) // BigInt(denominator(x))
    throw(ArgumentError("expected integer or rational scalar"))
end

qsqrt2(a, b=0) = Qsqrt2Element(_big_rational(a), _big_rational(b))

function _q_sqrt2_integer(x)
    x isa Qsqrt2Integer && return x
    x isa Integer && return zsqrt2(x)
    throw(ArgumentError("expected Zsqrt2 coefficient"))
end

function _q_sqrt2_element(x)
    x isa Qsqrt2Element && return x
    x isa Qsqrt2Integer && return Qsqrt2Element(x.a // BigInt(1), x.b // BigInt(1))
    (x isa Integer || x isa Rational) && return qsqrt2(x)
    throw(ArgumentError("expected Qsqrt2 coordinate"))
end

function _q_sqrt2_matrix(matrix)
    length(matrix) == 4 || throw(ArgumentError("expected four matrix entries"))
    return map(_q_sqrt2_integer, Tuple(matrix))
end

Base.zero(::Type{Qsqrt2Integer}) = zsqrt2(0)
Base.one(::Type{Qsqrt2Integer}) = zsqrt2(1)
Base.zero(::Type{Qsqrt2Element}) = qsqrt2(0)
Base.one(::Type{Qsqrt2Element}) = qsqrt2(1)

Base.iszero(x::Qsqrt2Integer) = iszero(x.a) && iszero(x.b)
Base.iszero(x::Qsqrt2Element) = iszero(x.a) && iszero(x.b)

Base.:(==)(left::Qsqrt2Integer, right::Qsqrt2Integer) =
    left.a == right.a && left.b == right.b
Base.:(==)(left::Qsqrt2Element, right::Qsqrt2Element) =
    left.a == right.a && left.b == right.b

Base.:-(x::Qsqrt2Integer) = Qsqrt2Integer(-x.a, -x.b)
Base.:-(x::Qsqrt2Element) = Qsqrt2Element(-x.a, -x.b)

Base.:+(left::Qsqrt2Integer, right::Qsqrt2Integer) =
    Qsqrt2Integer(left.a + right.a, left.b + right.b)

Base.:-(left::Qsqrt2Integer, right::Qsqrt2Integer) = left + (-right)

function Base.:*(left::Qsqrt2Integer, right::Qsqrt2Integer)
    return Qsqrt2Integer(
        left.a * right.a + 2 * left.b * right.b,
        left.a * right.b + left.b * right.a,
    )
end

Base.:+(left::Qsqrt2Element, right::Qsqrt2Element) =
    Qsqrt2Element(left.a + right.a, left.b + right.b)

Base.:-(left::Qsqrt2Element, right::Qsqrt2Element) = left + (-right)

function Base.:*(left::Qsqrt2Element, right::Qsqrt2Element)
    return Qsqrt2Element(
        left.a * right.a + 2 * left.b * right.b,
        left.a * right.b + left.b * right.a,
    )
end

Base.:+(left::Qsqrt2Element, right::Qsqrt2Integer) =
    left + _q_sqrt2_element(right)
Base.:+(left::Qsqrt2Integer, right::Qsqrt2Element) =
    _q_sqrt2_element(left) + right
Base.:-(left::Qsqrt2Element, right::Qsqrt2Integer) =
    left - _q_sqrt2_element(right)
Base.:-(left::Qsqrt2Integer, right::Qsqrt2Element) =
    _q_sqrt2_element(left) - right
Base.:*(left::Qsqrt2Element, right::Qsqrt2Integer) =
    left * _q_sqrt2_element(right)
Base.:*(left::Qsqrt2Integer, right::Qsqrt2Element) =
    _q_sqrt2_element(left) * right

function Base.inv(x::Qsqrt2Element)
    norm = x.a * x.a - 2 * x.b * x.b
    iszero(norm) && throw(ArgumentError("zero has no inverse"))
    return Qsqrt2Element(x.a / norm, -x.b / norm)
end

Base.inv(x::Qsqrt2Integer) = inv(_q_sqrt2_element(x))

Base.:(==)(left::Qsqrt2Element, right::Qsqrt2Integer) =
    left == _q_sqrt2_element(right)
Base.:(==)(left::Qsqrt2Integer, right::Qsqrt2Element) =
    _q_sqrt2_element(left) == right
Base.isequal(left::Qsqrt2Integer, right::Qsqrt2Integer) = left == right
Base.isequal(left::Qsqrt2Element, right::Qsqrt2Element) = left == right
Base.isequal(left::Qsqrt2Element, right::Qsqrt2Integer) = left == right
Base.isequal(left::Qsqrt2Integer, right::Qsqrt2Element) = left == right

Base.hash(x::Qsqrt2Integer, h::UInt) =
    hash((Qsqrt2Element, x.a // BigInt(1), x.b // BigInt(1)), h)
Base.hash(x::Qsqrt2Element, h::UInt) =
    hash((Qsqrt2Element, x.a, x.b), h)

coefficient_type(::NumberFieldDomain{Qsqrt2Backend}) = Qsqrt2Integer

fraction_type(::NumberFieldDomain{Qsqrt2Backend}) = Qsqrt2Element

domain_zero(::NumberFieldDomain{Qsqrt2Backend}) = zsqrt2(0)

domain_one(::NumberFieldDomain{Qsqrt2Backend}) = zsqrt2(1)

function exact_equal(::NumberFieldDomain{Qsqrt2Backend}, left, right)
    return _q_sqrt2_element(left) == _q_sqrt2_element(right)
end

function det2(::NumberFieldDomain{Qsqrt2Backend}, matrix)
    a, b, c, d = _q_sqrt2_matrix(matrix)
    return a * d - b * c
end

function inverse2(domain::NumberFieldDomain{Qsqrt2Backend}, matrix)
    a, b, c, d = _q_sqrt2_matrix(matrix)
    det2(domain, matrix) == domain_one(domain) ||
        throw(ArgumentError("determinant must be one"))
    return (d, -b, -c, a)
end

_center_negative(x::Qsqrt2Integer) = x.a < 0 || (x.a == 0 && x.b < 0)

function normalize_psl2_matrix(domain::NumberFieldDomain{Qsqrt2Backend}, matrix)
    entries = _q_sqrt2_matrix(matrix)
    det2(domain, entries) == domain_one(domain) ||
        throw(ArgumentError("determinant must be one"))
    pivot = findfirst(!iszero, entries)
    pivot === nothing && throw(ArgumentError("matrix must be nonzero"))
    return _center_negative(entries[pivot]) ? map(-, entries) : entries
end

function normalize_projective_pair(::NumberFieldDomain{Qsqrt2Backend}, x, y)
    xq = _q_sqrt2_element(x)
    yq = _q_sqrt2_element(y)
    iszero(xq) && iszero(yq) && throw(ArgumentError("zero pair is not projective"))
    iszero(yq) && return (qsqrt2(1), qsqrt2(0))
    return (xq * inv(yq), qsqrt2(1))
end

function center_equivalent(::NumberFieldDomain{Qsqrt2Backend}, left, right)
    left_matrix = _q_sqrt2_matrix(left)
    right_matrix = _q_sqrt2_matrix(right)
    return left_matrix == right_matrix || left_matrix == map(-, right_matrix)
end
