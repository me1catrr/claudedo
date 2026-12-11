-- Academia · filtro común (prototipo 0.1.0)
--
-- 1. Cajas didácticas: ::: {.concepto}, {.historia}, {.warp}, {.laboratorio},
--    {.consulta}, {.verificacion}, {.precaucion}, {.novedad}, {.autoevaluacion}.
--    Cada una recibe icono, rótulo y role="note"; el color nunca es la única señal.
-- 2. Sesiones: si la cabecera trae `sesion:`, se construye la cabecera de la sesión
--    (ruta, número, duración, competencia) y la barra de etapas a partir de los
--    encabezados ## con clase .etapa y atributo minutos.
-- 3. Consulta externa: los hijos .consulta-texto y .devolver-texto reciben botón Copiar.
--    Solo usa el portapapeles: nada se envía.

local CAJAS = {
  concepto       = { "Concepto",        "bi-lightbulb" },
  historia       = { "Historia",        "bi-hourglass-split" },
  warp           = { "En Warp",         "bi-terminal" },
  laboratorio    = { "Laboratorio",     "bi-tools" },
  consulta       = { "Consulta externa","bi-chat-left-quote" },
  verificacion   = { "Verificación",    "bi-check2-circle" },
  precaucion     = { "Precaución",      "bi-exclamation-triangle" },
  novedad        = { "Novedad",         "bi-stars" },
  autoevaluacion = { "Autoevaluación",  "bi-ui-checks" },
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
  if tipo == "warp" then
    local carpeta = el.attributes["carpeta"] or "~"
    extra = '<span class="caja-detalle">zsh · <code>' .. esc(carpeta) .. '</code></span>'
  elseif tipo == "consulta" and el.attributes["modalidad"] then
    extra = '<span class="caja-detalle">' .. esc(el.attributes["modalidad"]) .. '</span>'
  elseif el.attributes["provisional"] then
    extra = '<span class="caja-detalle">provisional</span>'
  end
  if tipo == "warp" and el.attributes["provisional"] then
    extra = extra .. '<span class="caja-detalle caja-provisional">diseño provisional</span>'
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

function Div(el)
  if tiene_callout(el) then return nil end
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
      })
      -- Minutos junto al encabezado, para quien lee sin la barra.
      if b.attributes["minutos"] then
        b.content:insert(pandoc.Space())
        b.content:insert(pandoc.Span(pandoc.Str(b.attributes["minutos"] .. " min"), { class = "etapa-min" }))
      end
    end
  end
  doc.blocks = nuevos

  local h = {}
  table.insert(h, '<header class="sesion-cabecera">')
  if m.ruta then
    table.insert(h, '<p class="sesion-ruta">' .. esc(texto(m.ruta)) .. '</p>')
  end
  table.insert(h, '<p class="sesion-ficha"><span class="sesion-id">Sesión ' .. esc(sesion) .. '</span>'
    .. '<span class="sesion-duracion"><i class="bi bi-clock" aria-hidden="true"></i> '
    .. esc(texto(m.duracion) or "30") .. ' min</span></p>')
  table.insert(h, '<h1 class="sesion-titulo">' .. esc(texto(m.title)) .. '</h1>')
  if m.subtitle then
    table.insert(h, '<p class="sesion-entradilla">' .. esc(texto(m.subtitle)) .. '</p>')
  end
  local chips = {}
  if m.requiere then table.insert(chips, '<li>Requiere: ' .. esc(texto(m.requiere)) .. '</li>') end
  if m.evidencia then table.insert(chips, '<li class="evidencia">' .. esc(texto(m.evidencia)) .. '</li>') end
  if #chips > 0 then table.insert(h, '<ul class="sesion-chips">' .. table.concat(chips) .. '</ul>') end
  if m.competencia then
    table.insert(h, '<div class="sesion-competencia"><p class="eyebrow">Competencia que vas a adquirir</p><p>'
      .. esc(texto(m.competencia)) .. '</p></div>')
  end
  table.insert(h, '</header>')
  if #etapas > 0 then
    table.insert(h, '<nav class="etapas" aria-label="Etapas de la sesión"><ol>')
    for i, e in ipairs(etapas) do
      table.insert(h, '<li><a href="#' .. e.id .. '" data-etapa="' .. e.id .. '">'
        .. '<span class="etapa-num" aria-hidden="true">' .. i .. '</span>'
        .. '<span class="etapa-nombre">' .. esc(e.nombre) .. '</span>'
        .. (e.min ~= "" and ('<span class="etapa-tiempo">' .. esc(e.min) .. ' min</span>') or '')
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
  { Div = Div },
  { Pandoc = Pandoc },
}
