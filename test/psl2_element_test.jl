using Test
using ThompsonGroup

@testset "PSL2Element" begin
    identity = psl2_identity(ZZ)
    neg_identity = PSL2Element(ZZ, -1, 0, 0, -1)
    translation = PSL2Element(ZZ, 1, 1, 0, 1)
    a = psl2z_a()
    b = psl2z_b()

    zero = ProjectivePoint(ZZ, 0, 1)
    one = ProjectivePoint(ZZ, 1, 1)
    two = ProjectivePoint(ZZ, 2, 1)
    infinity = infinity_point(ZZ)

    @test psl2_matrix(identity) == (BigInt(1), BigInt(0), BigInt(0), BigInt(1))
    @test identity == neg_identity
    @test hash(identity) == hash(neg_identity)
    @test length(Set([identity, neg_identity])) == 1
    @test_throws ArgumentError PSL2Element(ZZ, 2, 0, 0, 1)
    @test_throws ArgumentError PSL2Element(ZZ, (1, 0, 0))

    @test translation * two == ProjectivePoint(ZZ, 3, 1)
    @test translation * infinity == infinity
    @test (translation * translation) * zero == translation * (translation * zero)

    @test a * zero == infinity
    @test a * infinity == zero
    @test a * one == ProjectivePoint(ZZ, -1, 1)

    @test a * a == identity
    @test b * b * b == identity
    @test inv(translation) * translation == identity
    @test translation * inv(translation) == identity
    @test inv(b) * b == identity
    @test b * inv(b) == identity
end
