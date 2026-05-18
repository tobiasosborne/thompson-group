abstract type EmbeddingOrderPolicy end

abstract type BreakpointPolicy end

struct NumberFieldDomain{B,O<:EmbeddingOrderPolicy,P<:BreakpointPolicy} <: DomainPolicy
    backend::B
    order_policy::O
    breakpoint_policy::P
end

function NumberFieldDomain(backend; order_policy=nothing, breakpoint_policy=nothing)
    order_policy isa EmbeddingOrderPolicy ||
        throw(ArgumentError("number-field domains require an explicit EmbeddingOrderPolicy"))
    breakpoint_policy isa BreakpointPolicy ||
        throw(ArgumentError("number-field domains require an explicit BreakpointPolicy"))
    return NumberFieldDomain{typeof(backend),typeof(order_policy),typeof(breakpoint_policy)}(
        backend,
        order_policy,
        breakpoint_policy,
    )
end

number_field_backend(domain::NumberFieldDomain) = domain.backend

embedding_order_policy(domain::NumberFieldDomain) = domain.order_policy

breakpoint_policy(domain::NumberFieldDomain) = domain.breakpoint_policy

const NUMBER_FIELD_EXTENSION_CONTRACT = (
    :backend,
    :coefficient_order,
    :fraction_field,
    :embedding_order_policy,
    :breakpoint_policy,
    :exact_equality,
    :matrix_determinant_and_inverse,
    :projective_normalization,
    :center_normalization,
    :projective_order,
    :breakpoint_membership,
)

number_field_extension_contract() = NUMBER_FIELD_EXTENSION_CONTRACT
