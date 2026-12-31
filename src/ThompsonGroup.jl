module ThompsonGroup

export DESIGN_BEAD, VOCABULARY_BEAD, SCAFFOLD_BEAD
export scaffold_status, vocabulary
export DomainPolicy, DomainInterfaceError, domain_interface
export NumberFieldDomain, EmbeddingOrderPolicy, BreakpointPolicy
export number_field_backend, embedding_order_policy, breakpoint_policy
export number_field_extension_contract
export Qsqrt2Backend, Qsqrt2Integer, Qsqrt2Element, zsqrt2, qsqrt2
export PositiveSqrt2Order
export ExplicitQsqrt2Breakpoints, explicit_qsqrt2_breakpoints
export qsqrt2_breakpoint_policy
export Qsqrt5Backend, Qsqrt5Integer, Qsqrt5Element, zsqrt5, qsqrt5
export PositiveSqrt5Order
export ExplicitQsqrt5Breakpoints, explicit_qsqrt5_breakpoints
export qsqrt5_breakpoint_policy
export coefficient_type, fraction_type, domain_zero, domain_one
export exact_equal, det2, inverse2, normalize_projective_pair
export normalize_psl2_matrix, center_equivalent
export compare_projective_pairs, is_breakpoint
export ZZDomain, ZZ
export ProjectivePoint, projective_coordinates, normalized_coordinates
export normalize_projective_point, affine_point, infinity_point
export is_infinity, affine_coordinate
export PSL2Element, psl2_matrix, psl2_identity, apply
export H4_GENERATOR_SOURCE, h4_domain, h4_S_matrix, h4_T_matrix, h4_rho_matrix
export h4_S, h4_T, h4_generators, h4_rho
export PPH4_EXAMPLE_SOURCE, h4_word, pph4_example_domain
export pph4_example_breakpoint_coordinates, pph4_example_breakpoints
export pph4_alpha, pph4_beta, pph4_example_maps, pph4_example_graph
export PSL2Z_GENERATOR_SOURCE, psl2z_a_matrix, psl2z_b_matrix
export psl2z_a, psl2z_b, psl2z_generators
export FOSSAS_B_PREIMAGE_SOURCE, fossas_b_preimage_breakpoints
export fossas_b_preimage_matrices, fossas_b_preimage_d
export CyclicPartition, CyclicInterval, cyclic_breakpoints, cyclic_intervals
export interval_endpoints, endpoint_convention, interval_index
export is_wrap_interval, refine_partition
export PiecewiseProjectiveMap, source_partition, image_partition, piece_elements
export common_refinement, refine_map, coalesce_adjacent, compose
export NumericalPiecewiseData, numerical_projective_coordinates
export numerical_affine_coordinate, numerical_psl2_matrix
export numerical_image_coordinate, numerical_breakpoints
export numerical_piece_matrices, numerical_piecewise_data
export QuadraticUnitPolygons

const DESIGN_BEAD = "thompson-group-pnk.1"
const VOCABULARY_BEAD = "thompson-group-pnk.2"
const SCAFFOLD_BEAD = "thompson-group-pnk.3"

include("domain.jl")
include("number_field_domain.jl")
include("q_sqrt2_domain.jl")
include("q_sqrt2_order.jl")
include("q_sqrt5_domain.jl")
include("q_sqrt5_order.jl")
include("zz_domain.jl")
include("projective_point.jl")
include("q_sqrt2_breakpoints.jl")
include("q_sqrt5_breakpoints.jl")
include("psl2_element.jl")
include("h4_hecke.jl")
include("pph4_examples.jl")
include("psl2z_fixtures.jl")
include("cyclic_partition.jl")
include("piecewise_projective_map.jl")
include("piecewise_group_operations.jl")
include("fossas_fixtures.jl")
include("numerical_display.jl")
include("quadratic_unit_polygons.jl")

"""
    vocabulary()

Return the canonical names fixed by the computational design notes.
This is scaffold metadata; the corresponding algebraic types are introduced
by later beads.
"""
function vocabulary()
    return (
        domain_policy = :DomainPolicy,
        projective_point = :ProjectivePoint,
        psl2_element = :PSL2Element,
        cyclic_partition = :CyclicPartition,
        piecewise_projective_map = :PiecewiseProjectiveMap,
        breakpoint_policy = :BreakpointPolicy,
        embedding_order_policy = :EmbeddingOrderPolicy,
    )
end

"""
    scaffold_status()

Return metadata about the current implementation stage.
"""
function scaffold_status()
    return (
        package = :ThompsonGroup,
        stage = :scaffold,
        exact_semantics_required = true,
        numerical_semantics_authoritative = false,
    )
end

end
