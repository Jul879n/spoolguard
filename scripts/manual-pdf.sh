#!/usr/bin/env bash
# Genera docs/manual/SpoolGuard-manual.pdf (manual completo) y docs/manual/pdf/NN-tema.pdf (un PDF por capítulo)
# desde los capítulos en Markdown (marked + pagedjs-cli).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
M="$ROOT/docs/manual"
VER="$(sed -n 's/^version = "\(.*\)"/\1/p' "$ROOT/src-tauri/Cargo.toml" | head -1)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# pdf <salida> <capítulo?> <md...>: CH no vacío = PDF de un capítulo (sin portada ni índice).
pdf() {
OUT="$1"; CH="$2"; shift 2
cat "$@" > "$TMP/manual.md"
npx --yes marked@15 --gfm -i "$TMP/manual.md" -o "$TMP/body.html"

M="$M" VER="$VER" TMP="$TMP" CH="$CH" node --input-type=module <<'EOF'
import { readFileSync, writeFileSync } from "node:fs";
const { M, VER, TMP, CH } = process.env;
let body = readFileSync(`${TMP}/body.html`, "utf8");
const toc = [];
let n = 0;
body = body
  // Capítulos: id para el índice y salto de página.
  .replace(/<h1>(.*?)<\/h1>/g, (_, t) => { const id = `c${n++}`; toc.push([id, t]); return `<h1 id="${id}">${t}</h1>`; })
  // Videos: no se reproducen en papel.
  .replace(/<a href="\.\.\/media\/manual\/(\d\d)-[^"]+\.mp4">[^<]*<\/a>/g, "(video $1 en docs/media/manual)")
  .replace(/<a href="\.\.\/media\/manual\/README\.md">[^<]*<\/a>/g, "docs/media/manual/README.md")
  // Enlaces internos entre capítulos: texto plano (el índice da la página).
  .replace(/<a href="(?!https?:)[^"]*\.(md|pdf)(#[^"]*)?">([^<]*)<\/a>/g, "$3")
  .replace(/src="img\//g, `src="file://${M}/img/`);
const css = `
@page { size: A4; margin: 20mm 18mm 22mm; @bottom-center { content: counter(page); font: 9pt Inter, -apple-system, Helvetica, sans-serif; color: #64748b; } }
@page :first { @bottom-center { content: none; } }
body { font: 10.5pt/1.5 Inter, -apple-system, "Helvetica Neue", Helvetica, sans-serif; color: #0f172a; }
h1 { break-before: ${CH ? "auto" : "page"}; font-size: 22pt; margin: 0 0 12pt; color: #0b1220; }
h2 { font-size: 14pt; margin: 18pt 0 6pt; color: #1d4ed8; break-after: avoid; }
h3 { font-size: 11.5pt; margin: 14pt 0 4pt; break-after: avoid; }
img { max-width: 100%; border: 1px solid #cbd5e1; border-radius: 6px; margin: 6pt 0; break-inside: avoid; }
table { border-collapse: collapse; width: 100%; font-size: 9pt; margin: 6pt 0 10pt; break-inside: auto; }
th, td { border: 1px solid #cbd5e1; padding: 4pt 6pt; text-align: left; vertical-align: top; }
th { background: #f1f5f9; }
tr { break-inside: avoid; }
code { font: 8.8pt ui-monospace, Menlo, monospace; background: #f1f5f9; padding: 0 2pt; border-radius: 3px; }
pre { background: #f1f5f9; border: 1px solid #cbd5e1; border-radius: 6px; padding: 8pt; white-space: pre-wrap; break-inside: avoid; }
pre code { background: none; padding: 0; }
blockquote { margin: 6pt 0; padding: 6pt 10pt; background: #eff6ff; border: 1px solid #bfdbfe; border-radius: 6px; }
a { color: #1d4ed8; text-decoration: none; }
.cover { height: 240mm; display: flex; flex-direction: column; justify-content: center; }
.cover .t { font-size: 34pt; font-weight: 800; letter-spacing: -0.02em; }
.cover .s { font-size: 16pt; color: #475569; margin-top: 8pt; }
.toc { break-before: page; }
.toc h2 { color: #0b1220; font-size: 20pt; margin-top: 0; }
.toc ol { list-style: none; padding: 0; }
.toc li { margin: 5pt 0; font-size: 11pt; }
.toc a { color: #0f172a; }
.toc a { display: flex; gap: 6pt; }
.toc a::after { content: target-counter(attr(href url), page); margin-left: auto; color: #64748b; }
`;
const html = `<!doctype html><html lang="es"><head><meta charset="utf-8"><title>SpoolGuard — Manual de uso</title><style>${css}</style></head><body>
<section class="cover"><div class="t">SpoolGuard — Manual de uso</div><div class="s">v${VER}</div><div class="s" style="font-size:11pt">App de escritorio (macOS, Windows y Linux) y panel web del servidor</div></section>
<nav class="toc"><h2>Índice</h2><ol>${toc.map(([id, t]) => `<li><a href="#${id}">${t}</a></li>`).join("")}</ol></nav>
${body}</body></html>`;
const one = `<!doctype html><html lang="es"><head><meta charset="utf-8"><title>${toc[0]?.[1] ?? "SpoolGuard"} — SpoolGuard v${VER}</title><style>${css}</style></head><body>
<div style="color:#64748b;font-size:9pt;margin-bottom:6pt">SpoolGuard v${VER} — Manual de uso</div>
${body}</body></html>`;
writeFileSync(`${TMP}/manual.html`, CH ? one : html);
EOF

npx --yes pagedjs-cli "$TMP/manual.html" --output "$OUT"
echo "PDF: ${OUT#$ROOT/}"
}

pdf "$ROOT/docs/manual/SpoolGuard-manual.pdf" "" "$M/README.md" "$M"/[0-9][0-9]-*.md
mkdir -p "$M/pdf"
for f in "$M"/[0-9][0-9]-*.md; do n="$(basename "$f" .md)"; pdf "$M/pdf/$n.pdf" "$n" "$f"; done
