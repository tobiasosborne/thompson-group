struct ExplicitQsqrt5Breakpoints{P<:Tuple} <: BreakpointPolicy
    points::P
end

explicit_qsqrt5_breakpoints(policy::ExplicitQsqrt5Breakpoints) = policy.points

qsqrt5_breakpoint_policy(points) = ExplicitQsqrt5Breakpoints(points)

function qsqrt5_breakpoint_policy(::NumberFieldDomain{Qsqrt5Backend}, points)
    return ExplicitQsqrt5Breakpoints(points)
end

function ExplicitQsqrt5Breakpoints(points)
    normalized = _unique_qsqrt5_breakpoints(
        Tuple(_normalize_qsqrt5_breakpoint(point) for point in points),
    )
    return ExplicitQsqrt5Breakpoints{typeof(normalized)}(normalized)
end

function _q_sqrt5_point_coordinates(point::ProjectivePoint)
    point.domain isa NumberFieldDomain{Qsqrt5Backend} ||
        throw(ArgumentError("expected a Qsqrt5 projective point"))
    return projective_coordinates(point)
end

function _q_sqrt5_point_coordinates(point::Tuple)
    length(point) == 2 || throw(ArgumentError("expected two projective coordinates"))
    return (point[1], point[2])
end

_q_sqrt5_point_coordinates(_point) =
    throw(ArgumentError("expected a ProjectivePoint or coordinate pair"))

function _normalize_qsqrt5_breakpoint(point)
    x, y = _q_sqrt5_point_coordinates(point)
    xq = _q_sqrt5_element(x)
    yq = _q_sqrt5_element(y)
    iszero(xq) && iszero(yq) && throw(ArgumentError("zero pair is not projective"))
    iszero(yq) && return (qsqrt5(1), qsqrt5(0))
    return (xq * inv(yq), qsqrt5(1))
end

function _unique_qsqrt5_breakpoints(points)
    unique_points = Tuple{Qsqrt5Element,Qsqrt5Element}[]
    for point in points
        any(allowed -> allowed == point, unique_points) || push!(unique_points, point)
    end
    return Tuple(unique_points)
end

function is_breakpoint(
    domain::NumberFieldDomain{Qsqrt5Backend,PositiveSqrt5Order,P},
    point,
) where {P<:ExplicitQsqrt5Breakpoints}
    normalized = try
        _normalize_qsqrt5_breakpoint(point)
    catch err
        err isa ArgumentError || rethrow()
        return false
    end
    allowed_points = explicit_qsqrt5_breakpoints(breakpoint_policy(domain))
    return any(allowed -> allowed == normalized, allowed_points)
end
