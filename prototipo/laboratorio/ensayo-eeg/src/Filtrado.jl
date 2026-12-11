module Filtrado

export media_movil

"""
    media_movil(x, n)

Media móvil centrada de ventana impar `n`. En los bordes promedia solo las muestras disponibles.
"""
function media_movil(x::AbstractVector{<:Real}, n::Integer)
    isodd(n) && n >= 1 || throw(ArgumentError("la ventana n debe ser impar y positiva"))
    m = n ÷ 2
    N = length(x)
    return [sum(@view x[max(1, i - m):min(N, i + m)]) / (min(N, i + m) - max(1, i - m) + 1)
            for i in 1:N]
end

end
