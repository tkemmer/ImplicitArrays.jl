struct SimpleFun <: InteractionFunction{Float64, Tuple{Int, Float64}} end
(::SimpleFun)(r::Int, c::Float64) = r * r + c

struct GenericFun{T <: AbstractFloat} <: InteractionFunction{T, Tuple{Int, T}} end
(::GenericFun{T})(r::Int, c::T) where T = r * r + c

struct StatefulFun{T <: AbstractFloat} <: InteractionFunction{T, Tuple{Int, T}}
    α::T
end
(f::StatefulFun{T})(r::Int, c::T) where T = f.α * (r * r + c)

struct KwargsFun{T <: AbstractFloat} <: InteractionFunction{T, Tuple{Int, T}}
    α::T
end
(f::KwargsFun{T})(r::Int, c::T; α::T = f.α) where T = α * (r * r + c)

@testset "empty matrix" begin
    A = InteractionMatrix(Int[], Int[], 11)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (0, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix{Int}(Int[], Int[], +)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (0, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix{Float64}(Int[], Int[], /)
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[], SimpleFun())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[], GenericFun{Float64}())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[], StatefulFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[], KwargsFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]
    @test_throws BoundsError getindex(A; α = 3.0)
    @test_throws BoundsError getindex(A, 1; α = 3.0)
end

@testset "no rowelems" begin
    A = InteractionMatrix(Int[], Int[42, 40, 47], 11)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (0, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix{Int}(Int[], Int[42, 40, 47], +)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (0, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix{Float64}(Int[], Int[42, 40, 47], /)
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[42, 40, 47], SimpleFun())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[42, 40, 47], GenericFun{Float64}())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[42, 40, 47], StatefulFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[], Float64[42, 40, 47], KwargsFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (0, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]
    @test_throws BoundsError getindex(A; α = 3.0)
    @test_throws BoundsError getindex(A, 1; α = 3.0)
end

@testset "no colelems" begin
    A = InteractionMatrix(Int[42, 40, 47], Int[], 11)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (3, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix{Int}(Int[42, 40, 47], Int[], +)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (3, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix{Float64}(Int[42, 40, 47], Int[], /)
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[42, 40, 47], Float64[], SimpleFun())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[42, 40, 47], Float64[], GenericFun{Float64}())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[42, 40, 47], Float64[], StatefulFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]

    A = InteractionMatrix(Int[42, 40, 47], Float64[], KwargsFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 0)
    @test_throws BoundsError A[]
    @test_throws BoundsError A[1]
    @test_throws BoundsError getindex(A; α = 3.0)
    @test_throws BoundsError getindex(A, 1; α = 3.0)
end

@testset "single value" begin
    A = InteractionMatrix(Int[2], Int[42], 11)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (1, 1)
    @test A[] isa Int
    @test A[] == 11
    @test A[1] isa Int
    @test A[1] == 11
    @test A[1, 1] isa Int
    @test A[1, 1] == 11
    @test_throws BoundsError A[2]
    @test_throws BoundsError A[1, 2]
    @test_throws BoundsError A[2, 1]
    @test_throws BoundsError A[2, 2]
    @test_throws CanonicalIndexError A[] = 13
    @test_throws CanonicalIndexError A[1] = 13
    @test_throws CanonicalIndexError A[1, 1] = 13
    @test_throws CanonicalIndexError A[1:1] = [13]
    @test_throws CanonicalIndexError A[:, 1] = [13]
    @test_throws BoundsError A[2] = 13
    @test_throws BoundsError A[2:2] = [13]
    @test_throws BoundsError A[:, 2] = [13]

    A = InteractionMatrix{Int}(Int[2], Int[42], -)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (1, 1)
    @test A[] isa Int
    @test A[] == -40
    @test A[1] isa Int
    @test A[1] == -40
    @test A[1, 1] isa Int
    @test A[1, 1] == -40
    @test_throws BoundsError A[2]
    @test_throws BoundsError A[1, 2]
    @test_throws BoundsError A[2, 1]
    @test_throws BoundsError A[2, 2]
    @test_throws CanonicalIndexError A[] = 13
    @test_throws CanonicalIndexError A[1] = 13
    @test_throws CanonicalIndexError A[1, 1] = 13

    A = InteractionMatrix{Int}(Int[42], Int[2], -)
    @test A[1] == 40

    A = InteractionMatrix{Int}(Int[42], Int[2], /)
    @test_throws TypeError A[1]

    A = InteractionMatrix{Float64}(Int[42], Int[2], /)
    @test A isa AbstractArray{Float64, 2}
    @test A[1] isa Float64
    @test A[1] == 21.0

    A = InteractionMatrix(Int[2], Float64[42], SimpleFun())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 1)
    @test A[] isa Float64
    @test A[] == 46
    @test A[1] isa Float64
    @test A[1] == 46
    @test A[1, 1] isa Float64
    @test A[1, 1] == 46
    @test_throws BoundsError A[2]
    @test_throws BoundsError A[1, 2]
    @test_throws BoundsError A[2, 1]
    @test_throws BoundsError A[2, 2]
    @test_throws CanonicalIndexError A[] = 13
    @test_throws CanonicalIndexError A[1] = 13
    @test_throws CanonicalIndexError A[1, 1] = 13

    A = InteractionMatrix(Int[2], Float64[42], GenericFun{Float64}())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 1)
    @test A[] isa Float64
    @test A[] == 46
    @test A[1] isa Float64
    @test A[1] == 46
    @test A[1, 1] isa Float64
    @test A[1, 1] == 46
    @test_throws BoundsError A[2]
    @test_throws BoundsError A[1, 2]
    @test_throws BoundsError A[2, 1]
    @test_throws BoundsError A[2, 2]
    @test_throws CanonicalIndexError A[] = 13
    @test_throws CanonicalIndexError A[1] = 13
    @test_throws CanonicalIndexError A[1, 1] = 13

    A = InteractionMatrix(Int[2], Float64[42], StatefulFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 1)
    @test A[] isa Float64
    @test A[] == 92
    @test A[1] isa Float64
    @test A[1] == 92
    @test A[1, 1] isa Float64
    @test A[1, 1] == 92
    @test_throws BoundsError A[2]
    @test_throws BoundsError A[1, 2]
    @test_throws BoundsError A[2, 1]
    @test_throws BoundsError A[2, 2]
    @test_throws CanonicalIndexError A[] = 13
    @test_throws CanonicalIndexError A[1] = 13
    @test_throws CanonicalIndexError A[1, 1] = 13

    A = InteractionMatrix(Int[2], Float64[42], KwargsFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 1)
    @test A == 2 .* [46;;]
    @test getindex(A, :; α = 3.0) == 3 .* [46]
    @test getindex(A, :, :; α = 3.0) == 3 .* [46;;]
    @test A[] isa Float64
    @test A[] == 2 * 46
    @test getindex(A; α = 3.0) == 3 * 46
    @test A[1] isa Float64
    @test A[1] == 92
    @test getindex(A, 1; α = 3.0) == 3 * 46
    @test A[1, 1] isa Float64
    @test A[1, 1] == 92
    @test getindex(A, 1, 1; α = 3.0) == 3 * 46
    @test_throws BoundsError A[2]
    @test_throws BoundsError getindex(A, 2; α = 3.0)
    @test_throws BoundsError A[1, 2]
    @test_throws BoundsError A[2, 1]
    @test_throws BoundsError A[2, 2]
    @test_throws BoundsError getindex(A, 1, 2; α = 3.0)
    @test_throws BoundsError getindex(A, 2, 1; α = 3.0)
    @test_throws BoundsError getindex(A, 2, 2; α = 3.0)
end

@testset "single rowelem" begin
    A = InteractionMatrix(Int[2], Int[42, 40, 47], 11)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (1, 3)
    @test_throws BoundsError A[]
    @test A[1] isa Int
    @test A[1] == 11
    @test A[2] isa Int
    @test A[2] == 11
    @test A[3] isa Int
    @test A[3] == 11
    @test A[1, 1] isa Int
    @test A[1, 1] == 11
    @test A[1, 2] isa Int
    @test A[1, 2] == 11
    @test A[1, 3] isa Int
    @test A[1, 3] == 11
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[2, 1]

    A = InteractionMatrix{Int}(Int[2], Int[42, 40, 47], -)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (1, 3)
    @test_throws BoundsError A[]
    @test A[1] isa Int
    @test A[1] == -40
    @test A[2] isa Int
    @test A[2] == -38
    @test A[3] isa Int
    @test A[3] == -45
    @test A[1, 1] isa Int
    @test A[1, 1] == -40
    @test A[1, 2] isa Int
    @test A[1, 2] == -38
    @test A[1, 3] isa Int
    @test A[1, 3] == -45
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[2, 1]

    A = InteractionMatrix{Int}(Int[2], Int[42, 40, 47], \)
    @test_throws TypeError A[1]
    @test_throws TypeError A[2]
    @test_throws TypeError A[3]
    @test_throws TypeError A[1, 1]
    @test_throws TypeError A[1, 2]
    @test_throws TypeError A[1, 3]

    A = InteractionMatrix{Float64}(Int[2], Int[42, 40,47], \)
    @test A[1] isa Float64
    @test A[1] == 21.0
    @test A[2] isa Float64
    @test A[2] == 20.0
    @test A[3] isa Float64
    @test A[3] == 23.5
    @test A[1, 1] isa Float64
    @test A[1, 1] == 21.0
    @test A[1, 2] isa Float64
    @test A[1, 2] == 20.0
    @test A[1, 3] isa Float64
    @test A[1, 3] == 23.5

    A = InteractionMatrix(Int[2], Float64[42, 40, 47], SimpleFun())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 3)
    @test_throws BoundsError A[]
    @test A[1] isa Float64
    @test A[1] == 46
    @test A[2] isa Float64
    @test A[2] == 44
    @test A[3] isa Float64
    @test A[3] == 51
    @test A[1, 1] isa Float64
    @test A[1, 1] == 46
    @test A[1, 2] isa Float64
    @test A[1, 2] == 44
    @test A[1, 3] isa Float64
    @test A[1, 3] == 51
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[2, 1]

    A = InteractionMatrix(Int[2], Float64[42, 40, 47], GenericFun{Float64}())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 3)
    @test_throws BoundsError A[]
    @test A[1] isa Float64
    @test A[1] == 46
    @test A[2] isa Float64
    @test A[2] == 44
    @test A[3] isa Float64
    @test A[3] == 51
    @test A[1, 1] isa Float64
    @test A[1, 1] == 46
    @test A[1, 2] isa Float64
    @test A[1, 2] == 44
    @test A[1, 3] isa Float64
    @test A[1, 3] == 51
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[2, 1]

    A = InteractionMatrix(Int[2], Float64[42, 40, 47], StatefulFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 3)
    @test_throws BoundsError A[]
    @test A[1] isa Float64
    @test A[1] == 92
    @test A[2] isa Float64
    @test A[2] == 88
    @test A[3] isa Float64
    @test A[3] == 102
    @test A[1, 1] isa Float64
    @test A[1, 1] == 92
    @test A[1, 2] isa Float64
    @test A[1, 2] == 88
    @test A[1, 3] isa Float64
    @test A[1, 3] == 102
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[2, 1]

    A = InteractionMatrix(Int[2], Float64[42, 40, 47], KwargsFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (1, 3)
    @test_throws BoundsError A[]
    @test_throws BoundsError getindex(A; α = 3.0)
    @test A[1] isa Float64
    @test A[1] == 2 * 46
    @test getindex(A, 1; α = 3.0) == 3 * 46
    @test A[2] isa Float64
    @test A[2] == 2 * 44
    @test getindex(A, 2; α = 3.0) == 3 * 44
    @test A[3] isa Float64
    @test A[3] == 2 * 51
    @test getindex(A, 3; α = 3.0) == 3 * 51
    @test A[1, 1] isa Float64
    @test A[1, 1] == 2 * 46
    @test getindex(A, 1, 1; α = 3.0) == 3 * 46
    @test A[1, 2] isa Float64
    @test A[1, 2] == 2 * 44
    @test getindex(A, 1, 2; α = 3.0) == 3 * 44
    @test A[1, 3] isa Float64
    @test A[1, 3] == 2 * 51
    @test getindex(A, 1, 3; α = 3.0) == 3 * 51
    @test_throws BoundsError A[4]
    @test_throws BoundsError getindex(A, 4; α = 3.0)
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[2, 1]
    @test_throws BoundsError getindex(A, 1, 4; α = 3.0)
    @test_throws BoundsError getindex(A, 2, 1; α = 3.0)
end

@testset "single colelem" begin
    A = InteractionMatrix(Int[42, 40, 47], Int[2], 11)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (3, 1)
    @test_throws BoundsError A[]
    @test A[1] isa Int
    @test A[1] == 11
    @test A[2] isa Int
    @test A[2] == 11
    @test A[3] isa Int
    @test A[3] == 11
    @test A[1, 1] isa Int
    @test A[1, 1] == 11
    @test A[2, 1] isa Int
    @test A[2, 1] == 11
    @test A[3, 1] isa Int
    @test A[3, 1] == 11
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 2]

    A = InteractionMatrix{Int}(Int[42, 40, 47], Int[2], -)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (3, 1)
    @test_throws BoundsError A[]
    @test A[1] isa Int
    @test A[1] == 40
    @test A[2] isa Int
    @test A[2] == 38
    @test A[3] isa Int
    @test A[3] == 45
    @test A[1, 1] isa Int
    @test A[1, 1] == 40
    @test A[2, 1] isa Int
    @test A[2, 1] == 38
    @test A[3, 1] isa Int
    @test A[3, 1] == 45
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 2]

    A = InteractionMatrix{Int}(Int[42, 40, 47], Int[2], /)
    @test_throws TypeError A[1]
    @test_throws TypeError A[2]
    @test_throws TypeError A[3]
    @test_throws TypeError A[1, 1]
    @test_throws TypeError A[2, 1]
    @test_throws TypeError A[3, 1]

    A = InteractionMatrix{Float64}(Int[42, 40,47], Int[2], /)
    @test A[1] isa Float64
    @test A[1] == 21.0
    @test A[2] isa Float64
    @test A[2] == 20.0
    @test A[3] isa Float64
    @test A[3] == 23.5
    @test A[1, 1] isa Float64
    @test A[1, 1] == 21.0
    @test A[2, 1] isa Float64
    @test A[2, 1] == 20.0
    @test A[3, 1] isa Float64
    @test A[3, 1] == 23.5

    A = InteractionMatrix(Int[42, 40, 47], Float64[2], SimpleFun())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 1)
    @test_throws BoundsError A[]
    @test A[1] isa Float64
    @test A[1] == 1766
    @test A[2] isa Float64
    @test A[2] == 1602
    @test A[3] isa Float64
    @test A[3] == 2211
    @test A[1, 1] isa Float64
    @test A[1, 1] == 1766
    @test A[2, 1] isa Float64
    @test A[2, 1] == 1602
    @test A[3, 1] isa Float64
    @test A[3, 1] == 2211
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 2]

    A = InteractionMatrix(Int[42, 40, 47], Float64[2], GenericFun{Float64}())
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 1)
    @test_throws BoundsError A[]
    @test A[1] isa Float64
    @test A[1] == 1766
    @test A[2] isa Float64
    @test A[2] == 1602
    @test A[3] isa Float64
    @test A[3] == 2211
    @test A[1, 1] isa Float64
    @test A[1, 1] == 1766
    @test A[2, 1] isa Float64
    @test A[2, 1] == 1602
    @test A[3, 1] isa Float64
    @test A[3, 1] == 2211
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 2]

    A = InteractionMatrix(Int[42, 40, 47], Float64[2], StatefulFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 1)
    @test_throws BoundsError A[]
    @test A[1] isa Float64
    @test A[1] == 1766 * 2
    @test A[2] isa Float64
    @test A[2] == 1602 * 2
    @test A[3] isa Float64
    @test A[3] == 2211 * 2
    @test A[1, 1] isa Float64
    @test A[1, 1] == 1766 * 2
    @test A[2, 1] isa Float64
    @test A[2, 1] == 1602 * 2
    @test A[3, 1] isa Float64
    @test A[3, 1] == 2211 * 2
    @test_throws BoundsError A[4]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 2]

    A = InteractionMatrix(Int[42, 40, 47], Float64[2], KwargsFun{Float64}(2.0))
    @test A isa AbstractArray{Float64, 2}
    @test size(A) == (3, 1)
    @test_throws BoundsError A[]
    @test_throws BoundsError getindex(A; α = 3.0)
    @test A[1] isa Float64
    @test A[1] == 1766 * 2
    @test getindex(A, 1; α = 3.0) == 1766 * 3
    @test A[2] isa Float64
    @test A[2] == 1602 * 2
    @test getindex(A, 2; α = 3.0) == 1602 * 3
    @test A[3] isa Float64
    @test A[3] == 2211 * 2
    @test getindex(A, 3; α = 3.0) == 2211 * 3
    @test A[1, 1] isa Float64
    @test A[1, 1] == 1766 * 2
    @test getindex(A, 1, 1; α = 3.0) == 1766 * 3
    @test A[2, 1] isa Float64
    @test A[2, 1] == 1602 * 2
    @test getindex(A, 2, 1; α = 3.0) == 1602 * 3
    @test A[3, 1] isa Float64
    @test A[3, 1] == 2211 * 2
    @test getindex(A, 3, 1; α = 3.0) == 2211 * 3
    @test_throws BoundsError A[4]
    @test_throws BoundsError getindex(A, 4; α = 3.0)
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 2]
    @test_throws BoundsError getindex(A, 4, 1; α = 3.0)
    @test_throws BoundsError getindex(A, 1, 2; α = 3.0)
end

@testset "ordinary" begin
    A = InteractionMatrix(Int[2, 5], Int[42, 40], 11)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (2, 2)
    @test_throws BoundsError A[]
    @test A[1] isa Int
    @test A[1] == 11
    @test A[2] isa Int
    @test A[2] == 11
    @test A[3] isa Int
    @test A[3] == 11
    @test A[4] isa Int
    @test A[4] == 11
    @test A[1, 1] isa Int
    @test A[1, 1] == 11
    @test A[2, 1] isa Int
    @test A[2, 1] == 11
    @test A[1, 2] isa Int
    @test A[1, 2] == 11
    @test A[2, 2] isa Int
    @test A[2, 2] == 11

    A = InteractionMatrix{Int}(Int[2, 5], Int[42, 40], -)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (2, 2)
    @test_throws BoundsError A[]
    @test A[1] isa Int
    @test A[1] == -40
    @test A[2] isa Int
    @test A[2] == -37
    @test A[3] isa Int
    @test A[3] == -38
    @test A[4] isa Int
    @test A[4] == -35
    @test A[1, 1] isa Int
    @test A[1, 1] == -40
    @test A[2, 1] isa Int
    @test A[2, 1] == -37
    @test A[1, 2] isa Int
    @test A[1, 2] == -38
    @test A[2, 2] isa Int
    @test A[2, 2] == -35

    A = InteractionMatrix{Int}(Int[42, 40], Int[2, 5], -)
    @test A isa AbstractArray{Int, 2}
    @test size(A) == (2, 2)
    @test_throws BoundsError A[]
    @test A[1] isa Int
    @test A[1] == 40
    @test A[2] isa Int
    @test A[2] == 38
    @test A[3] isa Int
    @test A[3] == 37
    @test A[4] isa Int
    @test A[4] == 35
    @test A[1, 1] isa Int
    @test A[1, 1] == 40
    @test A[2, 1] isa Int
    @test A[2, 1] == 38
    @test A[1, 2] isa Int
    @test A[1, 2] == 37
    @test A[2, 2] isa Int
    @test A[2, 2] == 35

    A = InteractionMatrix{Int}(Int[42, 40], Int[2, 5], /)
    @test_throws TypeError A[1]
    @test_throws TypeError A[2]
    @test_throws TypeError A[3]
    @test_throws TypeError A[4]
    @test_throws TypeError A[1, 1]
    @test_throws TypeError A[2, 1]
    @test_throws TypeError A[1, 2]
    @test_throws TypeError A[2, 2]

    A = InteractionMatrix{Float64}(Int[42, 40], Int[2, 5], /)
    @test A[1] isa Float64
    @test A[1] == 21.0
    @test A[2] isa Float64
    @test A[2] == 20.0
    @test A[3] isa Float64
    @test A[3] == 8.4
    @test A[4] isa Float64
    @test A[4] == 8.0
    @test A[1, 1] isa Float64
    @test A[1, 1] == 21.0
    @test A[2, 1] isa Float64
    @test A[2, 1] == 20.0
    @test A[1, 2] isa Float64
    @test A[1, 2] == 8.4
    @test A[2, 2] isa Float64
    @test A[2, 2] == 8.0

    A = InteractionMatrix{Float64}(view(Int[42, 40], :), view(Int[2, 5], :), /)
    @test A[1] isa Float64
    @test A[1] == 21.0
    @test A[2] isa Float64
    @test A[2] == 20.0
    @test A[3] isa Float64
    @test A[3] == 8.4
    @test A[4] isa Float64
    @test A[4] == 8.0
    @test A[1, 1] isa Float64
    @test A[1, 1] == 21.0
    @test A[2, 1] isa Float64
    @test A[2, 1] == 20.0
    @test A[1, 2] isa Float64
    @test A[1, 2] == 8.4
    @test A[2, 2] isa Float64
    @test A[2, 2] == 8.0

    A = InteractionMatrix(Int[1, 2, 3], Float64[10, 20, 30], SimpleFun())
    @test A isa AbstractMatrix{Float64}
    @test eltype(A) == Float64
    @test size(A) == (3, 3)
    @test A == Float64[11 21 31; 14 24 34; 19 29 39]
    @test_throws BoundsError A[]
    @test A[5] isa Float64
    @test A[5] == 24
    @test A[2, 2] isa Float64
    @test A[2, 2] == 24
    @test_throws BoundsError A[10]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[] = 13
    @test_throws CanonicalIndexError A[5] = 13
    @test_throws CanonicalIndexError A[2, 2] = 13

    A = InteractionMatrix(Int[1, 2, 3], Float64[10, 20, 30], GenericFun{Float64}())
    @test A isa AbstractMatrix{Float64}
    @test eltype(A) == Float64
    @test size(A) == (3, 3)
    @test A == Float64[11 21 31; 14 24 34; 19 29 39]
    @test_throws BoundsError A[]
    @test A[5] isa Float64
    @test A[5] == 24
    @test A[2, 2] isa Float64
    @test A[2, 2] == 24
    @test_throws BoundsError A[10]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[] = 13
    @test_throws CanonicalIndexError A[5] = 13
    @test_throws CanonicalIndexError A[2, 2] = 13

    A = InteractionMatrix(Int[1, 2, 3], Float64[10, 20, 30], StatefulFun{Float64}(2.0))
    @test A isa AbstractMatrix{Float64}
    @test eltype(A) == Float64
    @test size(A) == (3, 3)
    @test A == 2 .* Float64[11 21 31; 14 24 34; 19 29 39]
    @test_throws BoundsError A[]
    @test A[5] isa Float64
    @test A[5] == 48
    @test A[2, 2] isa Float64
    @test A[2, 2] == 48
    @test_throws BoundsError A[10]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[] = 13
    @test_throws CanonicalIndexError A[5] = 13
    @test_throws CanonicalIndexError A[2, 2] = 13

    A = InteractionMatrix(Int[1, 2, 3], Float64[10, 20, 30], KwargsFun{Float64}(2.0))
    @test A isa AbstractMatrix{Float64}
    @test eltype(A) == Float64
    @test size(A) == (3, 3)
    @test A == 2 .* Float64[11 21 31; 14 24 34; 19 29 39]
    @test A[:] == 2 .* Float64[11, 14, 19, 21, 24, 29, 31, 34, 39]
    @test A[:, :] == 2 .* Float64[11 21 31; 14 24 34; 19 29 39]
    @test getindex(A, :; α = 3.0) == 3 .* Float64[11, 14, 19, 21, 24, 29, 31, 34, 39]
    @test getindex(A, :, :; α = 3.0) == 3 .* Float64[11 21 31; 14 24 34; 19 29 39]
    @test A[A .> 50] == 2 .* Float64[29, 31, 34, 39]
    @test getindex(A, A .> 50; α = 3.0) == 3 .* Float64[29, 31, 34, 39] # bitmask refers so non-kwargs getindex!
    @test_throws BoundsError A[]
    @test_throws BoundsError getindex(A; α = 3.0)
    @test A[5] isa Float64
    @test A[5] == 2 * 24
    @test getindex(A, 5; α = 3.0) == 3 * 24
    @test A[2, 2] isa Float64
    @test A[2, 2] == 2 * 24
    @test getindex(A, 2, 2; α = 3.0) == 3 * 24
    @test A[[5]] isa Vector{Float64}
    @test A[[5]] == Float64[2 * 24]
    @test getindex(A, [5]; α = 3.0) == Float64[3 * 24]
    @test A[[2], [2]] isa Matrix{Float64}
    @test A[[2], [2]] == Float64[2 * 24;;]
    @test getindex(A, [2], [2]; α = 3.0) == Float64[3 * 24;;]
    @test_throws BoundsError A[10]
    @test_throws BoundsError getindex(A, 10; α = 3.0)
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError getindex(A, 4, 1; α = 3.0)
    @test_throws BoundsError getindex(A, 1, 4; α = 3.0)
end

@testset "views" begin
    A = InteractionMatrix{Float64}(Int[1, 2, 3], Int[10, 20, 30], /)

    @test view(A, :, :) isa AbstractMatrix{Float64}
    @test view(A, :, :) == A
    @test InteractionMatrix(A, :, :) isa AbstractMatrix{Float64}
    @test InteractionMatrix(A, :, :) == view(A, :, :)
    @test InteractionMatrix(A, :, 1:2) == view(A, :, 1:2)
    @test InteractionMatrix(A, 2:3, :) == view(A, 2:3, :)
    @test InteractionMatrix(A, [2], [2]) == view(A, [2], [2])

    # Scalar indices preserve their dimension, unlike `view`.
    B = InteractionMatrix(A, 2, :)
    @test B isa InteractionMatrix{Float64}
    @test size(B) == (1, 3)
    @test B == view(A, 2:2, :)
    @test vec(B) == view(A, 2, :)

    C = InteractionMatrix(A, :, 3)
    @test size(C) == (3, 1)
    @test C == view(A, :, 3:3)

    D = InteractionMatrix(A, 1, 2)
    @test size(D) == (1, 1)
    @test D[1, 1] == A[1, 2]
end

@testset "getindex parity" begin
    A = InteractionMatrix{Int}([1, 2, 3], [10, 20, 30], +)
    B = collect(A)
    mask = BitVector([true, false, true, false, true, false, true, false, true])
    mask3 = BitVector([true, false, true])
    bitmask = BitMatrix([true false true; false true false; true false true])

    indexing_forms = (
        X -> X[1, :],
        X -> X[:, 2],
        X -> X[1, 1:2],
        X -> X[1:2, 2],
        X -> X[1, [1, 2]],
        X -> X[[1, 2], 2],
        X -> X[begin, :],
        X -> X[:, end],
        X -> X[1:0, 1],
        X -> X[1, 1:0],
        X -> X[1:2, 1:2],
        X -> X[1:2, :],
        X -> X[:, 1:2],
        X -> X[:, :],
        X -> X[[1, 2], [1, 2]],
        X -> X[1:2, [1, 2]],
        X -> X[[1, 2], 1:2],
        X -> X[[1 2; 1 2], [1 2; 1 2]],
        X -> X[1:2, [1 2; 1 2]],
        X -> X[[1 2; 1 2], 1:2],
        X -> X[[1 2; 1 2], 1],
        X -> X[1, [1 2; 1 2]],
        X -> X[1, 2, 1],
        X -> X[1:2, 1:2, 1],
        X -> X[1:2, 1:2, :],
        X -> X[1:2, 1:2, 1:1],
        X -> X[1, 2, 1, 1],
        X -> X[1:2, 1:2, 1, 1],
        X -> X[1:2, 1:2, 1:1, 1:1],
        X -> X[CartesianIndex(1, 2)],
        X -> X[CartesianIndex.(1:2, 1:2)],
        X -> X[[CartesianIndex(1, 1), CartesianIndex(2, 2)]],
        X -> X[CartesianIndices(X)],
        X -> X[1:2, CartesianIndex(1, 1)],
        X -> X[:],
        X -> X[LinearIndices(X)],
        X -> X[axes(X)...],
        X -> X[begin:end],
        X -> X[mask],
        X -> X[bitmask],
        X -> X[mask3, 1:2],
        X -> X[1:2, mask3],
        X -> X[mask3, mask3],
        X -> X[X .> 20],
    )

    for f in indexing_forms
        a = f(A)
        b = f(B)
        @test a == b
        @test typeof(a) == typeof(b)
        @test size(a) == size(b)
    end

    idx = eachindex(A)
    @test A[idx] == B[idx]
    @test typeof(A[idx]) == typeof(B[idx])
    @test size(A[idx]) == size(B[idx])

    @test_throws BoundsError A[1, 4]
    @test_throws BoundsError A[4, 1]
    @test_throws BoundsError A[1, 1:4]
    @test_throws BoundsError A[1:4, 1]
    @test_throws BoundsError A[1, [1, 4]]
    @test_throws BoundsError A[[1, 4], 1]
    @test_throws BoundsError A[1, 2, 2]
    @test_throws BoundsError A[1:2, 1:2, 2]
    @test_throws BoundsError A[1:2, 1:2, 1:2]
    @test_throws BoundsError A[CartesianIndex(1, 1), 1:2]
end

@testset "getindex parity with kwargs" begin
    A = InteractionMatrix(Int[1, 2, 3], Float64[10, 20, 30], KwargsFun{Float64}(2.0))
    M = 3 .* Float64[11 21 31; 14 24 34; 19 29 39]

    @test getindex(A, 1, :; α = 3.0) == 3 .* Float64[11, 21, 31]
    @test getindex(A, :, 2; α = 3.0) == 3 .* Float64[21, 24, 29]
    @test getindex(A, 1, 1:2; α = 3.0) == 3 .* Float64[11, 21]
    @test getindex(A, 1:2, 2; α = 3.0) == 3 .* Float64[21, 24]
    @test getindex(A, 1, [1 2; 1 2]; α = 3.0) == 3 .* Float64[11 21; 11 21]
    @test getindex(A, [1 2; 1 2], 1; α = 3.0) == 3 .* Float64[11 14; 11 14]
    @test getindex(A, 1:2, 1:2, 1; α = 3.0) == 3 .* Float64[11 21; 14 24]
    @test getindex(A, 1:2, 1:2, :; α = 3.0) == 3 .* reshape(Float64[11 21; 14 24], 2, 2, 1)
    @test getindex(A, 1, 2, 1; α = 3.0) == 3 * 21
    @test getindex(A, 1, 2, 1, 1; α = 3.0) == 3 * 21
    @test getindex(A, CartesianIndex(1, 2); α = 3.0) == 3 * 21
    @test getindex(A, CartesianIndex.(1:2, 1:2); α = 3.0) == 3 .* Float64[11, 24]
    @test getindex(A, [CartesianIndex(1, 1), CartesianIndex(2, 2)]; α = 3.0) == 3 .* Float64[11, 24]
    @test getindex(A, 1:2, CartesianIndex(1, 1); α = 3.0) == 3 .* Float64[11, 14]
    @test getindex(A, :; α = 3.0) == 3 .* Float64[11, 14, 19, 21, 24, 29, 31, 34, 39]
    @test getindex(A, :, :; α = 3.0) == M
    @test getindex(A, CartesianIndices(A); α = 3.0) == M
    @test getindex(A, [1 2; 1 2], [1 2; 1 2]; α = 3.0) == M[[1 2; 1 2], [1 2; 1 2]]
    @test getindex(A, A .> 50; α = 3.0) == 3 .* Float64[29, 31, 34, 39]
end

@testset "summary" begin
    A = InteractionMatrix{Int}([1, 2, 3], [10, 20, 30], +)
    @test summary(A) == "3×3 InteractionMatrix{$(Int)}"
    @test startswith(sprint(show, MIME"text/plain"(), A), "3×3 InteractionMatrix{$(Int)}:")

    B = InteractionMatrix(Int[1, 2, 3], Float64[10, 20, 30], SimpleFun())
    @test summary(B) == "3×3 InteractionMatrix{Float64}"
    @test startswith(sprint(show, MIME"text/plain"(), B), "3×3 InteractionMatrix{Float64}:")

    C = InteractionMatrix([1, 2, 3], [10, 20, 30], 42)
    @test summary(C) == "3×3 InteractionMatrix{$(Int)}"

    E = InteractionMatrix(Int[], Int[], 11)
    @test summary(E) == "0×0 InteractionMatrix{$(Int)}"

    V = InteractionMatrix(A, 2:3, [1, 3])
    @test summary(V) == "2×2 InteractionMatrix{$(Int)}"
end

struct Sum3 <: InteractionFunction{Int, Tuple{Int, Int, Int}} end
(::Sum3)(x::Int, y::Int, z::Int) = x + y + z

@testset "InteractionArray 3-D" begin
    xs = [1, 2]
    ys = [10, 20]
    zs = [100, 200]
    A = InteractionArray((xs, ys, zs), Sum3())
    B = [x + y + z for x in xs, y in ys, z in zs]

    @test A isa AbstractArray{Int, 3}
    @test A isa InteractionArray{Int, 3}
    @test size(A) == (2, 2, 2)
    @test eltype(A) == Int
    @test ndims(A) == 3

    @test A[2, 2, 2] == 222
    @test A[5] == B[5]
    @test A[2, :, 1] == B[2, :, 1]
    @test A[:, :, 2] == B[:, :, 2]
    @test A[:] == B[:]
    @test A[CartesianIndex(2, 2, 2)] == 222
    @test A[CartesianIndices(A)] == B
    @test A[A .> 150] == B[B .> 150]

    @test summary(A) == "2×2×2 InteractionArray{$(Int)}"
    @test startswith(sprint(show, MIME"text/plain"(), A), "2×2×2 InteractionArray{$(Int)}:")

    @test_throws CanonicalIndexError A[1, 1, 1] = 0
    @test_throws BoundsError A[3, 1, 1]
    @test_throws BoundsError A[1, 3, 1]
    @test_throws BoundsError A[1, 1, 3]
end

@testset "InteractionArray constructors" begin
    xs = [1, 2, 3]
    ys = [10.0, 20.0]

    A = InteractionArray{Float64}((xs, ys), (x, y) -> x + y)
    @test A isa InteractionArray{Float64, 2}
    @test A[2, 1] == 12.0
    @test A[2, 1] isa Float64

    C = InteractionArray((xs, ys), 42.0)
    @test C isa InteractionArray{Float64, 2}
    @test C[3, 2] == 42.0
    @test all(==(42.0), C)

    D = InteractionArray(
        (xs, ys),
        GenericInteractionFunction{Float64, Tuple{Int, Float64}}((x, y) -> x / y)
    )
    @test D isa InteractionArray{Float64, 2}
    @test D[3, 2] == 0.15

    E = InteractionArray(
        (xs, ys),
        ConstInteractionFunction{Float64, Tuple{Int, Float64}}(7.0)
    )
    @test E isa InteractionArray{Float64, 2}
    @test E[1, 1] == 7.0

    @test_throws ArgumentError InteractionArray((Int[], Float64[], Int[]), Sum3())
end

@testset "InteractionArray views" begin
    xs = [1, 2, 3]
    ys = [10, 20, 30]
    zs = [100, 200, 300]
    A = InteractionArray((xs, ys, zs), Sum3())

    V = InteractionArray(A, 2:3, :, [2])
    @test V isa InteractionArray{Int, 3}
    @test size(V) == (2, 3, 1)
    @test V[1, 1, 1] == A[2, 1, 2]
    @test V[:, :, 1] == A[2:3, :, 2]
    @test V.axiselems[1] == [2, 3]
    @test V.axiselems[2] == [10, 20, 30]
    @test V.axiselems[3] == [200]

    W = InteractionArray(A, 2, 2, 2)
    @test size(W) == (1, 1, 1)
    @test W[] == 222
end

@testset "public fields" begin
    xs = [1, 2, 3]
    ys = [10, 20]
    f = Sum3()
    A = InteractionArray((xs, ys, [100]), f)
    @test propertynames(A) == (:axiselems, :interact)
    @test A.axiselems[1] === xs
    @test A.axiselems[2] === ys
    @test A.interact === f

    M = InteractionMatrix{Int}(xs, ys, +)
    @test M.axiselems === (xs, ys)
    @test M.interact isa GenericInteractionFunction{Int, Tuple{Int, Int}}
    @test M.interact(1, 2) == 3
end

@testset "InteractionArray 1-D and 0-D" begin
    A = InteractionArray(([1, 2, 3],), ConstInteractionFunction{Int, Tuple{Int}}(7))
    @test A isa InteractionArray{Int, 1}
    @test size(A) == (3,)
    @test A[2] == 7
    @test A[:] == [7, 7, 7]
    @test summary(A) == "3-element InteractionArray{$(Int)}"

    E = InteractionArray((Int[],), ConstInteractionFunction{Int, Tuple{Int}}(7))
    @test E isa InteractionArray{Int, 1}
    @test size(E) == (0,)
    @test_throws BoundsError E[1]
    @test summary(E) == "0-element InteractionArray{$(Int)}"

    B = InteractionArray((), ConstInteractionFunction{Int, Tuple{}}(11))
    @test B isa InteractionArray{Int, 0}
    @test size(B) == ()
    @test B[] == 11
    @test summary(B) == "0-dimensional InteractionArray{$(Int)}"
    @test_throws CanonicalIndexError B[] = 12
end

@testset "InteractionMatrix alias" begin
    A = InteractionMatrix{Int}([1, 2, 3], [10, 20, 30], +)
    @test A isa InteractionMatrix
    @test A isa InteractionArray{Int, 2}
    @test A isa InteractionArray
    @test typeof(A) <: InteractionArray
    @test !hasproperty(A, :rowelems)
    @test !hasproperty(A, :colelems)
    @test (@test_logs A.axiselems) == ([1, 2, 3], [10, 20, 30])
    @test (@test_logs A.interact) isa GenericInteractionFunction
    @test propertynames(A) == (:axiselems, :interact)

    B = InteractionMatrix([1, 2, 3], [10, 20, 30], 42)
    @test B isa InteractionMatrix
    @test B[2, 3] == 42

    C = InteractionMatrix(
        [10, 20],
        [5, 2],
        GenericInteractionFunction{Float64, Tuple{Int, Int}}(/)
    )
    @test C isa InteractionMatrix
    @test C[1, 1] == 2.0

    D = InteractionMatrix(
        [10, 20],
        [5, 2],
        ConstInteractionFunction{Float64, Tuple{Int, Int}}(7.0)
    )
    @test D isa InteractionMatrix
    @test D[1, 1] == 7.0

    E = InteractionMatrix(A, 2:3, [1, 3])
    @test E isa InteractionMatrix
    @test size(E) == (2, 2)
    @test E[1, 1] == A[2, 1]

    F = GenericInteractionFunction{Int, Tuple{Int, Int}, typeof(+)}
    G = InteractionMatrix{Int, Int, Int, F, Vector{Int}, Vector{Int}}(
        [1, 2],
        [10, 20],
        F(+)
    )
    @test G isa InteractionMatrix
    @test G[2, 2] == 22

    H = InteractionMatrix{Int}([1, 2], [10, 20], F(+))
    @test H isa InteractionMatrix
    @test H[2, 2] == 22
end

struct RealDistFun <: InteractionFunction{Float64, Tuple{Real, Real}} end
(::RealDistFun)(x::Real, y::Real) = float(abs(x - y))

@testset "InteractionMatrix alias with covariant axis element types" begin
    A = InteractionMatrix([1, 2], [0.5, 4.0], RealDistFun())
    @test A isa InteractionMatrix
    @test A isa InteractionMatrix{Float64, Real, Real}
    @test A[2, 1] == 1.5

    B = InteractionMatrix{Float64}([1, 2], [0.5, 4.0], RealDistFun())
    @test B isa InteractionMatrix{Float64, Real, Real}
    @test B == A

    F = RealDistFun
    C = InteractionMatrix{Float64, Real, Real, F, Vector{Int}, Vector{Float64}}(
        [1, 2],
        [0.5, 4.0],
        F()
    )
    @test C isa InteractionMatrix
    @test C == A

    @test_throws ArgumentError InteractionMatrix(["a"], [1.0], RealDistFun())
end

@testset "InteractionFunction type parameter order" begin
    @test SimpleFun() isa InteractionFunction{Float64, Tuple{Int, Float64}}
    @test GenericFun{Float64}() isa InteractionFunction{Float64, Tuple{Int, Float64}}
    @test ConstInteractionFunction{Int, Tuple{Int, Int}}(42) isa
        InteractionFunction{Int, Tuple{Int, Int}}
    @test GenericInteractionFunction{Int, Tuple{Int, Int}}(+) isa
        InteractionFunction{Int, Tuple{Int, Int}}
end

@testset "plain function without element type" begin
    @test_throws ArgumentError InteractionMatrix([1, 2], [3, 4], +)
    @test_throws ArgumentError InteractionMatrix([1, 2], [3, 4], x -> x)
    @test_throws ArgumentError InteractionArray(([1, 2], [3, 4], [5, 6]), +)
    @test_throws ArgumentError InteractionArray(([1, 2],), identity)
    @test_throws "InteractionMatrix{T}" InteractionMatrix([1, 2], [3, 4], +)
    @test_throws "InteractionArray{T}" InteractionArray(([1, 2],), identity)

    # Explicit element types and non-function constants are unaffected.
    @test InteractionMatrix{Int}([1, 2], [3, 4], +)[2, 2] == 6
    @test InteractionArray{Int}(([1, 2],), identity)[2] == 2
    @test InteractionMatrix([1, 2], [3, 4], 42)[1, 1] == 42
end

struct CallableFun
    offset::Int
end
(f::CallableFun)(x::Int, y::Int) = x + y + f.offset

@testset "GenericInteractionFunction is concretely typed" begin
    f = GenericInteractionFunction{Int, Tuple{Int, Int}}(+)
    @test f isa GenericInteractionFunction{Int, Tuple{Int, Int}, typeof(+)}
    @test isconcretetype(fieldtype(typeof(f), :f))
    @test f(9, 3) == 12

    # Callable objects that are not `<: Function` are supported as well.
    g = GenericInteractionFunction{Int, Tuple{Int, Int}}(CallableFun(100))
    @test g isa GenericInteractionFunction{Int, Tuple{Int, Int}, CallableFun}
    @test g(9, 3) == 112

    A = InteractionMatrix{Float64}([1, 2], [0.5, 4.0], +)
    @test isconcretetype(fieldtype(typeof(A.interact), :f))
    @test @inferred(A[2, 1]) == 2.5
    scalar_allocs(A, i, j) = @allocated A[i, j]
    scalar_allocs(A, 2, 1)
    @test scalar_allocs(A, 2, 1) == 0
    sum_allocs(A) = @allocated sum(A)
    sum_allocs(A)
    @test sum_allocs(A) == 0
end

# Minimal vector type with indices starting at 0, standing in for an `OffsetVector`.
struct ZeroBasedVector{T} <: AbstractVector{T}
    data::Vector{T}
end
Base.size(v::ZeroBasedVector) = size(v.data)
Base.axes(v::ZeroBasedVector) = (Base.IdentityUnitRange(0:length(v.data) - 1),)
Base.getindex(v::ZeroBasedVector, i::Int) = v.data[i + 1]

@testset "axis element arrays with offset indices" begin
    zv = ZeroBasedVector([1, 2, 3])
    @test Base.has_offset_axes(zv)

    @test_throws ArgumentError InteractionMatrix(zv, [10, 20], 42)
    @test_throws ArgumentError InteractionMatrix([10, 20], zv, 42)
    @test_throws ArgumentError InteractionMatrix{Int}(zv, [10, 20], +)
    @test_throws ArgumentError InteractionArray(([1, 2], [3, 4], zv), Sum3())

    # One-based wrappers of the same data are fine.
    @test InteractionMatrix{Int}(zv.data, [10, 20], +)[3, 2] == 23
end

@testset "bounds errors refer to the interaction array" begin
    A = InteractionMatrix{Int}([1, 2, 3], [10, 20], +)
    for I in ((0, 1), (4, 1), (1, 0), (1, 3))
        err = try A[I...]; nothing catch e; e end
        @test err isa BoundsError
        @test err.a === A
        @test err.i == I
    end

    # Linear and non-scalar indices go through Base's generic indexing code.
    for I in ((7,), (2:4, 1), (:, 1:3), ([1, 0], :), (trues(4, 2),), (1, 1, 2))
        err = try A[I...]; nothing catch e; e end
        @test err isa BoundsError
        @test err.a === A
    end

    K = InteractionMatrix([1, 2], [1.0, 2.0], KwargsFun(2.0))
    err = try getindex(K, 3, 1; α = 3.0); nothing catch e; e end
    @test err isa BoundsError
    @test err.a === K
    @test err.i == (3, 1)

    B = InteractionArray(([1, 2], [10, 20], [100, 200]), Sum3())
    err = try B[1, 3, 1]; nothing catch e; e end
    @test err isa BoundsError
    @test err.a === B
    @test err.i == (1, 3, 1)
end

@testset "keyword arguments for built-in interaction functions" begin
    f = ConstInteractionFunction{Int, Tuple{Int, Int}}(42)
    @test f(1, 2) == 42
    @test f(1, 2; α = 3.0) == 42

    g = GenericInteractionFunction{Float64, Tuple{Int, Int}}((x, y; α = 1.0) -> α * (x + y))
    @test g(1, 2) == 3.0
    @test g(1, 2; α = 2.0) == 6.0
    @test_throws MethodError g(1, 2; β = 2.0)

    A = InteractionMatrix([1, 2], [10, 20], 42)
    @test getindex(A, 2, 1; α = 3.0) == 42
    @test getindex(A, 1:2, 2; α = 3.0) == [42, 42]

    B = InteractionMatrix{Float64}([1, 2], [10, 20], (x, y; α = 1.0) -> α * (x + y))
    @test B[2, 1] == 12.0
    @test getindex(B, 2, 1; α = 0.5) == 6.0
    @test getindex(B, :, 1; α = 2.0) == [22.0, 24.0]
    @test @inferred(getindex(B, 2, 1; α = 0.5)) == 6.0
end

@testset "axis element type mismatch message" begin
    @test_throws(
        "axis element array 1 has element type String, which is not a subtype of Real",
        InteractionMatrix(["a"], [1.0], RealDistFun())
    )
    @test_throws(
        "axis element array 2 has element type Char, which is not a subtype of Real",
        InteractionArray(([1], ['x']), RealDistFun())
    )
end

@testset "constructors with explicit element type" begin
    # Interaction functions
    A = InteractionArray{Int}(([1, 2], [10, 20], [100, 200]), Sum3())
    @test A isa InteractionArray{Int, 3}
    @test A[2, 2, 2] == 222
    B = InteractionArray{Float64}(([1, 2], [0.5, 4.0]), RealDistFun())
    @test B isa InteractionMatrix{Float64, Real, Real}
    @test B[2, 1] == 1.5

    @test_throws ArgumentError InteractionArray{Float64}(([1], [2], [3]), Sum3())
    @test_throws ArgumentError InteractionArray{Any}(([1], [2], [3]), Sum3())
    @test_throws ArgumentError InteractionMatrix{Int}([1], [2.0], RealDistFun())
    @test_throws "element type Float64 does not match the element type $(Int)" InteractionArray{Float64}(([1], [2], [3]), Sum3())

    # Constant values
    C = InteractionArray{Float64}(([1, 2], [10, 20, 30]), 0)
    @test C isa InteractionMatrix{Float64, Int, Int}
    @test C[2, 3] === 0.0
    D = InteractionMatrix{Float64}([1, 2], [10, 20, 30], 1)
    @test D isa InteractionMatrix{Float64, Int, Int}
    @test D[2, 3] === 1.0
    E = InteractionArray{Union{Int, Missing}}(([1, 2],), missing)
    @test eltype(E) == Union{Int, Missing}
    @test E[1] === missing
    @test_throws InexactError InteractionMatrix{Int}([1], [2], 0.5)

    # Plain functions still create generic interaction functions
    F = InteractionMatrix{Float64}([1, 2], [10, 20], /)
    @test F.interact isa GenericInteractionFunction
    @test F[2, 2] === 0.1
end

@testset "callable objects that are not functions" begin
    # Treated as constant values, as documented
    C = InteractionMatrix([1, 2], [10, 20], CallableFun(100))
    @test C isa InteractionMatrix{CallableFun}
    @test C[2, 2] === CallableFun(100)
    @test InteractionArray(([1, 2], [10, 20]), CallableFun(100)) == C

    # Wrapped in a GenericInteractionFunction, they act as interaction functions
    f = GenericInteractionFunction{Int, Tuple{Int, Int}}(CallableFun(100))
    @test InteractionMatrix([1, 2], [10, 20], f) == [111 121; 112 122]
    @test InteractionMatrix{Int}([1, 2], [10, 20], f) == [111 121; 112 122]
    @test InteractionArray(([1, 2], [10, 20]), f) == [111 121; 112 122]
end
