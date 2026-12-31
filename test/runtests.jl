using Test
using ThompsonGroup

@testset "scaffold metadata" begin
    @test DESIGN_BEAD == "thompson-group-pnk.1"
    @test VOCABULARY_BEAD == "thompson-group-pnk.2"
    @test SCAFFOLD_BEAD == "thompson-group-pnk.3"

    names = vocabulary()
    @test names.domain_policy === :DomainPolicy
    @test names.projective_point === :ProjectivePoint
    @test names.psl2_element === :PSL2Element
    @test names.cyclic_partition === :CyclicPartition
    @test names.piecewise_projective_map === :PiecewiseProjectiveMap
    @test names.breakpoint_policy === :BreakpointPolicy
    @test names.embedding_order_policy === :EmbeddingOrderPolicy

    status = scaffold_status()
    @test status.package === :ThompsonGroup
    @test status.stage === :scaffold
    @test status.exact_semantics_required
    @test !status.numerical_semantics_authoritative
end

struct IncompleteDomain <: DomainPolicy end

struct TestRationalDomain <: DomainPolicy end

const TEST_DOMAIN = TestRationalDomain()

ThompsonGroup.coefficient_type(::TestRationalDomain) = Int
ThompsonGroup.fraction_type(::TestRationalDomain) = Rational{Int}
ThompsonGroup.domain_zero(::TestRationalDomain) = 0 // 1
ThompsonGroup.domain_one(::TestRationalDomain) = 1 // 1

function ThompsonGroup.det2(::TestRationalDomain, matrix)
    a, b, c, d = matrix
    return a * d - b * c
end

function ThompsonGroup.inverse2(domain::TestRationalDomain, matrix)
    a, b, c, d = matrix
    det2(domain, matrix) == domain_one(domain) || throw(ArgumentError("determinant must be one"))
    return (d, -b, -c, a)
end

function ThompsonGroup.normalize_psl2_matrix(domain::TestRationalDomain, matrix)
    length(matrix) == 4 || throw(ArgumentError("expected four matrix entries"))
    entries = Tuple(matrix)
    det2(domain, entries) == domain_one(domain) || throw(ArgumentError("determinant must be one"))
    pivot = findfirst(entry -> entry != 0 // 1, entries)
    pivot === nothing && throw(ArgumentError("matrix must be nonzero"))
    return entries[pivot] < 0 ? map(-, entries) : entries
end

function ThompsonGroup.normalize_projective_pair(::TestRationalDomain, x, y)
    x == 0 && y == 0 && throw(ArgumentError("zero pair is not projective"))
    y == 0 && return (1 // 1, 0 // 1)
    return (x // y, 1 // 1)
end

function ThompsonGroup.center_equivalent(_domain::TestRationalDomain, left, right)
    return left == right || left == map(-, right)
end

function ThompsonGroup.compare_projective_pairs(domain::TestRationalDomain, left, right)
    l = normalize_projective_pair(domain, left...)
    r = normalize_projective_pair(domain, right...)
    l[2] == 0 && r[2] == 0 && return 0
    l[2] == 0 && return 1
    r[2] == 0 && return -1
    return isless(l[1], r[1]) ? -1 : (l[1] == r[1] ? 0 : 1)
end

ThompsonGroup.is_breakpoint(::TestRationalDomain, _point) = true

@testset "domain interface" begin
    expected = (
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
    @test domain_interface() == expected
    @test_throws DomainInterfaceError coefficient_type(IncompleteDomain())

    @test coefficient_type(TEST_DOMAIN) === Int
    @test fraction_type(TEST_DOMAIN) === Rational{Int}
    @test domain_zero(TEST_DOMAIN) == 0 // 1
    @test domain_one(TEST_DOMAIN) == 1 // 1
    @test exact_equal(TEST_DOMAIN, 2 // 3, 2 // 3)

    identity = (1 // 1, 0 // 1, 0 // 1, 1 // 1)
    neg_identity = (-1 // 1, 0 // 1, 0 // 1, -1 // 1)
    @test det2(TEST_DOMAIN, identity) == 1
    @test inverse2(TEST_DOMAIN, identity) == identity
    @test normalize_psl2_matrix(TEST_DOMAIN, neg_identity) == identity
    @test center_equivalent(TEST_DOMAIN, identity, neg_identity)

    @test normalize_projective_pair(TEST_DOMAIN, 2 // 1, 4 // 1) == (1 // 2, 1 // 1)
    @test normalize_projective_pair(TEST_DOMAIN, -2 // 1, 0 // 1) == (1 // 1, 0 // 1)
    @test_throws ArgumentError normalize_projective_pair(TEST_DOMAIN, 0 // 1, 0 // 1)

    @test compare_projective_pairs(TEST_DOMAIN, (0 // 1, 1 // 1), (1 // 1, 1 // 1)) == -1
    @test compare_projective_pairs(TEST_DOMAIN, (1 // 1, 0 // 1), (1 // 1, 0 // 1)) == 0
    @test is_breakpoint(TEST_DOMAIN, (0 // 1, 1 // 1))
end

@testset "ZZDomain" begin
    @test ZZ isa ZZDomain
    @test coefficient_type(ZZ) === BigInt
    @test fraction_type(ZZ) === Rational{BigInt}
    @test domain_zero(ZZ) == BigInt(0)
    @test domain_one(ZZ) == BigInt(1)

    identity = (1, 0, 0, 1)
    translation = (1, 1, 0, 1)
    neg_identity = (-1, 0, 0, -1)

    @test det2(ZZ, identity) == 1
    @test det2(ZZ, translation) == 1
    @test inverse2(ZZ, translation) == (BigInt(1), BigInt(-1), BigInt(0), BigInt(1))
    @test center_equivalent(ZZ, identity, neg_identity)
    @test !center_equivalent(ZZ, identity, translation)

    @test normalize_projective_pair(ZZ, 2, 4) == (BigInt(1) // BigInt(2), BigInt(1) // BigInt(1))
    @test normalize_projective_pair(ZZ, -2, 0) == (BigInt(1) // BigInt(1), BigInt(0) // BigInt(1))
    @test_throws ArgumentError normalize_projective_pair(ZZ, 0, 0)
    @test_throws ArgumentError det2(ZZ, (1 // 2, 0, 0, 1))
    @test_throws ArgumentError inverse2(ZZ, (2, 0, 0, 1))

    @test compare_projective_pairs(ZZ, (-1, 1), (0, 1)) == -1
    @test compare_projective_pairs(ZZ, (0, 1), (0, 2)) == 0
    @test compare_projective_pairs(ZZ, (1, 0), (1, 1)) == 1

    @test is_breakpoint(ZZ, (0, 1))
    @test is_breakpoint(ZZ, (3, 7))
    @test is_breakpoint(ZZ, (1, 0))
    @test !is_breakpoint(ZZ, ("not", "a point"))
end

@testset "ProjectivePoint" begin
    half = ProjectivePoint(ZZ, 2, 4)
    same_half = ProjectivePoint(ZZ, 1, 2)
    zero = ProjectivePoint(ZZ, 0, 1)
    infinity = infinity_point(ZZ)

    @test projective_coordinates(half) == (BigInt(1) // BigInt(2), BigInt(1) // BigInt(1))
    @test normalized_coordinates(ProjectivePoint(ZZ, 4, 8)) == projective_coordinates(half)
    @test normalize_projective_point(half) == half
    @test half == same_half
    @test hash(half) == hash(same_half)
    @test length(Set([half, same_half])) == 1
    @test half != ProjectivePoint(ZZ, 2, 3)

    @test affine_point(ZZ, 3 // 5) == ProjectivePoint(ZZ, 3, 5)
    @test affine_coordinate(affine_point(ZZ, 3 // 5)) == BigInt(3) // BigInt(5)
    @test !is_infinity(zero)

    @test is_infinity(infinity)
    @test infinity == ProjectivePoint(ZZ, -7, 0)
    @test projective_coordinates(infinity) == (BigInt(1) // BigInt(1), BigInt(0) // BigInt(1))
    @test_throws ArgumentError affine_coordinate(infinity)

    @test isless(ProjectivePoint(ZZ, -1, 1), zero)
    @test !isless(infinity, ProjectivePoint(ZZ, 1, 1))
    @test_throws ArgumentError ProjectivePoint(ZZ, 0, 0)
    @test_throws ArgumentError ProjectivePoint(ZZ, (1, 2, 3))
end

include("psl2_element_test.jl")
include("psl2z_fixtures_test.jl")
include("number_field_domain_test.jl")
include("q_sqrt2_domain_test.jl")
include("q_sqrt2_order_test.jl")
include("q_sqrt2_breakpoints_test.jl")
include("q_sqrt2_psl2_fixtures_test.jl")
include("h4_hecke_fixtures_test.jl")
include("h4_tessellation_tikz_test.jl")
include("h4_generator_actions_tikz_test.jl")
include("pph4_examples_test.jl")
include("pph4_example_actions_tikz_test.jl")
include("q_sqrt2_piecewise_map_test.jl")
include("q_sqrt5_domain_test.jl")
include("q_sqrt5_order_test.jl")
include("q_sqrt5_breakpoints_test.jl")
include("q_sqrt5_psl2_fixtures_test.jl")
include("cyclic_partition_test.jl")
include("piecewise_projective_map_test.jl")
include("piecewise_group_operations_test.jl")
include("fossas_fixtures_test.jl")
include("numerical_display_test.jl")
include("quadratic_unit_polygons_test.jl")
