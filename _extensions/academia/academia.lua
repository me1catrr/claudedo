-- Academia · filtro común (prototipo 0.1.0)
--
-- 1. Cajas didácticas: ::: {.concepto}, {.historia}, {.laboratorio},
--    {.consulta}, {.verificacion}, {.precaucion}, {.novedad}, {.autoevaluacion}.
--    Cada una recibe icono, rótulo y role="note"; el color nunca es la única señal.
-- 1 bis. Caja de terminal ::: {.orden} y salida esperada ```{.salida} (véase más abajo).
-- 2. Sesiones: si la cabecera trae `sesion:`, se construye la cabecera de la sesión
--    (ruta, número, duración, competencia) y la barra de etapas a partir de los
--    encabezados ## con clase .etapa y atributo minutos.
-- 3. Consulta externa: los hijos .consulta-texto y .devolver-texto reciben botón Copiar.
--    Solo usa el portapapeles: nada se envía.

local CAJAS = {
  concepto       = { "Concepto",        "bi-lightbulb" },
  historia       = { "Historia",        "bi-hourglass-split" },
  laboratorio    = { "Laboratorio",     "bi-tools" },
  consulta       = { "Consulta externa","bi-chat-left-quote" },
  verificacion   = { "Verificación",    "bi-check2-circle" },
  precaucion     = { "Precaución",      "bi-exclamation-triangle" },
  novedad        = { "Novedad",         "bi-stars" },
  autoevaluacion = { "Autoevaluación",  "bi-ui-checks" },
  claves         = { "Lo que te llevas", "bi-bookmark-star" },
}

local function esc(s)
  return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function tiene_callout(el)
  for _, c in ipairs(el.classes) do
    if c:match("^callout") then return true end
  end
  return false
end

local function boton_copiar(texto)
  return pandoc.RawBlock("html",
    '<button type="button" class="academia-copiar" data-copiar-anterior>'
    .. '<i class="bi bi-clipboard" aria-hidden="true"></i> ' .. esc(texto) .. '</button>')
end

local function caja(el, tipo)
  local rotulo, icono = CAJAS[tipo][1], CAJAS[tipo][2]
  local titulo = el.attributes["titulo"]
  local extra = ""
  if tipo == "consulta" and el.attributes["modalidad"] then
    extra = '<span class="caja-detalle">' .. esc(el.attributes["modalidad"]) .. '</span>'
  elseif el.attributes["provisional"] then
    extra = '<span class="caja-detalle">provisional</span>'
  end
  local cabecera = '<div class="caja-cabecera"><i class="bi ' .. icono .. '" aria-hidden="true"></i>'
    .. '<span class="caja-rotulo">' .. rotulo .. '</span>'
    .. (titulo and ('<span class="caja-titulo">' .. esc(titulo) .. '</span>') or '')
    .. extra .. '</div>'

  -- Consulta externa: botón Copiar tras cada bloque de texto copiable.
  local contenido = pandoc.Blocks({})
  for _, b in ipairs(el.content) do
    contenido:insert(b)
    if b.t == "Div" and b.classes:includes("consulta-texto") then
      contenido:insert(boton_copiar("Copiar consulta"))
    elseif b.t == "Div" and b.classes:includes("devolver-texto") then
      contenido:insert(boton_copiar("Copiar para Claude Code"))
    end
  end

  local etiqueta = rotulo .. (titulo and (": " .. titulo) or "")
  local abre = pandoc.RawBlock("html", '<div class="caja caja-' .. tipo
    .. '" role="note" aria-label="' .. esc(etiqueta) .. '">' .. cabecera .. '<div class="caja-cuerpo">')
  local cierra = pandoc.RawBlock("html", '</div></div>')
  local salida = pandoc.Blocks({ abre })
  salida:extend(contenido)
  salida:insert(cierra)
  return salida
end


-- Caja de terminal común (especificación de ToolsDo, 11/12/2026):
--   ::: {.orden data-titulo="Ejecutar · una sola vez" carpeta="~/Proyectos/ensayo"}
--   ```zsh
--   orden
--   ```
--   **Qué hace.** Explicación breve.
--   :::
-- Modalidad = primera palabra del título (Ejecutar, Revisar, Diagnóstico); tras «·», el
-- subtítulo. Los bloques de código forman el cuerpo y el resto, la nota de debajo.
-- ```{.salida} … ``` es la salida esperada. Copiar solo usa el portapapeles; no hay «Ejecutar».
local MODOS = {
  ejecutar    = { "Ejecutar", "bi-play-fill" },
  revisar     = { "Revisar", "bi-search" },
  diagnostico = { "Diagnóstico", "bi-activity" },
}

local function orden(el)
  local titulo = el.attributes["data-titulo"] or el.attributes["titulo"] or "Ejecutar"
  local primera, resto = titulo:match("^%s*(%S+)%s*(.-)%s*$")
  local clave = (primera or ""):lower():gsub("ó", "o")
  local sub = (resto or ""):gsub("^·%s*", "")
  local modo = MODOS[clave]
  if not modo then clave, modo, sub = "ejecutar", MODOS.ejecutar, titulo end
  local cuerpo, nota = pandoc.Blocks({}), pandoc.Blocks({})
  for _, b in ipairs(el.content) do
    if b.t == "CodeBlock" then cuerpo:insert(b) else nota:insert(b) end
  end
  local carpeta = el.attributes["carpeta"]
  local cab = '<div class="orden-cab"><span class="orden-modo"><i class="bi ' .. modo[2] .. '" aria-hidden="true"></i>'
    .. modo[1] .. '</span>'
    .. (sub ~= "" and ('<span class="orden-sub">' .. esc(sub) .. '</span>') or '')
    .. (carpeta and ('<span class="orden-carpeta"><i class="bi bi-folder2" aria-hidden="true"></i> <code>' .. esc(carpeta) .. '</code></span>') or '')
    .. '<button type="button" class="orden-copiar"><i class="bi bi-clipboard" aria-hidden="true"></i><span>Copiar</span></button></div>'
  local salida = pandoc.Blocks({ pandoc.RawBlock("html", cab) })
  salida:insert(pandoc.Div(cuerpo, pandoc.Attr("", { "orden-cuerpo" })))
  if #nota > 0 then salida:insert(pandoc.Div(nota, pandoc.Attr("", { "orden-nota" }))) end
  return pandoc.Div(salida, pandoc.Attr(el.identifier, { "orden", "orden-" .. clave },
    { role = "group", ["aria-label"] = modo[1] .. (sub ~= "" and (" · " .. sub) or "") }))
end

function CodeBlock(el)
  if not el.classes:includes("salida") then return nil end
  local clases = {}
  for _, c in ipairs(el.classes) do if c ~= "salida" then table.insert(clases, c) end end
  el.classes = clases
  return pandoc.Div({ pandoc.RawBlock("html", '<div class="salida-cab"><i class="bi bi-arrow-return-right" aria-hidden="true"></i> Salida esperada</div>'), el },
    pandoc.Attr("", { "salida" }))
end

-- Petición para Claude: ::: {.prompt destino="Claude Code"} … ::: con botón Copiar.
local function prompt(el)
  local destino = el.attributes["destino"] or "Claude Code"
  local salida = pandoc.Blocks({ pandoc.RawBlock("html",
    '<div class="prompt" role="group" aria-label="Petición para ' .. esc(destino) .. '">'
    .. '<div class="prompt-cab"><i class="bi bi-chat-left-text" aria-hidden="true"></i>'
    .. '<span>Pide a ' .. esc(destino) .. '</span><small>o dilo con tus palabras</small></div>'
    .. '<div class="prompt-texto">') })
  salida:extend(el.content)
  salida:insert(pandoc.RawBlock("html", '</div>'))
  salida:insert(boton_copiar("Copiar"))
  salida:insert(pandoc.RawBlock("html", '</div>'))
  return salida
end

function Div(el)
  if tiene_callout(el) then return nil end
  if el.classes:includes("orden") then return orden(el) end
  if el.classes:includes("prompt") then return prompt(el) end
  for _, c in ipairs(el.classes) do
    if CAJAS[c] then return caja(el, c) end
  end
  return nil
end

-- Cabecera de sesión y barra de etapas -------------------------------------------

local function texto(m)
  if m == nil then return nil end
  return pandoc.utils.stringify(m)
end

function Pandoc(doc)
  local m = doc.meta
  local sesion = texto(m.sesion)
  if not sesion then return doc end

  local ICONOS = { comprender = "bi-book", observar = "bi-eye", practicar = "bi-tools",
    verificar = "bi-check2-circle", consolidar = "bi-journal-check" }
  local total = 0
  for _, b in ipairs(doc.blocks) do
    if b.t == "Header" and b.level == 2 and b.classes:includes("etapa") then total = total + 1 end
  end
  local etapas = {}
  local nuevos = pandoc.Blocks({})
  for _, b in ipairs(doc.blocks) do
    nuevos:insert(b)
    if b.t == "Header" and b.level == 2 and b.classes:includes("etapa") then
      local tipo = pandoc.utils.stringify(b.content):lower()
      b.attributes["etapa-tipo"] = tipo
      -- «Paso n de N» con icono; el CSS lo coloca encima del título (order: -1).
      nuevos:insert(pandoc.RawBlock("html", '<p class="etapa-paso"><span class="etapa-icono" aria-hidden="true"><i class="bi '
        .. (ICONOS[tipo] or "bi-circle") .. '"></i></span>Paso ' .. (#etapas + 1) .. ' de ' .. total .. '</p>'))
      table.insert(etapas, {
        id = b.identifier,
        nombre = pandoc.utils.stringify(b.content),
        min = b.attributes["minutos"] or "",
        tipo = tipo,
      })
      -- Minutos junto al encabezado, para quien lee sin la barra.
      if b.attributes["minutos"] then
        b.content:insert(pandoc.Space())
        b.content:insert(pandoc.Span({ pandoc.RawInline("html", '<i class="bi bi-clock" aria-hidden="true"></i> '),
          pandoc.Str(b.attributes["minutos"] .. " min") }, { class = "etapa-min" }))
      end
    end
  end
  -- Al final de cada paso, un botón para darlo por hecho: recorrer no es completar.
  local con_cierre = pandoc.Blocks({})
  local abierta = nil
  local function cerrar()
    if abierta then
      con_cierre:insert(pandoc.RawBlock("html", '<p class="paso-hecho-fila"><button type="button" class="paso-hecho" data-paso="'
        .. abierta .. '" aria-pressed="false"><i class="bi bi-check2" aria-hidden="true"></i> <span>He terminado este paso</span></button></p>'))
    end
  end
  for _, b in ipairs(nuevos) do
    if b.t == "Header" and b.level <= 2 then
      cerrar(); abierta = (b.level == 2 and b.classes:includes("etapa")) and b.identifier or nil
    end
    con_cierre:insert(b)
  end
  cerrar()
  doc.blocks = con_cierre

  local h = {}
  table.insert(h, '<header class="sesion-cabecera">')
  -- Miga de pan (como ToolsDo): bloque › unidad › título de la sesión.
  local partes = {}
  if m.ruta then for t in texto(m.ruta):gmatch("[^/]+") do table.insert(partes, (t:gsub("^%s+", ""):gsub("%s+$", ""))) end end
  if #partes > 0 then
    local miga = {}
    for k = 1, math.min(2, #partes) do table.insert(miga, '<span>' .. esc(partes[k]) .. '</span>') end
    table.insert(miga, '<span class="actual">' .. esc(texto(m.title)) .. '</span>')
    table.insert(h, '<p class="sesion-ruta">' .. table.concat(miga, '<i class="bi bi-chevron-right" aria-hidden="true"></i>') .. '</p>')
  end
  table.insert(h, '<p class="sesion-id">Sesión ' .. esc(sesion) .. (partes[2] and (' · ' .. esc(partes[2])) or '') .. '</p>')
  table.insert(h, '<p class="sesion-semana" data-semana-pos="' .. esc(sesion) .. '"></p>')
  table.insert(h, '<h1 class="sesion-titulo">' .. esc(texto(m.title)) .. '</h1>')
  if m.subtitle then
    table.insert(h, '<p class="sesion-entradilla">' .. esc(texto(m.subtitle)) .. '</p>')
  end
  local chips = {}
  table.insert(chips, '<li><i class="bi bi-clock" aria-hidden="true"></i> ' .. esc(texto(m.duracion) or "30") .. ' min</li>')
  if m.evidencia then
    table.insert(chips, '<li class="evidencia"><i class="bi bi-check2" aria-hidden="true"></i> ' .. esc(texto(m.evidencia)) .. '</li>')
  end
  if m.requiere then
    table.insert(chips, '<li><i class="bi bi-signpost-split" aria-hidden="true"></i> ' .. esc(texto(m.requiere)) .. '</li>')
  end
  table.insert(h, '<ul class="sesion-chips">' .. table.concat(chips) .. '</ul>')
  if m.competencia then
    table.insert(h, '<p class="sesion-competencia"><i class="bi bi-bullseye" aria-hidden="true"></i><span><strong>Competencia.</strong> '
      .. esc(texto(m.competencia)) .. '</span></p>')
  end
  if m.necesitas then
    local items = {}
    for _, x in ipairs(m.necesitas) do table.insert(items, '<li>' .. esc(texto(x)) .. '</li>') end
    table.insert(h, '<div class="sesion-necesitas"><span><i class="bi bi-box-seam" aria-hidden="true"></i> Ten abierto</span><ul>'
      .. table.concat(items) .. '</ul></div>')
  end
  table.insert(h, '</header>')
  if #etapas > 0 then
    table.insert(h, '<nav class="etapas" aria-label="Etapas de la sesión"><ol>')
    for i, e in ipairs(etapas) do
      table.insert(h, '<li style="--peso:' .. (e.min ~= "" and e.min or "5") .. '"><a href="#' .. e.id .. '" data-etapa="' .. e.id .. '" data-tipo="' .. e.tipo .. '">'
        .. '<i class="bi ' .. (ICONOS[e.tipo] or "bi-circle") .. '" aria-hidden="true"></i>'
        .. '<span class="etapa-nombre">' .. esc(e.nombre) .. '</span>'
        .. (e.min ~= "" and ('<span class="etapa-tiempo" aria-label="' .. esc(e.min) .. ' minutos">' .. esc(e.min) .. '′</span>') or '')
        .. '</a></li>')
    end
    table.insert(h, '</ol></nav>')
  end
  doc.blocks:insert(1, pandoc.RawBlock("html", table.concat(h, "\n")))

  -- Cierre: marcar la competencia y pasar a la siguiente sesión.
  local comp = texto(m["competencia-id"])
  if comp then
    doc.blocks:insert(pandoc.RawBlock("html",
      '<section class="sesion-cierre" data-competencia="' .. esc(comp) .. '" data-sesion="' .. esc(sesion) .. '">'
      .. '<h2 class="anchored">¿Cómo ha ido?</h2>'
      .. '<p>Marca hasta dónde has llegado. Se guarda solo en este navegador.</p>'
      .. '<div class="estado-selector" role="radiogroup" aria-label="Estado de la competencia"></div>'
      .. '<label class="repasar"><input type="checkbox" data-repasar> Pendiente de repasar</label>'
      .. '<label class="notas">Dudas o pendientes<textarea data-notas placeholder="Lo que quieras repasar otro día"></textarea></label>'
      .. '<p class="estado-aviso" aria-live="polite"></p>'
      .. '</section>'))
  end
  return doc
end

return {
  { Div = Div, CodeBlock = CodeBlock },
  { Pandoc = Pandoc },
}
