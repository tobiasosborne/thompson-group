struct PositiveSqrt5Order <: EmbeddingOrderPolicy end

_q_sqrt5_rational_sign(x) = iszero(x) ? 0 : (x > 0 ? 1 : -1)

function _positive_sqrt5_sign(x)
    q = _q_sqrt5_element(x)
    iszero(q) && return 0
    a = 2 * q.a + q.b
    b = q.b
    a_sign = _q_sqrt5_rational_sign(a)
    b_sign = _q_sqrt5_rational_sign(b)
    iszero(b) && return a_sign
    iszero(a) && return b_sign
    a_sign == b_sign && return a_sign

    squared_compare = cmp(a * a, 5 * b * b)
    squared_compare == 0 && return 0
    return squared_compare > 0 ? a_sign : b_sign
end

function compare_projective_pairs(
    domain::NumberFieldDomain{Qsqrt5Backend,PositiveSqrt5Order},
    left,
    right,
)
    l = normalize_projective_pair(domain, left...)
    r = normalize_projective_pair(domain, right...)
    iszero(l[2]) && iszero(r[2]) && return 0
    iszero(l[2]) && return 1
    iszero(r[2]) && return -1
    return _positive_sqrt5_sign(l[1] - r[1])
end
