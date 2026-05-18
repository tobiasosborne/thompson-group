struct ExplicitQsqrt2Breakpoints{P<:Tuple} <: BreakpointPolicy
    points::P
end

explicit_qsqrt2_breakpoints(policy::ExplicitQsqrt2Breakpoints) = policy.points

qsqrt2_breakpoint_policy(points) = ExplicitQsqrt2Breakpoints(points)

function qsqrt2_breakpoint_policy(::NumberFieldDomain{Qsqrt2Backend}, points)
    return ExplicitQsqrt2Breakpoints(points)
end

function ExplicitQsqrt2Breakpoints(points)
    normalized = _unique_qsqrt2_breakpoints(
        Tuple(_normalize_qsqrt2_breakpoint(point) for point in points),
    )
    return ExplicitQsqrt2Breakpoints{typeof(normalized)}(normalized)
end

function _q_sqrt2_point_coordinates(point::ProjectivePoint)
    point.domain isa NumberFieldDomain{Qsqrt2Backend} ||
        throw(ArgumentError("expected a Qsqrt2 projective point"))
    return projective_coordinates(point)
end

function _q_sqrt2_point_coordinates(point::Tuple)
    length(point) == 2 || throw(ArgumentError("expected two projective coordinates"))
    return (point[1], point[2])
end

_q_sqrt2_point_coordinates(_point) =
    throw(ArgumentError("expected a ProjectivePoint or coordinate pair"))

function _normalize_qsqrt2_breakpoint(point)
    x, y = _q_sqrt2_point_coordinates(point)
    xq = _q_sqrt2_element(x)
    yq = _q_sqrt2_element(y)
    iszero(xq) && iszero(yq) && throw(ArgumentError("zero pair is not projective"))
    iszero(yq) && return (qsqrt2(1), qsqrt2(0))
    return (xq * inv(yq), qsqrt2(1))
end

function _unique_qsqrt2_breakpoints(points)
    unique_points = Tuple{Qsqrt2Element,Qsqrt2Element}[]
    for point in points
        any(allowed -> allowed == point, unique_points) || push!(unique_points, point)
    end
    return Tuple(unique_points)
end

function is_breakpoint(
    domain::NumberFieldDomain{Qsqrt2Backend,PositiveSqrt2Order,P},
    point,
) where {P<:ExplicitQsqrt2Breakpoints}
    normalized = try
        _normalize_qsqrt2_breakpoint(point)
    catch err
        err isa ArgumentError || rethrow()
        return false
    end
    allowed_points = explicit_qsqrt2_breakpoints(breakpoint_policy(domain))
    return any(allowed -> allowed == normalized, allowed_points)
end
