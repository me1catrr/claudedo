// Prueba de la combinación del progreso al importar (node --test prototipo/pruebas/).
import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import vm from "node:vm";

const html = readFileSync(new URL("../../_extensions/academia/academia-js.html", import.meta.url), "utf8");
const codigo = html.replace(/^<script>/, "").replace(/<\/script>\s*$/, "");
const ventana = { ACADEMIA: { sitio: "prueba", catalogo: { bloques: [] } }, addEventListener() {} };
vm.runInNewContext(codigo, { window: ventana, document: { addEventListener() {} }, localStorage: { getItem: () => null, setItem() {} } });
const combinar = ventana.academiaCombinar;

test("gana el estado más avanzado aunque sea más antiguo", () => {
  const a = { version: 1, competencias: { x: { estado: "dominada", fecha: "2026-12-01" } }, dias: {} };
  const b = { version: 1, competencias: { x: { estado: "estudiada", fecha: "2026-12-10" } }, dias: {} };
  const r = combinar(a, b);
  assert.equal(r.competencias.x.estado, "dominada");
  assert.equal(r.competencias.x.fecha, "2026-12-10");
});

test("no se pierde nada de ninguno de los dos lados", () => {
  const a = { version: 1, competencias: { x: { estado: "practica", fecha: "2026-12-01" } }, dias: { "2026-12-01": 30 } };
  const b = { version: 1, competencias: { y: { estado: "estudiada", fecha: "2026-12-02" } }, dias: { "2026-12-02": 30 } };
  const r = combinar(a, b);
  assert.deepEqual(Object.keys(r.competencias).sort(), ["x", "y"]);
  assert.deepEqual(Object.keys(r.dias).sort(), ["2026-12-01", "2026-12-02"]);
});

test("es simétrica en el estado", () => {
  const a = { version: 1, competencias: { x: { estado: "verificada", fecha: "2026-12-05" } }, dias: {} };
  const b = { version: 1, competencias: { x: { estado: "practica", fecha: "2026-12-06" } }, dias: {} };
  assert.equal(combinar(a, b).competencias.x.estado, combinar(b, a).competencias.x.estado);
});
