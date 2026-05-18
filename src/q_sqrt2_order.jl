struct PositiveSqrt2Order <: EmbeddingOrderPolicy end

_rational_sign(x) = iszero(x) ? 0 : (x > 0 ? 1 : -1)

function _positive_sqrt2_sign(x)
    q = _q_sqrt2_element(x)
    iszero(q) && return 0
    a_sign = _rational_sign(q.a)
    b_sign = _rational_sign(q.b)
    iszero(q.b) && return a_sign
    iszero(q.a) && return b_sign
    a_sign == b_sign && return a_sign

    squared_compare = cmp(q.a * q.a, 2 * q.b * q.b)
    squared_compare == 0 && return 0
    return squared_compare > 0 ? a_sign : b_sign
end

function compare_projective_pairs(
    domain::NumberFieldDomain{Qsqrt2Backend,PositiveSqrt2Order},
    left,
    right,
)
    l = normalize_projective_pair(domain, left...)
    r = normalize_projective_pair(domain, right...)
    iszero(l[2]) && iszero(r[2]) && return 0
    iszero(l[2]) && return 1
    iszero(r[2]) && return -1
    return _positive_sqrt2_sign(l[1] - r[1])
end
