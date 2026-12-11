# Estado de ClaudeDo

Documento vivo. Léelo (junto con `git log`) antes de continuar en una sesión nueva.
GitHub (`main`) es la fuente de verdad; el `git push` lo ejecuta el responsable. Plan vigente:
propuesta de reorganización v3, aprobada el 11/12/2026 (resumen en [DECISIONES.md](DECISIONES.md));
[PLAN.md](PLAN.md) es el plan original, histórico. Las notas antiguas citan la «vía C» y rutas
`claude/…`: son anteriores a la separación del repositorio.

## Última actualización
**Edición 0.3.1 · 11/12/2026** (correctiva, en la rama `claude/project-thread-7xrkko`, sin publicar):
changelog 2.1.333–2.1.345 leído; novedades integradas en C1, C4, C5, C7 y C8 (selección y descartes en
[NOVEDADES.md](NOVEDADES.md)); fechas de retirada vencidas corregidas (Sonnet 4.5, modo rápido de
Opus 4.8); portada: 117 ejercicios, estados «Borrador…» coherentes con las cabeceras, Novedades 0.3.1.
Ejecutado con el binario 2.1.345 de una sesión en la nube, sin llamadas al modelo: `--help`,
`claude mcp add --help` y `claude plugin validate` sobre un plugin mínimo. En la nube, con Quarto
1.10.19 descargado: `quarto render` completo sin avisos y pruebas web 105 de 105 (las 3 de simulaciones
OJS no corren allí porque la red bloquea su CDN). **No ejecutado:** Deno, scripts Julia y simulaciones
OJS; hay que pasarlos en un Mac antes de publicar.

**Estructura 0.4.0 integrada en el sitio · 11/12/2026** (misma rama, sin publicar; prototipo aprobado
por Rafael a las 11:52 y retirado): `temario.yml` con bloques I–V (+ C2–C3 en transición a ToolsDo),
C10 y C11 solo de catálogo, 48 sesiones, semana 1 e itinerario; `generar_estructura.jl` genera
`_navegacion.yml` (barra común, lateral por semanas + catálogo) y `recursos/academia/catalogo.html`.
Capa `_extensions/academia` en todo el sitio (claro y oscuro); unidades C0–C9 como páginas de
consulta con subtítulo «C4 · Bloque II · …»; semana 1 (C0·2, C1·1, C1·2, C1·4, C4·1, C4·2, C1·5) en las
carpetas de sus unidades; `aprender/semana-1.qmd`, `laboratorio.qmd`, `mi-aprendizaje.qmd`,
`actualidad.qmd`; repositorio de ensayo en `laboratorio/ensayo-eeg/`. Comprobado en la nube:
`quarto render` sin avisos; pytest web 196/196 (sin las 3 de OJS, CDN bloqueado); node 17/17;
`generar_estructura.jl --comprobar` (Julia 1.12.7, solo YAML) 10/10. **No ejecutado:** Deno,
simulaciones OJS, pruebas Julia del ensayo y Safari. Faltan las capturas reales anotadas de
Claude Code (en el Mac). **Siguiente:** revisión de Rafael.

**Semana 2 escrita · 11/12/2026.** Sesiones C10·1 (escritorio), C10·2 (local, nube y remoto),
C11·1 (crear proyecto), C11·2 (coordinador e hilos), C11·3 (planificar), C11·4 (fases y encargos,
convención propia) y C11·6 (supervisar), contrastadas con la documentación oficial de Desktop,
Claude Code on the web, Remote Control y Projects (consultada el 11/12/2026). Plan en
`aprender/semana-2.qmd`; `temario.yml` con `semanas` 2. Comprobado: render sin avisos, pytest web
252 pasan (sin simulaciones OJS), node 17/17, `--comprobar` correcto, tests sin respuesta más larga.
La práctica de C11 usa un repositorio privado `ensayo-eeg` (datos sintéticos). Por hacer: revisión
en Safari, capturas reales, C11·5, C11·7–8, C10·3–4. Rafael pidió parar aquí.

**Edición anterior:**
**Edición 0.3.0 · 25/11/2026** («Actualiza ClaudeDo», procedimiento en [ACTUALIZAR.md](ACTUALIZAR.md)):
changelog 2.1.310–2.1.332 leído; novedades integradas en C1–C9 (selección y descartes en
[NOVEDADES.md](NOVEDADES.md)); modelos Fable 5.2, Opus 5.5, Sonnet 5.5 y Haiku 5.5 en `modelos`
de `_variables.yml`; página pública `actualizaciones.qmd`. Comprobaciones con el binario 2.1.330
de la aplicación de escritorio; terminal en 2.1.304 (el responsable puede ejecutar
`claude update`). **Pendiente**: revisión visual del responsable y autorización de push;
comprobar en 2.1.332 lo que consta solo como documentación o changelog.

**Cierre técnico (25/11/2026).** Instalaciones de Claude Code en el equipo del responsable:
`~/.local/bin/claude` → 2.1.304 (nativa, primera en PATH); `/opt/homebrew/bin/claude` → 2.1.300
(paquete npm global `@anthropic-ai/claude-code` bajo el prefijo de Homebrew, no el cask; aparece dos
veces porque `/opt/homebrew/bin` está duplicada en PATH); aplicación de escritorio 2.1.330;
extensión de Cursor 2.1.330; extensión de VS Code 2.1.306. Última oficial: 2.1.332 (npm `latest`;
`stable` = 2.1.326). Ninguna copia es 2.1.332: lo ejecutado sigue siendo con 2.1.330. Pruebas: C9
26/26 pytest (uv, anthropic 2.14.0, transporte simulado) y 4/4 puente Julia; C8 16/16 (prueba
corregida: ya no escribe en `registro-tarea.log` y comprueba que no cambia el repositorio); C7
14/14; C5 10/10; Deno 29/29; web 108/108 (`test_vista` incluye ahora `actualizaciones.html` y
`about.html`); enlaces oficiales de «Actualizaciones»: 15/15 con HTTP 200. Tabla de modelos de
«Actualizaciones» reducida a tres columnas (sin desplazamiento a 390 px). Diagnóstico de la
configuración global del responsable entregado aparte (fuera del repositorio).

## Fase actual
**Fase 2 · Arquitectura docente**: cerrada el 23/10/2026 (los componentes interactivos se construyen en la unidad que los usa).
**C0–C9 redactadas.** Siguiente: revisión final transversal (coherencia, enlaces, verificación de pendientes) y `INFORME.md`. Entorno: `uv` 0.13.5, `deno` 2.7.14, `pwsh` 7.6.8 (macOS; no Windows PowerShell 5.1); Claude Code instalado 2.1.306.

## Hecho
| Fecha | Paso | Comprobación |
|---|---|---|
| 23/10/2026 | Fase 0: rama, `temario.yml` de la vía C (títulos y 94 temas; sin Typst), esqueletos C1–C9 regenerados, índice de la vía, referencias «C0.2» → «C0.5» en M0, M5, M6 y M7 | `generar_estructura.jl --comprobar`: 64 correctas |
| 23/10/2026 | Registro de 73 comandos y fuentes de Claude Code (commit 0f6868d) | YAML válido; 67 verificados, 3 cambiados, 1 eliminado, 2 pendientes |
| 23/10/2026 | C0 en diez temas: historia (C0.1), redes y transformers (C0.2), asistentes y agentes (C0.4), supervisión humana (C0.9); 2 simulaciones OJS; línea temporal (15 hitos, 2 con fuente secundaria declarada); 9 referencias nuevas; diapositivas | `quarto render` sin avisos; 15 citas resueltas; 20 ejercicios; Deno 34/34 |
| 23/10/2026 | Fase 2.1: `claude/_versiones.yml` + `scripts/version_unidad.lua` (rótulo bajo el título, falla si falta la entrada) | `quarto render` de C0 y C1: rótulo visible, sin avisos |
| 23/10/2026 | Fase 2.2: `scripts/auditar_claude.jl --comprobar` (versiones, registro de comandos, versión instalada 2.1.306) | Verificado: 10 unidades, 73 comandos, 2 avisos (`gh-pr`, `gsd` pendientes) |
| 23/10/2026 | Fase 2.3: `grid` en `_quarto.yml` (cuerpo 880 px) y CSS adaptable (tablas y código con desplazamiento propio, `.dos-columnas`) | Render de C0 sin avisos; **sin prueba visual** (falta Playwright) |
| 23/10/2026 | Fase 2.4: `pyproject.toml` + `uv.lock` (pandas, openpyxl, matplotlib; dev: pytest, playwright); `pruebas/web/test_vista.py` (5 anchuras sobre la vía C) | **Verificado**: 55/55 (sin desbordamiento, recursos rotos ni errores JS); captura de C0 a 390 px revisada |
| 23/10/2026 | Fase 2.5: `pruebas/web/test_enlaces.py` (enlaces y anclas internos de la vía C); corregido el enlace «Diapositivas» (`slides.qmd` → `slides.html`) en C0–C9 | **Verificado**: 21/21 |
| 23/10/2026 | Fase 2.6: portada de la vía C (itinerarios, niveles, estado) y datos sintéticos A–E (`scripts/datos/generar_casos.jl`, semilla 20261023, fichas `.meta.toml`) | Portada: render y 26 pruebas web verdes. Datos: salida idéntica en dos ejecuciones; picos del caso E en 12,5 y 41,0 Hz (DFT directa) |
| 23/10/2026 | Fase 2.7: hoja de consulta generada (`scripts/generar_hoja.jl` → `claude/hoja-consulta.qmd` y `descargas/hoja-consulta.txt`), enlazada desde la portada | `--comprobar` al día; render sin avisos |
| 23/10/2026 | Fase 3.1: auditoría de C0 (v0.3.0): analogía modal, atención causal/bidireccional, objetivo de entrenamiento frente a verificación factual, interpretación de softmax, seudonimización, vigencia del Reglamento 2024/1689 y su ómnibus 2026/1744, bins frente a resolución efectiva; `omnibus2026` en la bibliografía | Ejercicios numéricos recalculados (0,1; 0,8808; 0,982); enlaces externos: 21/27 en 200, 5 con 403 de bots, 1 artefacto del extractor; EUR-Lex sin acceso (normativa **solo con fuentes secundarias**); pruebas de interacción de las simulaciones (2/2) |
| 23/10/2026 | Fase 3.2: **C1 redactada** (v0.2.0): nueve temas, 10 ejercicios intercalados, práctica con el caso A (cifras de referencia recalculadas con Julia: 109/108/5, 6 069 845,38 €), portada TikZ, diapositivas, 9 fuentes nuevas | Render sin avisos; pruebas web verdes. Estado «pendiente de revisión»: planes y límites vía resúmenes automáticos |
| 23/10/2026 | Pruebas web ampliadas: imágenes decodificadas, accesibilidad HTML (ids, alt, h1) y duplicado «Referencias» en el índice (se oculta con CSS acotado) | Verificado |
| 23/10/2026 | Fase 3.3: **C2 redactada** (v0.2.0, solo macOS y Windows): once temas, 12 áreas del prompt maestro, 17 ejercicios intercalados, tres prácticas (inspección de proyecto Quarto, automatización Python + informe, auditoría de comandos de IA), proyecto `_ejemplo/proyecto-viga` con script Python (6 pruebas pytest) y scripts `ejecutar.zsh`/`ejecutar.ps1`; títulos de C2 ajustados en `temario.yml` | Zsh 5.9 y **PowerShell 7.6.8 sobre macOS** ejecutados con las mismas salidas (3 TODO, 2049 líneas, f_dominante 12,5 Hz, SHA-256 idéntico); códigos de salida 0/2/3 probados en ambas shells. **No ejecutadas**: órdenes solo de Windows (`Get-Acl`, `icacls`, winget, Programador de tareas), red y `launchctl` (plist validado con `plutil -lint`) |
| 23/10/2026 | Fase 3.4: **C3 redactada** (v0.2.0): diez temas, 14 ejercicios intercalados, ejercicio central rama → Claude Code → pruebas → diff → integración, portada TikZ, diapositivas, 4 fuentes nuevas; prueba de C2 hecha robusta (lee columnas por nombre) | Git 2.55.0 probado en repositorios temporales (flujo, ramas, conflicto, rebase, merge, tag, stash, revert, worktree, ignorados); solución de referencia: 8 pruebas, pico_a_pico = 2,56584 (parche con `git apply --check`); YAML de Actions validado en local. **No ejecutado**: Claude Code en el ejercicio, GitHub (remotos, PR, Actions) |
| 23/10/2026 | Fase 3.5: **C4 redactada** (v0.2.0): nueve temas, 11 ejercicios intercalados, Simulación 3 (evaluador de reglas de permisos `recursos/js/componentes/permisos.js`, 9 pruebas Deno y 1 de navegador), `CLAUDE.md` de ejemplo, tabla de comandos cambiados, práctica con lectura del `CLAUDE.md` y `.claude/settings.json` reales, portada, diapositivas, 4 fuentes nuevas | `claude --help` 2.1.306 contiene las opciones citadas; `claude doctor` ejecutado. **No ejecutado**: instalación en macOS/Windows, sesión interactiva de la práctica (requieren cuenta y red) |
| 23/10/2026 | Fase 4.1: **C5 redactada** (v0.2.0): nueve temas, 14 ejercicios intercalados, ejemplo `_ejemplo/` en Python y Julia (media_movil y detectar_picos, versión errónea para depurar y traducción MATLAB→Julia), portada, diapositivas, 3 fuentes nuevas | Ejecutado: 10 pruebas pytest, 10 aserciones Julia; coincidencia Python/Julia sobre el caso E (23 picos > 0,8; índices desplazados 1). **No ejecutado**: MATLAB (no instalado), diálogos con Claude |
| 23/10/2026 | Fase 4.2: **C6 redactada** (v0.2.0): ocho temas, 11 ejercicios intercalados, cinco casos sintéticos (A–E), tres figuras CairoMakie (SVG), informe Quarto de ejemplo del caso E (`engine: julia`, HTML y PDF), Excel (XLSX.jl/openpyxl), lotes y laboratorios; `temario.yml`: C6.8 pasa a «turnos y vibración» (decisión aprobada); referencia Harris 1978 verificada en Crossref | Ejecutado: 23 aserciones Julia y 8 pruebas Python (cifras idénticas en ambos lenguajes); informe renderizado a HTML y PDF con Quarto 1.10.19. **No probado**: Excel de Microsoft; diálogos con Claude |
| 23/10/2026 | Fase 5.1: **C7 redactada** (v0.2.0): mapa de mecanismos, skill `validar-tabla` (CSV/XLSX → informe Quarto), hooks (`validar-comando` en Zsh y PowerShell, `comprobar-calidad`), subagente `revisor-datos`, servidor MCP local de solo lectura; 6 fuentes | Ejecutado fuera de Claude Code: 14 comprobaciones de hooks, 6 pruebas pytest de la skill, cliente del SDK `mcp` 2.3.0 contra el servidor. **No ejecutado**: nada dentro de una sesión de Claude Code, `claude mcp add` |
| 23/10/2026 | Fase 5.2: **C8 redactada** (v0.2.0): modo no interactivo con límites, subagentes/worktrees/equipos, Actions, sandbox, evaluación de GSD (no verificado en su repositorio) | `ejecutar_tarea.sh` y `.ps1` probados con un `claude` falso: 15 comprobaciones Zsh + PowerShell 7 en macOS; YAML y plist solo sintácticos. **No ejecutado**: llamadas reales, Actions, Docker, launchctl |
| 23/10/2026 | Fase 5.3: **C9 redactada** (v0.2.0): API, errores, coste, salida estructurada, evaluación, proyecto integrador (informe Quarto con IA opcional) | SDK `anthropic` 2.2.0 sobre transporte simulado: 26 pruebas pytest + 4 aserciones Julia (puente). **Ninguna llamada real**. Reglas de la API desde la skill `claude-api` (fuente secundaria) |
| 23/10/2026 | Modelo didáctico, niveles y etiquetas de ejecución ([MODELO.md](MODELO.md)) | Revisado manualmente |
| 23/10/2026 | Dependencias de la fase 2: Julia (DataFrames 1.8.2, CSV 1.1.0, XLSX 0.13.2, CairoMakie 0.15.16) y Python (`pandas`, `openpyxl`, `matplotlib`; pytest 9.1.1) | `julia ok`; `python ok`; `pytest 9.1.1` |
| 03/11/2026 | Diseño visual como el de JuliaDo (barra clara, tokens violeta que ya no pisa `styles.css`, áreas en azul/verde azulado/naranja, portada con tarjetas de área, colofón con `_variables.yml`); `styles.css` deja la base común. Cajas `.novedad` con lo que afecta al curso de Claude Code 2.1.310–2.1.317 (C1, C4, C7, C8, C9) y su resumen en la portada | `quarto render` del sitio completo sin avisos; cajas y citas comprobadas en el HTML; capturas con Chromium headless a 1280 px. **No ejecutadas** las pruebas Playwright (no hay `.venv`; `uv sync` necesita red). Novedades **no ejecutadas**: solo changelog |
| 03/11/2026 | Separación de los sitios hermanos (barra, portada, «Acerca de», menciones en C0, C2, C3, C4 y C8, README, CITATION, licencia, `temario.yml` con perfil `estudiante`, `_migracion/` eliminada). Estética: cabecera con color fijo en el YAML, portada en cinco secciones, subtítulos «Cx · Área …», indicador de versión en una línea | `quarto render` del sitio sin avisos; **pruebas web 97/97** (`.venv`); Deno 33/33; auditoría y `generar_estructura.jl --comprobar` correctas; capturas a 1280 y 390 px |

## Pendiente inmediato (Fase 2)
1. ~~Indicador de versión~~ (hecho).
2. ~~auditar_claude.jl~~ (hecho); falta la hoja de consulta generada desde `comandos.yml`.
3. ~~Diseño responsive y portada~~ (hecho).
4. Componentes (ciclo del agente, explorador de terminal, visualizador Git, jerarquía de CLAUDE.md…): **aplazados**; cada uno se crea con su unidad (C2, C3, C4, C7), con alternativa textual y prueba Deno.
5. ~~Dependencias Julia y Python~~ (instaladas el 23/10/2026). Datos sintéticos A–E hechos.
6. ~~Playwright y enlaces~~ (hechos); falta probar la interacción de las simulaciones de C0.

## Pruebas ejecutadas (última vez)
| Prueba | Resultado | Fecha |
|---|---|---|
| `generar_estructura.jl --comprobar` | Verificado (64/64) | 23/10/2026 |
| `generar_bibliografia.jl --comprobar` | Verificado (30 entradas) | 23/10/2026 |
| Deno `recursos/js/` | Verificado (43/43) | 23/10/2026 |
| `quarto render` del sitio completo | Verificado (sin errores; control de `docs/` en verde) | 23/10/2026 |
| `using DataFrames, CSV, XLSX, CairoMakie` | Verificado (`julia ok`) | 23/10/2026 |
| `import pandas, openpyxl, matplotlib` y `pytest --version` | Verificado (`python ok`, pytest 9.1.1) | 23/10/2026 |
| Playwright 5 anchuras, vía C (Chromium headless) | Verificado (55/55; Safari no probado) | 23/10/2026 |
| Interacción de las simulaciones OJS de C0 | Verificado (2/2, Chromium) | 23/10/2026 |

## Bloqueos y acciones del responsable
- Dependencias Julia y Python: instaladas y comprobadas el 23/10/2026. `Project.toml`, `Manifest.toml`, `pyproject.toml` y `uv.lock` quedan modificados, sin commit.
- Playwright y Chromium: descarga con confirmación (Fase 2).
- FigureLabs: el responsable añadirá el dominio de descarga a `.claude/settings.local.json`.
- Publicación: al cerrar cada fase, `main` local queda adelantado por avance rápido; el responsable ejecuta `git push` (el entorno aislado no llega a GitHub).

## Problemas conocidos
- Ninguno abierto en este repositorio. (La nota sobre páginas M/J/L/R se refería al repositorio de
  origen, anterior a la separación.)

## Notas de entorno
- uv necesita `dangerouslyDisableSandbox` (caché `~/.cache/uv` fuera del sandbox). Playwright de pip espera Chromium 1248; se usa el headless shell ya en caché (`PLAYWRIGHT_CHROMIUM` para otra ruta).
- El servidor de pruebas es flaky con JS de Quarto: la prueba recarga una vez antes de fallar.
- `pwsh` 7.6.8 en macOS permite verificar PowerShell 7 pero no Windows PowerShell 5.1 ni Windows.
- Crear la carpeta `datos/` exigió salir del sandbox (bloquea el directorio padre de los datos protegidos); los ficheros sintéticos se escriben ya dentro del sandbox.
- `_site/` contiene ficheros duplicados con sufijo « 2» (síntoma de sincronización de Escritorio con iCloud, que choca con la decisión de no sincronizar el repositorio). Son residuos ignorados por Git; conviene mover el repositorio fuera de Escritorio.
- Código en línea largo desbordaba en móvil: corregido con `white-space: pre-wrap` en `styles.css`.
- Quarto avisa de «fenced div» si falta una línea en blanco antes de `::: {.solucion}`/`.opciones` o antes de un cierre `:::` tras un párrafo: dejar siempre línea en blanco.
- Quarto con `engine: julia` encuentra los paquetes solo si el `.qmd` está bajo un árbol con `Project.toml`; en una carpeta aislada falla («Package CairoMakie not found»). Ningún `.qmd` de las vías M/J/L usa aún `engine: julia`, así que no existe `_freeze/`; los informes de ejemplo están en carpetas `_ejemplo` (excluidas del render del sitio).
