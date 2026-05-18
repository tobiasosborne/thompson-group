using Test
using ThompsonGroup

struct Qsqrt2OrderTestBreakpointPolicy <: BreakpointPolicy end

function positive_qsqrt2_order_domain()
    return NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = PositiveSqrt2Order(),
        breakpoint_policy = Qsqrt2OrderTestBreakpointPolicy(),
    )
end

@testset "PositiveSqrt2Order exact affine comparison" begin
    domain = positive_qsqrt2_order_domain()
    zero = affine_point(domain, qsqrt2(0))
    one = affine_point(domain, qsqrt2(1))
    sqrt2 = affine_point(domain, qsqrt2(0, 1))
    two = affine_point(domain, qsqrt2(2))
    neg_sqrt2 = affine_point(domain, qsqrt2(0, -1))
    neg_one = affine_point(domain, qsqrt2(-1))

    @test isless(zero, one)
    @test isless(one, sqrt2)
    @test isless(sqrt2, two)
    @test isless(neg_sqrt2, neg_one)
    @test isless(neg_one, zero)
    @test !isless(affine_point(domain, qsqrt2(1, 1)), affine_point(domain, qsqrt2(1, 1)))
    @test compare_projective_pairs(domain, (qsqrt2(0, 1), qsqrt2(1)), (qsqrt2(0, 2), qsqrt2(2))) == 0
    @test compare_projective_pairs(domain, (qsqrt2(2), qsqrt2(1)), (qsqrt2(0, 1), qsqrt2(1))) === 1
    @test compare_projective_pairs(domain, (qsqrt2(0, 1), qsqrt2(1)), (qsqrt2(2), qsqrt2(1))) === -1
end

@testset "PositiveSqrt2Order infinity and unsupported policy" begin
    domain = positive_qsqrt2_order_domain()
    infinity = infinity_point(domain)
    two = affine_point(domain, qsqrt2(2))
    unsupported = qsqrt2_test_domain()

    @test isless(two, infinity)
    @test !isless(infinity, two)
    @test compare_projective_pairs(domain, (qsqrt2(1), qsqrt2(0)), (qsqrt2(5), qsqrt2(0))) === 0
    @test_throws DomainInterfaceError compare_projective_pairs(
        unsupported,
        (qsqrt2(0), qsqrt2(1)),
        (qsqrt2(1), qsqrt2(1)),
    )
    @test_throws DomainInterfaceError is_breakpoint(domain, (qsqrt2(0), qsqrt2(1)))
end
