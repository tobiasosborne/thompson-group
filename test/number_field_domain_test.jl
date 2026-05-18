using Test
using ThompsonGroup

struct TestNFBackend
    name::Symbol
end

struct TestEmbeddingOrderPolicy <: EmbeddingOrderPolicy end

struct TestBreakpointPolicy <: BreakpointPolicy end

@testset "NumberFieldDomain extension points" begin
    backend = TestNFBackend(:quadratic_example)
    order_policy = TestEmbeddingOrderPolicy()
    breakpoint_policy_value = TestBreakpointPolicy()
    domain = NumberFieldDomain(
        backend;
        order_policy = order_policy,
        breakpoint_policy = breakpoint_policy_value,
    )

    @test domain isa DomainPolicy
    @test number_field_backend(domain) === backend
    @test embedding_order_policy(domain) === order_policy
    @test breakpoint_policy(domain) === breakpoint_policy_value
    @test number_field_extension_contract() == (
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

    @test_throws ArgumentError NumberFieldDomain(backend)
    @test_throws ArgumentError NumberFieldDomain(backend; order_policy = order_policy)
    @test_throws ArgumentError NumberFieldDomain(
        backend;
        order_policy = order_policy,
        breakpoint_policy = :not_a_policy,
    )
    @test_throws DomainInterfaceError coefficient_type(domain)
end
