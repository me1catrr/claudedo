# ClaudeDo — instrucciones para Claude Code

## Qué es este proyecto
Web de autoformación en Quarto: *ClaudeDo — Aprende Claude haciendo*, IA aplicada al
trabajo profesional, la programación y la investigación con Claude y Claude Code.
Responsable único: Rafael Castro Triguero (GitHub `me1catrr`). Se publica en
https://me1catrr.github.io/claudedo/.

**Edición 0.4.0: manual personal de autoaprendizaje en microsesiones.** El curso se recorre
en **sesiones de 30 minutos** (máximo 40), una al día, organizadas por **semanas**. Cada sesión
es una página propia dentro de la carpeta de su unidad (`c4-claude-code/s2-plan.qmd` = C4·2)
con cinco pasos: Comprender · Observar · Practicar · Verificar · Consolidar.
Las páginas largas de unidad (`c0-fluidez/index.qmd` … `c9-api/index.qmd`) quedan como
**páginas de consulta**. Cinco bloques en `temario.yml`: I Comprender la IA (C0, C1) ·
II Trabajar con Claude (C10, C11, C4) · III Programar e investigar (C5, C6) · IV Personalización
y agentes (C7, C8) · V Consulta profesional (C9). C2 (terminal) y C3 (Git) están **en transición
a ToolsDo**: sus páginas siguen para no romper enlaces. C10 y C11 solo existen en el catálogo de
sesiones (`pagina: false`) hasta que se escriban. Los identificadores C0–C11 y los slugs son
rutas públicas: no se cambian.

ClaudeDo trata **solo Claude, Claude Code y su ecosistema**. Los únicos enlaces a otros sitios del
autor son **ToolsDo** (terminal, Git, editores, Quarto…) y **JuliaDo** (el lenguaje). Los proyectos
de investigación del autor aparecen solo como «EEG» y «actigrafía», sin nombrarlos (repo público).

## Seguimiento del curso
El plan, el estado, las decisiones, el modelo didáctico, las fuentes y el registro
verificado de comandos están en `_curso/` (no se publica). Léelo antes de seguir
trabajando en las unidades. Las notas anteriores a la separación citan rutas con el
prefijo `claude/`: son históricas.

## Trabajo en varios equipos
El responsable trabaja en varios Mac (despacho, portátil, casa). GitHub es la fuente de verdad
del repositorio; cada equipo tiene su clon en `~/Proyectos/claudedo`.
- **Al empezar.** El hook `SessionStart` (`.claude/hooks/comprobar-sincronizacion.sh`) hace
  `git fetch` e informa. Si la copia va por detrás, tiene commits sin subir o cambios sin
  commit, díselo al usuario antes de editar nada y propón cómo resolverlo.
- **Memoria.** Lo que haya que recordar del proyecto se escribe en `_curso/` (`ESTADO.md`,
  `DECISIONES.md`), no en la memoria automática de Claude, que es local de cada equipo.
- **Al cerrar.** Actualiza `_curso/ESTADO.md`, propón el commit y recuerda que, antes de
  cambiar de equipo, hace falta el push (que sigue requiriendo petición explícita).
- **Satélite en iCloud.** Lo que Git no lleva pero debe estar en todos los equipos vive en
  `iCloud Drive/Claude/claudedo/` y se enlaza desde aquí: `docs/` (apuntes de consulta) y
  `_bandeja.md` (ideas apuntadas desde el iPhone o el iPad). Al empezar una sesión, si
  `_bandeja.md` tiene entradas, resúmelas y propón dónde llevarlas (`_curso/PLAN.md`,
  `_curso/NOVEDADES.md`…); vacía solo las que el usuario dé por tramitadas.
  `datos/privados/` y `_capturas/` no van a iCloud: los primeros no salen de este equipo y las
  segundas se regeneran con las pruebas.

## Fuente de verdad
`temario.yml` define identificadores, títulos, carpetas, prerrequisitos, perfiles, temas,
**bloques**, **sesiones** de cada unidad, **semanas** e **itinerario**. No inventes unidades,
sesiones ni identificadores. Si algo falta o cambia, propón primero el cambio en `temario.yml`
y espera aprobación.

`julia --project=. scripts/generar_estructura.jl` regenera desde él `_navegacion.yml` (barra
superior común y barra lateral por semanas + catálogo) y `recursos/academia/catalogo.html`
(sesiones para «Mi sesión de hoy», el plan de la semana y el progreso). Tras añadir o enlazar
una sesión (campo `pagina`), ejecútalo. `--comprobar` revisa cabeceras y que existan las
páginas de sesión declaradas. Una unidad nueva lleva entrada en `_versiones.yml` solo cuando
tenga página de consulta. No se crean páginas vacías de antemano.

## Conceptos frente a herramientas
- Los **conceptos** (cómo funciona un modelo, límites, delegar y verificar, privacidad,
  integridad) se redactan sin depender de una versión concreta.
- Las **instrucciones de herramienta** (comandos, opciones, menús, configuración) se
  comprueban contra la documentación oficial y se registran en `_curso/comandos.yml`; cada
  unidad declara en `_versiones.yml` su versión y su comprobación técnica, que
  `scripts/version_unidad.lua` muestra bajo el título. No marques «verificado» sin haber
  ejecutado la comprobación.

## Convenciones de contenido
- Español de España. Término técnico inglés entre paréntesis la primera vez.
- macOS (Terminal, Zsh) y Windows (PowerShell); WSL solo como nota cuando una herramienta
  lo exija.
- Ejemplos en Julia y Python (con `uv`); su versión probada vive en `_ejemplo/` de la unidad,
  con sus pruebas.
- No reproduzcas texto de libros ni de fuentes con copyright: redacta con palabras propias y
  cita con `recursos/bibliografia.bib`. No copies texto, figuras ni capturas de cursos o
  documentación de Anthropic (AI Fluency es CC BY-NC-SA, incompatible con CC BY-SA).

## Plantilla de sesión (0.4.0)
Cabecera: `title`, `subtitle` (el objetivo en una frase), `sesion: "C4·2"`, `duracion: 30`,
`ruta: "Bloque / Unidad / Tema"`, `competencia`, `competencia-id` (igual que en el catálogo:
`c4-2`), `requiere`, `evidencia` (Ejecutado, Documentado, Simulado), `necesitas` (lista de lo que
hay que tener abierto) y `toc: false`. Cuerpo: cinco `## Paso {.etapa minutos="n"}` que suman
30. Componentes (capa academia): `.concepto`, `.laboratorio` (ejemplo ilustrativo),
`.precaucion`, `.verificacion`, `.consulta` (con `.consulta-texto` y `.devolver-texto`),
`.orden data-titulo="Ejecutar · …" carpeta="…"` con «**Qué hace.**», ```` ```{.salida} ````,
`.prompt` (petición para Claude Code), `.claves` («Lo que te llevas», al empezar Consolidar) y
`.autoevaluacion` con `.test data-correcta="n"`. En los tests, la respuesta correcta **nunca** es
la opción más larga. Sin «Pídeselo a Claude» ni diapositivas nuevas.

## Plantilla de las páginas de consulta (unidades C0–C9)
1. Objetivos y prerrequisitos
2. Teoría breve
3. Práctica guiada
4. «Pídeselo a Claude»: `.callout-tip` con el prompt y un apartado *Verifica*
5. Ejercicios
6. «La doy por superada si…»
Sus `slides.qmd` (reveal.js) se mantienen, pero no se crean diapositivas nuevas.

## Metadatos obligatorios en la cabecera de cada unidad
`id`, `title`, `via: C`, `nivel`, `requiere`, `perfil`, `estado` (borrador | revisado |
publicado) y `verificado` (versiones de Claude Code y Julia con las que se comprobó).

## Código y entornos
- Entorno Julia en la raíz (`Project.toml` + `Manifest.toml`) para scripts y ejemplos.
  Ninguna página del sitio ejecuta Julia al compilar.
- Python: entorno gestionado con `uv` (`pyproject.toml`). No uses conda.

## Nombres heredados
El paquete TikZ `recursos/tikz/resonancia.sty` y el prefijo `resonancia:ej:` de las claves de
`localStorage` en `recursos/js/ejercicios.js` conservan su nombre de origen: cambiarlos obligaría
a tocar todas las figuras y borraría las respuestas ya guardadas. No son enlaces ni menciones
visibles. Estos ficheros ya no se sincronizan con otros repositorios.

## Estilos (capa academia, 0.4.0)
- `_extensions/academia/`: formato `academia-html`, común a ClaudeDo, ToolsDo y JuliaDo.
  Tema claro «papel» y oscuro (`respect-user-color-scheme`), tipografía del sistema, rejilla
  que crece con la ventana (`academia-rejilla.css`, generada con
  `python3 scripts/generar_rejilla.py _site` tras un render; luego, render otra vez), cabecera
  de sesión, barra de pasos, cajas, `.orden`, consulta externa y progreso en `localStorage`
  (`claudedo:v1:progreso`). Barra superior común: Inicio · Aprender · Laboratorio · Mi
  aprendizaje · Actualidad. Pasos con la misma paleta en las tres webs.
- `recursos/academia/claudedo.css`: solo la marca (violeta `#5b34a8`). `styles.css`:
  componentes de las páginas de consulta (ejercicios, teoremas, índices, versión), con su
  bloque de modo oscuro al final.
- Portada (`index.qmd`): «Mi sesión de hoy» (primera sesión sin completar del itinerario),
  «Mi semana», un titular de Actualidad e itinerarios; cabe en la ventana en escritorio
  (`ajustarPortada` en `academia-js.html`). Lo que antes iba en la portada está en «Acerca de»
  y en Actualidad.
- Subtítulo de las páginas de consulta: «C4 · Bloque II · Trabajar con Claude».
- `recursos/js/navbar-activo.html`: deja activo el enlace de la página; en sesiones y
  unidades, «Aprender».

## Actualizar ClaudeDo
Cuando el responsable pida «Actualiza ClaudeDo», sigue `_curso/ACTUALIZAR.md` (consultar versiones
y novedades oficiales, comparar, seleccionar en `_curso/NOVEDADES.md`, integrar en las unidades,
comprobar, registrar en `_versiones.yml`/`_variables.yml`/`comandos.yml`/bibliografía, renderizar y
entregar un informe). La página pública `actualizaciones.qmd` se genera desde `_versiones.yml`
(`curso.historial`) con `scripts/actualizaciones.lua`. Los datos de los modelos viven solo en
`modelos` de `_variables.yml`. Sin push ni publicación hasta que el responsable revise la web local.

**Novedades que aún no se pueden integrar.** Se señalan en la sección de la unidad con
`::: {.callout-note .novedad icon=false title="Novedad · Claude Code 2.1.3xx · por incorporar"}`,
citando `@anthropic-changelog` y cerrando con `[…]{.novedad-estado}` (leída, no ejecutada). Al
integrarla en el texto (y registrar el comando en `_curso/comandos.yml`), se quita su caja.

## Figuras, cajas y bibliografía
- **Reparto de figuras.** TikZ para esquemas y diagramas; Makie u OJS para datos y
  simulaciones; FigureLabs solo para ilustraciones conceptuales (máximo 10 en el curso).
  Nada de capturas de páginas como sustituto del texto.
- **TikZ.** Fuente `fig/nombre.tex` con `\usepackage{resonancia}`. Se compila con
  `julia --project=. scripts/compilar_tikz.jl` y se commitean el `.tex` y el `.svg`.
- **Figuras en la página.** Pie, `{#fig-…}` y `fig-alt` obligatorios. El color nunca es la única señal.
- **Componentes interactivos** (`recursos/js/componentes/`): se construyen con la unidad que
  los usa y llevan prueba Deno.
- **Bibliografía.** Una sola fuente, `recursos/bibliografia.bib`, con `keywords` y
  `verificado`. Las páginas que citan llevan
  `citation-location: margin`. Informe: `julia --project=. scripts/generar_bibliografia.jl`.
- **Historia y noticias.** Solo hechos comprobados en una fuente que se enlaza (con fecha de
  consulta); si hay discrepancia entre fuentes, se dice.
- **Licencias.** Contenido CC BY-SA 4.0; código MIT.

## Ejercicios intercalados
`::: {.ejercicio tipo="…" id="…" respuesta="…" tol="1%" unidad="…"}` con hijos `.pista`,
`.solucion`, `.opciones`, `.retro`, `.rubrica` y `.criterios`. Tipos: `vf`, `opcion`,
`numerico`, `abierta`, `programacion`, `investigacion` y `encuesta`. Todo ocurre en el
navegador y se guarda en `localStorage`; nada se envía (coherente con C0).

## Datos
- `datos/sinteticos/curso-claude/`: casos A–E, públicos, con ficha `.meta.toml`; se regeneran
  con `scripts/datos/generar_casos.jl`.
- `datos/privados/`: NUNCA lo leas, listes, copies ni menciones su contenido.

## Apuntes de consulta (solo locales)
`docs/` (ignorada por Git) puede guardar PDF de consulta. Consulta solo los necesarios cuando
el usuario lo pida; cita título y página; no enlaces ni copies los PDF.
`scripts/no_publicar_docs.ts` comprueba tras el render que `docs/` no llegue a la web.

## Forma de trabajar
- Antes de cambios que afecten a varios ficheros, presenta un plan y espera aprobación.
- Tras editar una página, compruébala con `quarto render <fichero>`.
- Nunca ejecutes `git push`, `quarto publish`, `gh repo create` ni cambies la configuración de
  GitHub sin petición explícita.
- Commits pequeños, mensaje en español en imperativo: «Añade la unidad C10».
- Créditos de IA: es un repositorio creado con Claude Code para aprender Claude Code. Al cerrar
  una revisión de la web hecha con Claude Code, actualiza `_variables.yml` (`revision.fecha` y
  `revision.claude-code`) en el mismo commit. La versión es la de la sesión (`/status`), que en
  la extensión de VS Code puede no coincidir con `claude --version`. `creacion` no se toca. Lo
  muestran el colofón de la portada, «Acerca de» y el README (este, a mano).

## Comandos útiles
- Vista previa: `quarto preview`
- Compilar una página: `quarto render c4-claude-code/index.qmd`
- Auditoría: `julia --project=. scripts/auditar_claude.jl --comprobar`
- Hoja de consulta: `julia --project=. scripts/generar_hoja.jl [--comprobar]`
