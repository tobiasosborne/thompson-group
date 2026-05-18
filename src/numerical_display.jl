struct NumericalPiecewiseData{S,I,M}
    source_breakpoints::S
    image_breakpoints::I
    piece_matrices::M
end

_numerical_tuple(values, embedding) =
    map(value -> embedding(value), Tuple(values))

function numerical_projective_coordinates(point::ProjectivePoint; embedding=Float64)
    return _numerical_tuple(normalized_coordinates(point), embedding)
end

function numerical_affine_coordinate(
    point::ProjectivePoint;
    embedding=Float64,
    infinity=Inf,
)
    is_infinity(point) && return infinity
    x, y = numerical_projective_coordinates(point; embedding)
    return x / y
end

function numerical_psl2_matrix(element::PSL2Element; embedding=Float64)
    return _numerical_tuple(psl2_matrix(element), embedding)
end

function numerical_image_coordinate(
    element::PSL2Element,
    point;
    embedding=Float64,
    infinity=Inf,
)
    p = _as_projective_point(element.domain, point)
    return numerical_affine_coordinate(element * p; embedding, infinity)
end

function numerical_breakpoints(
    partition::CyclicPartition;
    embedding=Float64,
    infinity=Inf,
)
    return map(
        point -> numerical_affine_coordinate(point; embedding, infinity),
        cyclic_breakpoints(partition),
    )
end

function numerical_piece_matrices(piecewise::PiecewiseProjectiveMap; embedding=Float64)
    return map(
        piece -> numerical_psl2_matrix(piece; embedding),
        piece_elements(piecewise),
    )
end

function numerical_piecewise_data(
    piecewise::PiecewiseProjectiveMap;
    embedding=Float64,
    infinity=Inf,
)
    return NumericalPiecewiseData(
        numerical_breakpoints(source_partition(piecewise); embedding, infinity),
        numerical_breakpoints(image_partition(piecewise); embedding, infinity),
        numerical_piece_matrices(piecewise; embedding),
    )
end
