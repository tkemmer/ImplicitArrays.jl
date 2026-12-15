```@meta
    CurrentModule = ImplicitArrays
```
# Historic types

!!! warning "Removed"
    The types on this page were deprecated in ImplicitArrays.jl v0.4 and removed in v1.0.
    They are listed here for reference only. Use the recommended replacements below, or pin
    ImplicitArrays.jl to v0.4 if you still depend on them.

| Removed type | Recommended replacement |
| --- | --- |
| `BlockMatrix` | [`BlockArrays.jl`](https://github.com/JuliaArrays/BlockArrays.jl) (`BlockArray`, `mortar`) |
| `FixedValueArray` | [`FillArrays.jl`](https://github.com/JuliaArrays/FillArrays.jl) (`Fill`) |
| `RowProjectionVector`, `RowProjectionMatrix` | `Base.view` / `@view` with index vectors |

## Block matrices

`BlockMatrix` represented a [block matrix](https://en.wikipedia.org/wiki/Block_matrix) of
equally-sized blocks sharing a common element type. It could be used to encapsulate and mix
different matrix blocks, e.g., regular matrices and implicit matrices at the same time.

Example (ImplicitArrays.jl v0.4):

```julia-repl
julia> A = [1 2; 3 4]; B = zeros(Int, 2, 2);

julia> C = [x * y for x in 2:3, y in 3:4];

julia> BlockMatrix(1, 4, A, B, B, C)
2×8 BlockMatrix{Int64}:
 1  2  0  0  0  0  6   8
 3  4  0  0  0  0  9  12
```

Use `BlockArrays.jl` instead:

```julia
using BlockArrays

# Instead of BlockMatrix(blocks): combine an array of arrays into a block array
mortar(blocks)

# Repack an existing array into a block array
BlockArray(arr, block_sizes)
```

## Fixed-value arrays

`FixedValueArray` "replicated" a single value across arbitrary array dimensions. The resulting
read-only arrays had a constant memory footprint (i.e., the represented value and the array
dimensions).

Examples (ImplicitArrays.jl v0.4):

```julia-repl
julia> FixedValueArray(0, (2, 5))
2×5 FixedValueArray{Int64, 2}:
 0  0  0  0  0
 0  0  0  0  0

julia> FixedValueArray("(^_^) Hi!", 1, 2)
1×2 FixedValueArray{String, 2}:
 "(^_^) Hi!"  "(^_^) Hi!"

julia> FixedValueArray(FixedValueArray(5.0, (1, 2)), (1, 3))
1×3 FixedValueArray{FixedValueArray{Float64, 2}, 2}:
 [5.0 5.0]  [5.0 5.0]  [5.0 5.0]

julia> length(FixedValueArray(1, 1_000_000_000, 1_000_000_000))
1000000000000000000
```

Use `FillArrays.jl` instead:

```julia
using FillArrays

# Instead of FixedValueArray(0, 2, 5)
Fill(0, 2, 5)
```

## Row-projection arrays

`RowProjectionVector` and `RowProjectionMatrix` represented views on existing vectors or
matrices, created from a sequence of valid row indices. Row indices could occur multiple times
and at arbitrary positions in the sequence.

Examples (ImplicitArrays.jl v0.4):

```julia-repl
julia> v = [10, 20, 30, 40, 50];

julia> RowProjectionVector(v, [1, 3, 5])
3-element RowProjectionVector{Int64, Vector{Int64}}:
 10
 30
 50

julia> RowProjectionVector(v, 2, 3, 2)
3-element RowProjectionVector{Int64, Vector{Int64}}:
 20
 30
 20

julia> M = [10 20 30; 40 50 60; 70 80 90];

julia> RowProjectionMatrix(M, [1, 3])
2×3 RowProjectionMatrix{Int64, Matrix{Int64}}:
 10  20  30
 70  80  90

julia> RowProjectionMatrix(M, 2, 3, 2)
3×3 RowProjectionMatrix{Int64, Matrix{Int64}}:
 40  50  60
 70  80  90
 40  50  60
```

Use standard views instead:

```julia
# Instead of RowProjectionVector(v, rows)
@view v[rows]

# Instead of RowProjectionMatrix(A, rows)
@view A[rows, :]
```
