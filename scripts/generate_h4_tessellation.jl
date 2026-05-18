module H4TessellationTikZ

using ThompsonGroup

# Deterministic TikZ generator for bead thompson-group-yx3.4.
# Purpose: render a numerical Poincare-disk display of the sourced q=4
# Hecke/Farey tessellation without making numerical equality authoritative.
# Sources: report/32-h4-source-ground-truth.tex, report/33-h4-conventions-
# generators.tex, and Short-Walker pp. 2, 5, 8-9, 12.
# Invariant: the base tile has ideal vertices infty, 0, sqrt2/2, sqrt2;
# adjacent tiles are generated from the side involutions rho^i S rho^(-i).
const H4_TESSELLATION_SOURCE = (
    "report/32-h4-source-ground-truth.tex:20-33",
    "report/33-h4-conventions-generators.tex:30-38",
    "references/papers/ShortWalker2016-geodesic-rosen-continued-fractions-arxiv.pdf:pp.2,5,8-9,12",
)

const DEFAULT_OUTPUT = joinpath(
    @__DIR__, "..", "report", "figures", "h4-tessellation-neighborhood.tikz",
)

sqrt2_embedding(x::Qsqrt2Integer) = Float64(x.a) + Float64(x.b) * sqrt(2.0)
sqrt2_embedding(x::Qsqrt2Element) = Float64(x.a) + Float64(x.b) * sqrt(2.0)

function base_h4_tile(domain)
    return [
        infinity_point(domain),
        affine_point(domain, qsqrt2(0)),
        affine_point(domain, qsqrt2(0, 1 // 2)),
        affine_point(domain, qsqrt2(0, 1)),
    ]
end

function psl_power(element, exponent::Integer)
    exponent < 0 && return psl_power(inv(element), -exponent)
    result = psl2_identity(element.domain)
    for _ in 1:exponent
        result = result * element
    end
    return result
end

function h4_side_involutions(domain)
    rho = h4_rho(domain)
    S = h4_S(domain)
    return [psl_power(rho, i) * S * psl_power(rho, -i) for i in 0:3]
end

function point_key(point)
    is_infinity(point) && return "inf"
    x = affine_coordinate(point)
    a = "$(numerator(x.a))/$(denominator(x.a))"
    b = "$(numerator(x.b))/$(denominator(x.b))"
    return "$a,$b"
end

tile_key(vertices) = join(sort(point_key.(vertices)), "|")

function tile_records(; max_depth=2)
    domain = h4_domain()
    base = base_h4_tile(domain)
    sides = h4_side_involutions(domain)
    records = NamedTuple[]
    seen = Set{String}()

    function add_record(element, depth)
        vertices = [element * point for point in base]
        key = tile_key(vertices)
        key in seen && return
        push!(seen, key); push!(records, (depth=depth, vertices=vertices))
    end

    function explore(element, depth, last_side)
        add_record(element, depth)
        depth == max_depth && return
        for (index, side) in enumerate(sides)
            index == last_side && continue
            explore(element * side, depth + 1, index)
        end
    end

    explore(psl2_identity(domain), 0, 0)
    return records
end

function real_boundary_coordinate(point)
    is_infinity(point) && return Inf
    return sqrt2_embedding(affine_coordinate(point))
end

function psi4(z::ComplexF64)
    eplus = cis(pi / 4)
    eminus = cis(-pi / 4)
    return (z - eplus) / (z - eminus)
end

psi4_boundary(x) = isinf(x) ? complex(1.0, 0.0) : psi4(complex(x, 0.0))

function finite_geodesic_points(a, b; samples)
    center = (a + b) / 2
    radius = abs(b - a) / 2
    start_angle, stop_angle = a <= b ? (pi, 0.0) : (0.0, pi)
    return [
        psi4(complex(center + radius * cos(theta), radius * sin(theta)))
        for theta in range(start_angle, stop_angle; length=samples)
    ]
end

function infinite_geodesic_points(finite, infinity_first; samples)
    ymax = 64.0 + 8.0 * abs(finite)
    ys = exp.(range(log(ymax), log(1.0e-4); length=max(samples - 2, 1)))
    infinity_first && return [
        psi4_boundary(Inf);
        [psi4(complex(finite, y)) for y in ys];
        psi4_boundary(finite)
    ]
    return [psi4_boundary(finite); [psi4(complex(finite, y)) for y in reverse(ys)]; psi4_boundary(Inf)]
end

function geodesic_disk_points(left, right; samples=48)
    isinf(left) && isinf(right) && error("edge cannot have two infinite endpoints")
    isinf(left) && return infinite_geodesic_points(right, true; samples)
    isinf(right) && return infinite_geodesic_points(left, false; samples)
    return finite_geodesic_points(left, right; samples)
end

function tile_path(vertices; samples=48)
    reals = real_boundary_coordinate.(vertices)
    points = ComplexF64[]
    for index in eachindex(reals)
        next_index = index == lastindex(reals) ? firstindex(reals) : index + 1
        segment = geodesic_disk_points(reals[index], reals[next_index]; samples)
        append!(points, isempty(points) ? segment : segment[2:end])
    end
    return points
end

function fmt(value)
    cleaned = abs(value) < 5.0e-7 ? 0.0 : value
    return string(round(cleaned; digits=6))
end

coord(point) = "($(fmt(real(point))),$(fmt(imag(point))))"
tikz_path(points) = join(coord.(points), " -- ")

function cusp_label_lines()
    domain = h4_domain()
    labels = zip(
        base_h4_tile(domain),
        ("\$\\infty\$", "\$0\$", "\$\\sqrt{2}/2\$", "\$\\sqrt{2}\$"),
    )
    lines = String[]
    for (point, label) in labels
        z = psi4_boundary(real_boundary_coordinate(point))
        push!(lines, "\\node[h4 cusp label] at ($(fmt(1.12 * real(z))),$(fmt(1.12 * imag(z)))) {$label};")
    end
    return lines
end

function render_h4_tessellation_tikz(; max_depth=2)
    records = tile_records(; max_depth)
    buffer = IOBuffer()
    println(buffer, "% Generated by scripts/generate_h4_tessellation.jl.")
    println(buffer, "% Sources: ", join(H4_TESSELLATION_SOURCE, "; "))
    println(buffer, "% base vertices: infty, 0, sqrt2/2, sqrt2")
    println(buffer, "\\begin{tikzpicture}[scale=3.25,line cap=round,line join=round]")
    println(buffer, "\\tikzset{")
    println(buffer, "  h4 disk boundary/.style={black,line width=0.45pt},")
    println(buffer, "  h4 tile depth two/.style={gray!45,line width=0.22pt},")
    println(buffer, "  h4 tile depth one/.style={black!65,line width=0.28pt},")
    println(buffer, "  h4 base tile/.style={teal!18},")
    println(buffer, "  h4 base outline/.style={teal!70!black,line width=0.65pt},")
    println(buffer, "  h4 cusp label/.style={font=\\scriptsize,inner sep=1pt}")
    println(buffer, "}")
    for depth in (2, 1)
        style = depth == 1 ? "h4 tile depth one" : "h4 tile depth two"
        for record in records
            record.depth == depth || continue
            println(buffer, "\\draw[$style] ", tikz_path(tile_path(record.vertices)), ";")
        end
    end
    base_record = only(filter(record -> record.depth == 0, records))
    base_path = tikz_path(tile_path(base_record.vertices))
    println(buffer, "\\fill[h4 base tile] $base_path -- cycle;")
    println(buffer, "\\draw[h4 base outline] $base_path -- cycle;")
    println(buffer, "\\draw[h4 disk boundary] (0,0) circle (1);")
    foreach(line -> println(buffer, line), cusp_label_lines())
    println(buffer, "\\end{tikzpicture}")
    return String(take!(buffer))
end

function write_h4_tessellation_tikz(path=DEFAULT_OUTPUT)
    mkpath(dirname(path))
    write(path, render_h4_tessellation_tikz())
    return path
end

function main(args=ARGS)
    if isempty(args)
        path = DEFAULT_OUTPUT
    elseif length(args) == 2 && args[1] == "--output"
        path = args[2]
    else
        error("usage: julia --project=. scripts/generate_h4_tessellation.jl [--output PATH]")
    end
    write_h4_tessellation_tikz(path)
end

if abspath(PROGRAM_FILE) == @__FILE__
    main()
end

end
