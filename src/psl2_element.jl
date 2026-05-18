struct PSL2Element{D<:DomainPolicy,M<:Tuple}
    domain::D
    matrix::M

    function PSL2Element(domain::D, matrix) where {D<:DomainPolicy}
        entries = normalize_psl2_matrix(domain, matrix)
        return new{D,typeof(entries)}(domain, entries)
    end
end

PSL2Element(domain::DomainPolicy, a, b, c, d) =
    PSL2Element(domain, (a, b, c, d))

psl2_matrix(element::PSL2Element) = element.matrix

psl2_identity(domain::DomainPolicy) =
    PSL2Element(domain, (domain_one(domain), domain_zero(domain), domain_zero(domain), domain_one(domain)))

function _require_same_domain(left::DomainPolicy, right::DomainPolicy)
    left == right || throw(ArgumentError("objects use different domains"))
    return left
end

function _mul2(left, right)
    a, b, c, d = left
    e, f, g, h = right
    return (
        a * e + b * g,
        a * f + b * h,
        c * e + d * g,
        c * f + d * h,
    )
end

function Base.:(==)(left::PSL2Element, right::PSL2Element)
    left.domain == right.domain || return false
    return left.matrix == right.matrix
end

Base.isequal(left::PSL2Element, right::PSL2Element) = left == right

function Base.hash(element::PSL2Element, h::UInt)
    return hash((PSL2Element, element.domain, element.matrix), h)
end

function Base.:*(left::PSL2Element, right::PSL2Element)
    domain = _require_same_domain(left.domain, right.domain)
    return PSL2Element(domain, _mul2(left.matrix, right.matrix))
end

function Base.inv(element::PSL2Element)
    return PSL2Element(element.domain, inverse2(element.domain, element.matrix))
end

function apply(element::PSL2Element, point::ProjectivePoint)
    domain = _require_same_domain(element.domain, point.domain)
    a, b, c, d = element.matrix
    x, y = projective_coordinates(point)
    return ProjectivePoint(domain, a * x + b * y, c * x + d * y)
end

Base.:*(element::PSL2Element, point::ProjectivePoint) = apply(element, point)

function Base.show(io::IO, element::PSL2Element)
    print(io, "PSL2Element(")
    show(io, element.domain)
    print(io, ", ")
    show(io, element.matrix)
    print(io, ")")
end
