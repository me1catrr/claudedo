# Ensayo EEG (repositorio de práctica)

Repositorio mínimo para las sesiones de la primera semana de ClaudeDo (C4·1, C4·2 y C1·5).
Todos los datos son **sintéticos**: se generan con una semilla fija dentro del propio código.
No contiene registros reales ni datos personales.

- `src/Filtrado.jl`: una media móvil centrada, el punto de partida del filtro que planificarás.
- `src/senal.jl`: genera una señal de prueba (10 Hz más ruido de 50 Hz y ruido blanco).
- `test/runtests.jl`: pruebas con resultados conocidos.

Pruebas: `julia test/runtests.jl` (solo usa la biblioteca estándar).

Contenido CC BY-SA 4.0; código MIT.
