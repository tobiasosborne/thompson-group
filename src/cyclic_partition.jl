const ENDPOINT_CONVENTION = :left_closed_right_open

struct CyclicInterval{L<:ProjectivePoint,R<:ProjectivePoint}
    index::Int
    left::L
    right::R
end

struct CyclicPartition{D<:DomainPolicy,B<:Tuple}
    domain::D
    breakpoints::B

    function CyclicPartition(domain::D, breakpoints; reject_duplicates::Bool=true) where {D<:DomainPolicy}
        points = _prepare_partition_points(domain, breakpoints; reject_duplicates)
        isempty(points) && throw(ArgumentError("cyclic partition needs at least one breakpoint"))
        return new{D,typeof(points)}(domain, points)
    end
end

CyclicPartition(domain::DomainPolicy, first, rest...) =
    CyclicPartition(domain, (first, rest...))

function _as_projective_point(domain::DomainPolicy, point::ProjectivePoint)
    domain == point.domain || throw(ArgumentError("point uses a different domain"))
    return point
end

_as_projective_point(domain::DomainPolicy, point::Tuple) =
    ProjectivePoint(domain, point)

_as_projective_point(_domain::DomainPolicy, _point) =
    throw(ArgumentError("expected a ProjectivePoint or coordinate pair"))

function _prepare_partition_points(domain::DomainPolicy, breakpoints; reject_duplicates::Bool)
    points = ProjectivePoint[]
    for point in breakpoints
        p = _as_projective_point(domain, point)
        is_breakpoint(domain, projective_coordinates(p)) ||
            throw(ArgumentError("point is not an admissible breakpoint"))
        push!(points, p)
    end
    sort!(points; lt=isless)

    unique_points = ProjectivePoint[]
    for point in points
        if !isempty(unique_points) && point == unique_points[end]
            reject_duplicates && throw(ArgumentError("duplicate breakpoint"))
        else
            push!(unique_points, point)
        end
    end
    return Tuple(unique_points)
end

cyclic_breakpoints(partition::CyclicPartition) = partition.breakpoints

Base.length(partition::CyclicPartition) = length(partition.breakpoints)

function Base.iterate(partition::CyclicPartition, state::Int=1)
    state > length(partition) && return nothing
    return (partition.breakpoints[state], state + 1)
end

function Base.:(==)(left::CyclicPartition, right::CyclicPartition)
    left.domain == right.domain || return false
    return left.breakpoints == right.breakpoints
end

Base.isequal(left::CyclicPartition, right::CyclicPartition) = left == right

function Base.hash(partition::CyclicPartition, h::UInt)
    return hash((CyclicPartition, partition.domain, partition.breakpoints), h)
end

function cyclic_intervals(partition::CyclicPartition)
    points = partition.breakpoints
    n = length(points)
    return ntuple(i -> CyclicInterval(i, points[i], points[i == n ? 1 : i + 1]), n)
end

interval_endpoints(interval::CyclicInterval) = (interval.left, interval.right)

endpoint_convention(_partition::CyclicPartition) = ENDPOINT_CONVENTION

is_wrap_interval(partition::CyclicPartition, interval::CyclicInterval) =
    interval.index == length(partition)

function interval_index(partition::CyclicPartition, point)
    p = _as_projective_point(partition.domain, point)
    points = partition.breakpoints
    for (index, breakpoint) in pairs(points)
        p == breakpoint && return index
    end

    first_greater = findfirst(breakpoint -> isless(p, breakpoint), points)
    first_greater === nothing && return length(points)
    first_greater == 1 && return length(points)
    return first_greater - 1
end

function refine_partition(partition::CyclicPartition, additions)
    points = ProjectivePoint[]
    append!(points, partition.breakpoints)
    for point in additions
        push!(points, _as_projective_point(partition.domain, point))
    end
    return CyclicPartition(partition.domain, points; reject_duplicates=false)
end

refine_partition(partition::CyclicPartition, first, rest...) =
    refine_partition(partition, (first, rest...))

function Base.show(io::IO, partition::CyclicPartition)
    print(io, "CyclicPartition(")
    show(io, partition.domain)
    print(io, ", ")
    show(io, partition.breakpoints)
    print(io, ")")
end
