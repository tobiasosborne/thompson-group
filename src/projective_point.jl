struct ProjectivePoint{D<:DomainPolicy,X,Y}
    domain::D
    x::X
    y::Y

    function ProjectivePoint(domain::D, x, y) where {D<:DomainPolicy}
        nx, ny = normalize_projective_pair(domain, x, y)
        return new{D,typeof(nx),typeof(ny)}(domain, nx, ny)
    end
end

function ProjectivePoint(domain::DomainPolicy, point::Tuple)
    length(point) == 2 || throw(ArgumentError("expected two projective coordinates"))
    return ProjectivePoint(domain, point[1], point[2])
end

projective_coordinates(point::ProjectivePoint) = (point.x, point.y)

normalized_coordinates(point::ProjectivePoint) =
    normalize_projective_pair(point.domain, point.x, point.y)

function normalize_projective_point(point::ProjectivePoint)
    x, y = normalized_coordinates(point)
    return ProjectivePoint(point.domain, x, y)
end

affine_point(domain::DomainPolicy, value) =
    ProjectivePoint(domain, value, domain_one(domain))

infinity_point(domain::DomainPolicy) =
    ProjectivePoint(domain, domain_one(domain), domain_zero(domain))

function is_infinity(point::ProjectivePoint)
    _x, y = normalized_coordinates(point)
    return exact_equal(point.domain, y, domain_zero(point.domain))
end

function affine_coordinate(point::ProjectivePoint)
    is_infinity(point) && throw(ArgumentError("infinity has no affine coordinate"))
    x, _y = normalized_coordinates(point)
    return x
end

function Base.:(==)(left::ProjectivePoint, right::ProjectivePoint)
    left.domain == right.domain || return false
    return exact_equal(left.domain, left.x * right.y, right.x * left.y)
end

Base.isequal(left::ProjectivePoint, right::ProjectivePoint) = left == right

function Base.hash(point::ProjectivePoint, h::UInt)
    return hash((ProjectivePoint, point.domain, normalized_coordinates(point)), h)
end

function Base.isless(left::ProjectivePoint, right::ProjectivePoint)
    left.domain == right.domain || throw(ArgumentError("points use different domains"))
    return compare_projective_pairs(
        left.domain,
        projective_coordinates(left),
        projective_coordinates(right),
    ) < 0
end

function Base.show(io::IO, point::ProjectivePoint)
    print(io, "ProjectivePoint(")
    show(io, point.domain)
    print(io, ", ")
    if is_infinity(point)
        print(io, "infty")
    else
        show(io, affine_coordinate(point))
    end
    print(io, ")")
end
