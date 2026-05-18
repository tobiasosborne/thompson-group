function common_refinement(first::CyclicPartition, rest::CyclicPartition...)
    Base.@nospecialize first rest
    domain = first.domain
    points = ProjectivePoint[]
    append!(points, cyclic_breakpoints(first))
    for partition in rest
        partition.domain == domain || throw(ArgumentError("partitions use different domains"))
        append!(points, cyclic_breakpoints(partition))
    end
    return CyclicPartition(domain, points; reject_duplicates=false)
end

common_refinement(left::PiecewiseProjectiveMap, right::PiecewiseProjectiveMap) =
    common_refinement(source_partition(left), source_partition(right))

function _pieces_on_partition(map::PiecewiseProjectiveMap, partition::CyclicPartition)
    Base.@nospecialize map partition
    map.partition.domain == partition.domain || throw(ArgumentError("partition uses a different domain"))
    points = cyclic_breakpoints(partition)
    pieces = PSL2Element[]
    sizehint!(pieces, length(partition))
    for point in points
        push!(pieces, map.pieces[interval_index(map.partition, point)])
    end
    return Tuple(pieces)
end

function refine_map(map::PiecewiseProjectiveMap, partition::CyclicPartition)
    Base.@nospecialize map partition
    return PiecewiseProjectiveMap(partition, _pieces_on_partition(map, partition))
end

function coalesce_adjacent(map::PiecewiseProjectiveMap)
    Base.@nospecialize map
    points = cyclic_breakpoints(map.partition)
    pieces = map.pieces
    n = length(map)
    keep = Int[]
    for index in 1:n
        previous = index == 1 ? n : index - 1
        pieces[index] == pieces[previous] || push!(keep, index)
    end

    if isempty(keep)
        partition = CyclicPartition(map.partition.domain, (points[1],))
        return PiecewiseProjectiveMap(partition, (pieces[1],))
    elseif length(keep) == n
        return map
    end

    new_points = ProjectivePoint[]
    new_pieces = PSL2Element[]
    sizehint!(new_points, length(keep))
    sizehint!(new_pieces, length(keep))
    for index in keep
        push!(new_points, points[index])
        push!(new_pieces, pieces[index])
    end
    return PiecewiseProjectiveMap(CyclicPartition(map.partition.domain, new_points), new_pieces)
end

function _composition_partition(left::PiecewiseProjectiveMap, right::PiecewiseProjectiveMap)
    Base.@nospecialize left right
    right.partition.domain == left.partition.domain || throw(ArgumentError("maps use different domains"))
    additions = ProjectivePoint[]
    for (index, piece) in pairs(right.pieces)
        inverse_piece = inv(piece)
        for breakpoint in cyclic_breakpoints(left.partition)
            preimage = inverse_piece * breakpoint
            interval_index(right.partition, preimage) == index && push!(additions, preimage)
        end
    end
    return refine_partition(right.partition, additions)
end

function compose(left::PiecewiseProjectiveMap, right::PiecewiseProjectiveMap)
    Base.@nospecialize left right
    partition = _composition_partition(left, right)
    points = cyclic_breakpoints(partition)
    pieces = PSL2Element[]
    sizehint!(pieces, length(partition))
    for point in points
        right_piece = right.pieces[interval_index(right.partition, point)]
        left_piece = left.pieces[interval_index(left.partition, right_piece * point)]
        push!(pieces, left_piece * right_piece)
    end
    return coalesce_adjacent(PiecewiseProjectiveMap(partition, pieces))
end

Base.:*(left::PiecewiseProjectiveMap, right::PiecewiseProjectiveMap) =
    compose(left, right)

function Base.inv(map::PiecewiseProjectiveMap)
    Base.@nospecialize map
    images = _validated_image_breakpoints(map.partition, map.pieces)
    inverse_pieces = Vector{PSL2Element}(undef, length(map))
    for (index, image) in pairs(images)
        inverse_index = interval_index(map.image_partition, image)
        inverse_pieces[inverse_index] = inv(map.pieces[index])
    end
    return coalesce_adjacent(PiecewiseProjectiveMap(map.image_partition, Tuple(inverse_pieces)))
end

function Base.:(==)(left::PiecewiseProjectiveMap, right::PiecewiseProjectiveMap)
    Base.@nospecialize left right
    left.partition.domain == right.partition.domain || return false
    partition = common_refinement(left, right)
    return _pieces_on_partition(left, partition) == _pieces_on_partition(right, partition)
end

Base.isequal(left::PiecewiseProjectiveMap, right::PiecewiseProjectiveMap) = left == right
