abstract type DomainPolicy end

struct DomainInterfaceError <: Exception
    domain_type::DataType
    function_name::Symbol
end

function Base.showerror(io::IO, err::DomainInterfaceError)
    print(io, err.domain_type, " does not implement ", err.function_name)
end

const DOMAIN_INTERFACE = (
    :coefficient_type,
    :fraction_type,
    :domain_zero,
    :domain_one,
    :exact_equal,
    :det2,
    :inverse2,
    :normalize_psl2_matrix,
    :normalize_projective_pair,
    :center_equivalent,
    :compare_projective_pairs,
    :is_breakpoint,
)

domain_interface() = DOMAIN_INTERFACE

_interface_error(domain::DomainPolicy, fn::Symbol) =
    throw(DomainInterfaceError(typeof(domain), fn))

coefficient_type(domain::DomainPolicy) =
    _interface_error(domain, :coefficient_type)

fraction_type(domain::DomainPolicy) =
    _interface_error(domain, :fraction_type)

domain_zero(domain::DomainPolicy) =
    _interface_error(domain, :domain_zero)

domain_one(domain::DomainPolicy) =
    _interface_error(domain, :domain_one)

exact_equal(_domain::DomainPolicy, left, right) = left == right

det2(domain::DomainPolicy, matrix) =
    _interface_error(domain, :det2)

inverse2(domain::DomainPolicy, matrix) =
    _interface_error(domain, :inverse2)

normalize_psl2_matrix(domain::DomainPolicy, matrix) =
    _interface_error(domain, :normalize_psl2_matrix)

normalize_projective_pair(domain::DomainPolicy, x, y) =
    _interface_error(domain, :normalize_projective_pair)

center_equivalent(domain::DomainPolicy, left, right) =
    _interface_error(domain, :center_equivalent)

compare_projective_pairs(domain::DomainPolicy, left, right) =
    _interface_error(domain, :compare_projective_pairs)

is_breakpoint(domain::DomainPolicy, point) =
    _interface_error(domain, :is_breakpoint)
