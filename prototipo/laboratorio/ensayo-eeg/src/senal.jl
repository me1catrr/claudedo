using Random

"""
    senal_sintetica(; fs = 250, duracion = 4, semilla = 1)

Señal sintética de prueba: seno de 10 Hz, interferencia de red de 50 Hz y ruido blanco.
Devuelve `(t, x)`. No procede de ningún registro real.
"""
function senal_sintetica(; fs = 250, duracion = 4, semilla = 1)
    rng = Random.Xoshiro(semilla)
    t = range(0; step = 1 / fs, length = fs * duracion)
    x = sin.(2π * 10 .* t) .+ 0.3 .* sin.(2π * 50 .* t) .+ 0.1 .* randn(rng, length(t))
    return t, collect(x)
end
