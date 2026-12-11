"""Genera _extensions/academia/academia-rejilla.css a partir del CSS compilado por Quarto.

Quarto fija en píxeles las columnas de la página (barra lateral, cuerpo y margen). Para que
las páginas crezcan con la ventana, se copian sus reglas de escritorio (min-width: 992px) y
cada medida en px se multiplica por --ac-k, un factor que academia.css sube por escalones en
pantallas anchas junto con el tamaño de letra. Así la longitud de línea se mantiene.

Uso (tras un quarto render): uv run python scripts/generar_rejilla.py _site
"""
import glob, os, re, sys

sitio = sys.argv[1] if len(sys.argv) > 1 else "_site"
css_file = max(
    (f for f in glob.glob(os.path.join(sitio, "site_libs/bootstrap/bootstrap-*.min.css")) if "-dark-" not in f),
    key=os.path.getmtime,
)
css = open(css_file, encoding="utf-8").read()
reglas = []

def recorrer(s, ctx):
    i = 0
    while True:
        j = s.find("{", i)
        if j < 0:
            return
        sel = s[i:j].strip()
        d, k = 1, j + 1
        while d:
            d += {"{": 1, "}": -1}.get(s[k], 0)
            k += 1
        cuerpo = s[j + 1 : k - 1]
        if sel.startswith("@media"):
            recorrer(cuerpo, sel)
        elif ctx == "@media(min-width: 992px)" and "page-columns" in sel and "grid-template-columns" in cuerpo:
            m = re.search(r"grid-template-columns:([^;}]*)", cuerpo)
            cols = re.sub(r"(\d+(?:\.\d+)?)px", r"calc(\1px * var(--ac-k))", m.group(1))
            reglas.append(f"  {sel} {{ grid-template-columns:{cols}; }}")
        i = k

recorrer(css, "")
salida = os.path.join(os.path.dirname(__file__), "..", "_extensions", "academia", "academia-rejilla.css")
with open(salida, "w", encoding="utf-8") as f:
    f.write("/* Generado por prototipo/scripts/generar_rejilla.py: no editar a mano.\n"
            "   Columnas de Quarto escaladas por --ac-k en pantallas anchas (véase academia.css). */\n"
            "@media (min-width: 1400px) {\n" + "\n".join(reglas) + "\n}\n")
print(f"{len(reglas)} reglas -> {os.path.normpath(salida)}")
