using Test
include(joinpath(@__DIR__, "..", "src", "Filtrado.jl"))
include(joinpath(@__DIR__, "..", "src", "senal.jl"))
using .Filtrado

@testset "media_movil" begin
    @test media_movil(ones(10), 3) ≈ ones(10)
    @test media_movil([1.0, 2.0, 3.0], 3) ≈ [1.5, 2.0, 2.5]
    @test_throws ArgumentError media_movil(ones(5), 2)
end

@testset "senal_sintetica" begin
    t, x = senal_sintetica()
    @test length(t) == length(x) == 1000
    @test senal_sintetica()[2] == x   # misma semilla, misma señal
end
