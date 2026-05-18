struct Qsqrt5Backend end

struct Qsqrt5Integer
    a::BigInt
    b::BigInt
end

struct Qsqrt5Element
    a::Rational{BigInt}
    b::Rational{BigInt}
end

zsqrt5(a::Integer, b::Integer=0) = Qsqrt5Integer(BigInt(a), BigInt(b))

function _q_sqrt5_big_rational(x)
    x isa Integer && return BigInt(x) // BigInt(1)
    x isa Rational && return BigInt(numerator(x)) // BigInt(denominator(x))
    throw(ArgumentError("expected integer or rational scalar"))
end

qsqrt5(a, b=0) = Qsqrt5Element(_q_sqrt5_big_rational(a), _q_sqrt5_big_rational(b))

function _q_sqrt5_integer(x)
    x isa Qsqrt5Integer && return x
    x isa Integer && return zsqrt5(x)
    throw(ArgumentError("expected Z[phi] coefficient"))
end

function _q_sqrt5_element(x)
    x isa Qsqrt5Element && return x
    x isa Qsqrt5Integer && return Qsqrt5Element(x.a // BigInt(1), x.b // BigInt(1))
    (x isa Integer || x isa Rational) && return qsqrt5(x)
    throw(ArgumentError("expected Qsqrt5 coordinate"))
end

function _q_sqrt5_matrix(matrix)
    length(matrix) == 4 || throw(ArgumentError("expected four matrix entries"))
    return map(_q_sqrt5_integer, Tuple(matrix))
end

Base.zero(::Type{Qsqrt5Integer}) = zsqrt5(0)
Base.one(::Type{Qsqrt5Integer}) = zsqrt5(1)
Base.zero(::Type{Qsqrt5Element}) = qsqrt5(0)
Base.one(::Type{Qsqrt5Element}) = qsqrt5(1)

Base.iszero(x::Qsqrt5Integer) = iszero(x.a) && iszero(x.b)
Base.iszero(x::Qsqrt5Element) = iszero(x.a) && iszero(x.b)

Base.:(==)(left::Qsqrt5Integer, right::Qsqrt5Integer) =
    left.a == right.a && left.b == right.b
Base.:(==)(left::Qsqrt5Element, right::Qsqrt5Element) =
    left.a == right.a && left.b == right.b

Base.:-(x::Qsqrt5Integer) = Qsqrt5Integer(-x.a, -x.b)
Base.:-(x::Qsqrt5Element) = Qsqrt5Element(-x.a, -x.b)

Base.:+(left::Qsqrt5Integer, right::Qsqrt5Integer) =
    Qsqrt5Integer(left.a + right.a, left.b + right.b)

Base.:-(left::Qsqrt5Integer, right::Qsqrt5Integer) = left + (-right)

function Base.:*(left::Qsqrt5Integer, right::Qsqrt5Integer)
    return Qsqrt5Integer(
        left.a * right.a + left.b * right.b,
        left.a * right.b + left.b * right.a + left.b * right.b,
    )
end

Base.:+(left::Qsqrt5Element, right::Qsqrt5Element) =
    Qsqrt5Element(left.a + right.a, left.b + right.b)

Base.:-(left::Qsqrt5Element, right::Qsqrt5Element) = left + (-right)

function Base.:*(left::Qsqrt5Element, right::Qsqrt5Element)
    return Qsqrt5Element(
        left.a * right.a + left.b * right.b,
        left.a * right.b + left.b * right.a + left.b * right.b,
    )
end

Base.:+(left::Qsqrt5Element, right::Qsqrt5Integer) =
    left + _q_sqrt5_element(right)
Base.:+(left::Qsqrt5Integer, right::Qsqrt5Element) =
    _q_sqrt5_element(left) + right
Base.:-(left::Qsqrt5Element, right::Qsqrt5Integer) =
    left - _q_sqrt5_element(right)
Base.:-(left::Qsqrt5Integer, right::Qsqrt5Element) =
    _q_sqrt5_element(left) - right
Base.:*(left::Qsqrt5Element, right::Qsqrt5Integer) =
    left * _q_sqrt5_element(right)
Base.:*(left::Qsqrt5Integer, right::Qsqrt5Element) =
    _q_sqrt5_element(left) * right

function Base.inv(x::Qsqrt5Element)
    norm = x.a * x.a + x.a * x.b - x.b * x.b
    iszero(norm) && throw(ArgumentError("zero has no inverse"))
    return Qsqrt5Element((x.a + x.b) / norm, -x.b / norm)
end

Base.inv(x::Qsqrt5Integer) = inv(_q_sqrt5_element(x))

Base.:(==)(left::Qsqrt5Element, right::Qsqrt5Integer) =
    left == _q_sqrt5_element(right)
Base.:(==)(left::Qsqrt5Integer, right::Qsqrt5Element) =
    _q_sqrt5_element(left) == right
Base.isequal(left::Qsqrt5Integer, right::Qsqrt5Integer) = left == right
Base.isequal(left::Qsqrt5Element, right::Qsqrt5Element) = left == right
Base.isequal(left::Qsqrt5Element, right::Qsqrt5Integer) = left == right
Base.isequal(left::Qsqrt5Integer, right::Qsqrt5Element) = left == right

Base.hash(x::Qsqrt5Integer, h::UInt) =
    hash((Qsqrt5Element, x.a // BigInt(1), x.b // BigInt(1)), h)
Base.hash(x::Qsqrt5Element, h::UInt) =
    hash((Qsqrt5Element, x.a, x.b), h)

coefficient_type(::NumberFieldDomain{Qsqrt5Backend}) = Qsqrt5Integer

fraction_type(::NumberFieldDomain{Qsqrt5Backend}) = Qsqrt5Element

domain_zero(::NumberFieldDomain{Qsqrt5Backend}) = zsqrt5(0)

domain_one(::NumberFieldDomain{Qsqrt5Backend}) = zsqrt5(1)

function exact_equal(::NumberFieldDomain{Qsqrt5Backend}, left, right)
    return _q_sqrt5_element(left) == _q_sqrt5_element(right)
end

function det2(::NumberFieldDomain{Qsqrt5Backend}, matrix)
    a, b, c, d = _q_sqrt5_matrix(matrix)
    return a * d - b * c
end

function inverse2(domain::NumberFieldDomain{Qsqrt5Backend}, matrix)
    a, b, c, d = _q_sqrt5_matrix(matrix)
    det2(domain, matrix) == domain_one(domain) ||
        throw(ArgumentError("determinant must be one"))
    return (d, -b, -c, a)
end

_center_negative(x::Qsqrt5Integer) = x.a < 0 || (x.a == 0 && x.b < 0)

function normalize_psl2_matrix(domain::NumberFieldDomain{Qsqrt5Backend}, matrix)
    entries = _q_sqrt5_matrix(matrix)
    det2(domain, entries) == domain_one(domain) ||
        throw(ArgumentError("determinant must be one"))
    pivot = findfirst(!iszero, entries)
    pivot === nothing && throw(ArgumentError("matrix must be nonzero"))
    return _center_negative(entries[pivot]) ? map(-, entries) : entries
end

function normalize_projective_pair(::NumberFieldDomain{Qsqrt5Backend}, x, y)
    xq = _q_sqrt5_element(x)
    yq = _q_sqrt5_element(y)
    iszero(xq) && iszero(yq) && throw(ArgumentError("zero pair is not projective"))
    iszero(yq) && return (qsqrt5(1), qsqrt5(0))
    return (xq * inv(yq), qsqrt5(1))
end

function center_equivalent(::NumberFieldDomain{Qsqrt5Backend}, left, right)
    left_matrix = _q_sqrt5_matrix(left)
    right_matrix = _q_sqrt5_matrix(right)
    return left_matrix == right_matrix || left_matrix == map(-, right_matrix)
end
