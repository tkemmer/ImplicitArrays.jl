```@meta
    CurrentModule = ImplicitArrays
```
# Interaction arrays

An interaction array `A` of size `m₁ × ... × mₙ` consists of lists of axis
elements `xᵢ ∈ Rᵢ` and an interaction function `f: R₁ × ... × Rₙ → T`, such that each element
is computed as `A[i₁, ..., iₙ] = f(x₁[i₁], ..., xₙ[iₙ])`. The array is stored implicitly: only
the axis elements and interaction function are kept, while individual entries are computed on
demand. As a consequence, all interaction arrays are read-only.

The two-dimensional case is an interaction matrix `M` of size `m × n`, consisting of `m` row
elements `rᵢ`, `n` column elements `cⱼ`, and an interaction function `f` such that
`Mᵢⱼ = f(rᵢ, cⱼ)`. `InteractionMatrix` is an alias for the two-dimensional `InteractionArray`.

## Getting started

### A first interaction matrix

```jldoctest interaction
julia> using ImplicitArrays

julia> M = InteractionMatrix{Int}([1, 2, 3], [10, 20, 30], +)
3×3 InteractionMatrix{Int64}:
 11  21  31
 12  22  32
 13  23  33

julia> size(M)
(3, 3)

julia> M[2, 3]
32
```

The same matrix can be created with the general `InteractionArray` constructor, which takes a
tuple of axis element arrays:

```jldoctest interaction
julia> A = InteractionArray{Int}(([1, 2, 3], [10, 20, 30]), +)
3×3 InteractionMatrix{Int64}:
 11  21  31
 12  22  32
 13  23  33

julia> A == M
true
```

!!! note
    When passing a plain function such as `+`, specify the element type explicitly:
    `InteractionMatrix{Int}(rows, cols, +)`. Without `{Int}`, an `ArgumentError` is thrown.

### Constant interaction arrays

Passing a value instead of a function creates a constant interaction array:

```jldoctest interaction
julia> InteractionMatrix([1, 2, 3], [10, 20, 30], 42)
3×3 InteractionMatrix{Int64}:
 42  42  42
 42  42  42
 42  42  42

julia> C = InteractionArray(([1, 2], [10, 20], [100, 200]), 7);

julia> C[2, 2, 2]
7
```

### Functions and callable objects

Only subtypes of `Function`, such as `+` or anonymous functions, are treated as plain
functions by the constructors. Any other object that is not an `InteractionFunction` is
treated as a constant value, even if it is callable:

```jldoctest interaction
julia> struct Adder end

julia> (::Adder)(x, y) = x + y

julia> InteractionMatrix([1, 2], [10, 20], Adder())
2×2 InteractionMatrix{Adder}:
 Adder()  Adder()
 Adder()  Adder()
```

To use such a callable object as an interaction function, wrap it in a
`GenericInteractionFunction` with the element type and axis element types:

```jldoctest interaction
julia> f = GenericInteractionFunction{Int, Tuple{Int, Int}}(Adder());

julia> InteractionMatrix([1, 2], [10, 20], f)
2×2 InteractionMatrix{Int64}:
 11  21
 12  22
```

Alternatively, define the callable type as a subtype of `InteractionFunction` (see
[Custom interaction functions](@ref)).

### Constructor overview

| Goal | `InteractionArray` | `InteractionMatrix` |
| --- | --- | --- |
| Wrap a plain function (subtype of `Function`) | `InteractionArray{T}(axiselems, fun)` | `InteractionMatrix{T}(rows, cols, fun)` |
| Use a custom `InteractionFunction` | `InteractionArray(axiselems, fun)` | `InteractionMatrix(rows, cols, fun)` |
| Use another callable object | `InteractionArray(axiselems, GenericInteractionFunction{T, R}(fun))` | `InteractionMatrix(rows, cols, GenericInteractionFunction{T, R}(fun))` |
| Use a constant value | `InteractionArray(axiselems, val)` | `InteractionMatrix(rows, cols, val)` |
| Use a constant value of type `T` | `InteractionArray{T}(axiselems, val)` | `InteractionMatrix{T}(rows, cols, val)` |
| Create a view | `InteractionArray(A, inds...)` | `InteractionMatrix(A, rows, cols)` |

The `InteractionMatrix` constructors are convenience wrappers that forward to
`InteractionArray` with the axis element tuple `(rows, cols)`.

The element type `T` is optional for custom `InteractionFunction` objects. If given, it must
match the element type of the interaction function. For constant values, `val` is converted
to `T`:

```jldoctest interaction
julia> InteractionMatrix{Float64}([1, 2], [10, 20], 0)
2×2 InteractionMatrix{Float64}:
 0.0  0.0
 0.0  0.0
```

## Custom interaction functions

### Subtyping `InteractionFunction`

In the case of interaction matrices, an interaction function is any subtype of `InteractionFunction{T, Tuple{R, C}}`
that implements `(f::MyFun)(r::R, c::C)::T`. A typical example is a pairwise distance matrix:

```jldoctest interaction
julia> struct Distance <: InteractionFunction{Float64, Tuple{Float64, Float64}} end

julia> (::Distance)(x::Float64, y::Float64) = abs(x - y)

julia> coords = [0.0, 1.0, 2.5, 4.0];

julia> InteractionMatrix(coords, coords, Distance())
4×4 InteractionMatrix{Float64}:
 0.0  1.0  2.5  4.0
 1.0  0.0  1.5  3.0
 2.5  1.5  0.0  1.5
 4.0  3.0  1.5  0.0
```

The same works for interaction arrays of arbitrary dimension, as long as the interaction
function accepts one argument per axis:

```jldoctest interaction
julia> struct Product3 <: InteractionFunction{Int, Tuple{Int, Int, Int}} end

julia> (::Product3)(x::Int, y::Int, z::Int) = x * y * z

julia> A = InteractionArray(([1, 2], [10, 20], [100, 200]), Product3())
2×2×2 InteractionArray{Int64}:
[:, :, 1] =
 1000  2000
 2000  4000

[:, :, 2] =
 2000  4000
 4000  8000
```

!!! note
    The interaction function must return a value of type `T`. Otherwise, indexing throws a
    `TypeError`.

### Stateful interaction functions

Interaction functions can carry parameters. For example, a scaled interaction can store a
factor `α`:

```jldoctest interaction
julia> struct ScaleFun{T} <: InteractionFunction{T, Tuple{Int, T}}
           α::T
       end

julia> (f::ScaleFun{T})(x::Int, y::T) where T = f.α * (x + y)

julia> InteractionMatrix([1, 2], [10.0, 20.0], ScaleFun(2.0))
2×2 InteractionMatrix{Float64}:
 22.0  42.0
 24.0  44.0
```

The tuple of axis element types must match the number of axes, so a three-dimensional variant
simply lists three types:

```jldoctest interaction
julia> struct Scale3{T} <: InteractionFunction{T, Tuple{Int, Int, T}}
           α::T
       end

julia> (f::Scale3{T})(x::Int, y::Int, z::T) where T = f.α * (x + y + z)

julia> S = InteractionArray(([1, 2], [10, 20], [100.0, 200.0]), Scale3(0.5));

julia> S[2, 2, 2]
111.0
```

### Passing keyword arguments

If an interaction function accepts keyword arguments, they can be forwarded through
`getindex`:

```jldoctest interaction
julia> struct KwargsFun{T} <: InteractionFunction{T, Tuple{Int, T}}
           α::T
       end

julia> (f::KwargsFun{T})(x::Int, y::T; α::T = f.α) where T = α * (x + y)

julia> K = InteractionMatrix([1, 2], [10.0, 20.0], KwargsFun(2.0));

julia> K[1, 2]
42.0

julia> getindex(K, 1, 2; α = 3.0)
63.0
```

Keyword arguments are also forwarded to plain functions, and ignored by constant interaction
arrays:

```jldoctest interaction
julia> P = InteractionMatrix{Float64}([1, 2], [10.0, 20.0], (x, y; α = 1) -> α*(x+y));

julia> getindex(P, 1, 2; α = 3)
63.0
```

## Working with interaction arrays

### Indexing

Interaction arrays support the standard `AbstractArray` indexing forms, including mixed
scalar/range indices, multidimensional index arrays, and trailing singleton dimensions:

```jldoctest interaction
julia> M[5]
22

julia> M[2, :]
3-element Vector{Int64}:
 12
 22
 32

julia> M[:, 2]
3-element Vector{Int64}:
 21
 22
 23

julia> M[2, 1:2]
2-element Vector{Int64}:
 12
 22

julia> M[1:2, 2]
2-element Vector{Int64}:
 21
 22

julia> M[[1 2; 1 2], 1]
2×2 Matrix{Int64}:
 11  12
 11  12

julia> M[[1, 3], [2]]
2×1 Matrix{Int64}:
 21
 23

julia> M[[2], :]
1×3 Matrix{Int64}:
 12  22  32

julia> M[:]
9-element Vector{Int64}:
 11
 12
 13
 21
 22
 23
 31
 32
 33

julia> M[M .> 20]
6-element Vector{Int64}:
 21
 22
 23
 31
 32
 33
```

### Interaction-array views

`InteractionArray(A, inds...)` creates a new interaction array from a subset of the axis
elements, and `InteractionMatrix(A, rows, cols)` is the two-dimensional shorthand. Unlike
`view`, the result is still an `InteractionArray` (or an `InteractionMatrix` in two
dimensions):

```jldoctest interaction
julia> V = InteractionMatrix(M, 2:3, [1, 3])
2×2 InteractionMatrix{Int64}:
 12  32
 13  33

julia> V == view(M, 2:3, [1, 3])
true

julia> W = InteractionArray(A, 2:2, :, [2]);

julia> size(W)
(1, 2, 1)

julia> W == view(A, 2:2, :, [2])
true
```

Also unlike `view`, these constructors never drop dimensions, since the interaction function
needs one axis element per argument. A scalar index `i` is treated like `i:i`:

```jldoctest interaction
julia> R = InteractionMatrix(M, 2, :)
1×3 InteractionMatrix{Int64}:
 12  22  32

julia> size(view(M, 2, :))
(3,)
```

### Accessing axis elements and the interaction function

The axis element arrays and the interaction function of an interaction array are available
through its public fields `axiselems` and `interact`. For interaction matrices, the row and
column elements are `axiselems[1]` and `axiselems[2]`:

```jldoctest interaction
julia> M.axiselems
([1, 2, 3], [10, 20, 30])

julia> M.axiselems[2]
3-element Vector{Int64}:
 10
 20
 30

julia> W.interact === A.interact
true
```

The axis element arrays are stored as given, not copied. Modifying their contents changes the
entries of the interaction array, while resizing them is not supported.

### Memory and performance

Since entries are computed on demand, interaction arrays can represent very large arrays
without allocating storage for all entries:

```jldoctest interaction
julia> L = InteractionMatrix{Int}(1:10^9, 1:10^9, +);

julia> size(L)
(1000000000, 1000000000)

julia> L[10^9, 10^9]
2000000000
```

Repeated indexing recomputes the interaction function. Use `collect` when an explicit array is
needed.
