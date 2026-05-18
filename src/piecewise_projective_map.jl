struct PiecewiseProjectiveMap{P<:CyclicPartition,E<:Tuple,I<:CyclicPartition}
    partition::P
    pieces::E
    image_partition::I

    function PiecewiseProjectiveMap(partition::P, pieces) where {P<:CyclicPartition}
        entries = Tuple(pieces)
        length(entries) == length(partition) ||
            throw(ArgumentError("piece count must match interval count"))
        _validate_piece_domains(partition, entries)
        images = _validated_image_breakpoints(partition, entries)
        image_partition = CyclicPartition(partition.domain, images)
        _same_cyclic_order(images, cyclic_breakpoints(image_partition)) ||
            throw(ArgumentError("image breakpoints do not preserve cyclic order"))
        return new{P,typeof(entries),typeof(image_partition)}(partition, entries, image_partition)
    end
end

source_partition(map::PiecewiseProjectiveMap) = map.partition

image_partition(map::PiecewiseProjectiveMap) = map.image_partition

piece_elements(map::PiecewiseProjectiveMap) = map.pieces

Base.length(map::PiecewiseProjectiveMap) = length(map.partition)

function _validate_piece_domains(partition::CyclicPartition, pieces)
    for piece in pieces
        piece isa PSL2Element || throw(ArgumentError("pieces must be PSL2Element values"))
        piece.domain == partition.domain || throw(ArgumentError("piece uses a different domain"))
    end
end

function _validated_image_breakpoints(partition::CyclicPartition, pieces)
    points = cyclic_breakpoints(partition)
    n = length(points)
    images = ProjectivePoint[]
    for index in 1:n
        previous = pieces[index == 1 ? n : index - 1]
        current = pieces[index]
        left_image = previous * points[index]
        right_image = current * points[index]
        left_image == right_image || throw(ArgumentError("pieces are discontinuous at a breakpoint"))
        push!(images, right_image)
    end
    return Tuple(images)
end

function _same_cyclic_order(sequence, ordered)
    n = length(sequence)
    n == length(ordered) || return false
    n <= 1 && return true
    starts = findall(index -> sequence[1] == ordered[index], eachindex(ordered))
    for start in starts
        all(sequence[i] == ordered[mod1(start + i - 1, n)] for i in 1:n) && return true
    end
    return false
end

function apply(map::PiecewiseProjectiveMap, point)
    p = _as_projective_point(map.partition.domain, point)
    return map.pieces[interval_index(map.partition, p)] * p
end

Base.:*(map::PiecewiseProjectiveMap, point::ProjectivePoint) = apply(map, point)

function Base.show(io::IO, map::PiecewiseProjectiveMap)
    print(io, "PiecewiseProjectiveMap(")
    show(io, map.partition)
    print(io, ", ")
    show(io, map.pieces)
    print(io, ")")
end
