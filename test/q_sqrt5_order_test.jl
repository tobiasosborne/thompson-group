using Test
using ThompsonGroup

struct Qsqrt5OrderTestBreakpointPolicy <: BreakpointPolicy end

function positive_qsqrt5_order_domain()
    return NumberFieldDomain(
        Qsqrt5Backend();
        order_policy = PositiveSqrt5Order(),
        breakpoint_policy = Qsqrt5OrderTestBreakpointPolicy(),
    )
end

@testset "PositiveSqrt5Order exact affine comparison" begin
    domain = positive_qsqrt5_order_domain()
    zero = affine_point(domain, qsqrt5(0))
    one = affine_point(domain, qsqrt5(1))
    phi = affine_point(domain, qsqrt5(0, 1))
    two = affine_point(domain, qsqrt5(2))
    neg_phi = affine_point(domain, qsqrt5(0, -1))
    neg_one = affine_point(domain, qsqrt5(-1))

    @test isless(zero, one)
    @test isless(one, phi)
    @test isless(phi, two)
    @test isless(neg_phi, neg_one)
    @test isless(neg_one, zero)
    @test !isless(affine_point(domain, qsqrt5(1, 1)), affine_point(domain, qsqrt5(1, 1)))
    @test compare_projective_pairs(domain, (qsqrt5(0, 1), qsqrt5(1)), (qsqrt5(0, 2), qsqrt5(2))) == 0
    @test compare_projective_pairs(domain, (qsqrt5(2), qsqrt5(1)), (qsqrt5(0, 1), qsqrt5(1))) === 1
    @test compare_projective_pairs(domain, (qsqrt5(0, 1), qsqrt5(1)), (qsqrt5(2), qsqrt5(1))) === -1
    @test compare_projective_pairs(domain, (qsqrt5(-2, 1), qsqrt5(1)), (qsqrt5(0), qsqrt5(1))) === -1
    @test compare_projective_pairs(domain, (qsqrt5(1, -1), qsqrt5(1)), (qsqrt5(0), qsqrt5(1))) === -1
end

@testset "PositiveSqrt5Order infinity and unsupported policy" begin
    domain = positive_qsqrt5_order_domain()
    infinity = infinity_point(domain)
    two = affine_point(domain, qsqrt5(2))
    unsupported = qsqrt5_test_domain()

    @test isless(two, infinity)
    @test !isless(infinity, two)
    @test compare_projective_pairs(domain, (qsqrt5(1), qsqrt5(0)), (qsqrt5(5), qsqrt5(0))) === 0
    @test_throws DomainInterfaceError compare_projective_pairs(
        unsupported,
        (qsqrt5(0), qsqrt5(1)),
        (qsqrt5(1), qsqrt5(1)),
    )
    @test_throws DomainInterfaceError is_breakpoint(domain, (qsqrt5(0), qsqrt5(1)))
end
