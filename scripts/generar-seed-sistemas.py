#!/usr/bin/env python3
"""Genera db/seed/010_documentacion_sistemas.sql a partir de docs-sistemas/<sistema>/NN-slug.md.
Estructura: Desarrollo y Sistemas > Sistemas > <un sistema por carpeta>. Cada carpeta es una sección dentro de "Sistemas" (espacio gabinete-ministerial); cada archivo, una página.
El slug de la página es el nombre sin el número; el título, la primera línea "# ...". La página "indice" es la portada de la sección.
Uso: python3 scripts/generar-seed-sistemas.py"""
import pathlib, re

RAIZ = pathlib.Path(__file__).resolve().parent.parent
DOCS = RAIZ / "docs-sistemas"
SALIDA = RAIZ / "db" / "seed" / "010_documentacion_sistemas.sql"
ESPACIO, RAIZ_SEC, PADRE = "gabinete-ministerial", "desarrollo-y-sistemas", "sistemas"

SISTEMAS = [  # (carpeta, título, ícono, descripción)
    ("ecodatos", "ECOdatos", "📊", "Formularios y datos ambientales: web, aplicación móvil y backend Supabase."),
    ("ecoportal", "ECOportal", "🚪", "Ingreso único y botonera de sistemas; panel de administración de tarjetas."),
    ("ecoclaves", "ECOclaves", "🔑", "Gestor de contraseñas del Ministerio (Vaultwarden con el tema ECO)."),
    ("ecowiki", "ECOwiki", "📚", "Base de conocimiento del Ministerio."),
    ("ecosoporte", "ECOsoporte", "🛟", "Pedidos de soporte informático con tablero, chat y plazos."),
]

q = lambda s: "'" + s.replace("'", "''") + "'"
def lit(m):
    assert "$md$" not in m
    return "$md$" + m.strip() + "$md$"

sql = ["""-- Documentación de los sistemas desplegados dentro de "Desarrollo y Sistemas" (restringida).
-- GENERADO por scripts/generar-seed-sistemas.py a partir de docs-sistemas/: no editar a mano (se edita desde la wiki o se regenera).
-- Reemplaza a la antigua sección "Recaudaciones" (ver db/manual/borrar-recaudaciones.sql para quitarla de una wiki ya cargada)."""]
sql.append("INSERT INTO sections (space_id, slug, titulo, descripcion, padre_id, orden, icono, acceso)\nSELECT p.space_id, 'sistemas', 'Sistemas', 'Documentación de los sistemas del Ministerio que están desplegados.', p.id, 20, '🧩', 'general'\nFROM sections p JOIN spaces s ON s.id = p.space_id AND s.slug = %s AND p.slug = %s\nON CONFLICT (space_id, slug) DO NOTHING;\n" % (q(ESPACIO), q(RAIZ_SEC)))
sql.append("INSERT INTO sections (space_id, slug, titulo, descripcion, padre_id, orden, icono, acceso)\nSELECT p.space_id, v.slug, v.titulo, v.descripcion, p.id, v.orden, v.icono, 'general'\nFROM sections p\nJOIN spaces s ON s.id = p.space_id AND s.slug = %s AND p.slug = %s\nJOIN (VALUES" % (q(ESPACIO), q(PADRE)))
sql.append(",\n".join(f"  ({q(c)}, {q(t)}, {q(d)}, {(n + 1) * 10}, {q(i)})" for n, (c, t, i, d) in enumerate(SISTEMAS)))
sql.append(") AS v(slug, titulo, descripcion, orden, icono) ON true\nON CONFLICT (space_id, slug) DO NOTHING;\n")

filas = []
for carpeta, destino in [("_sistemas", "sistemas")] + [(c, c) for c, *_ in SISTEMAS]:
    for f in sorted((DOCS / carpeta).glob("*.md")):
        texto = f.read_text(encoding="utf-8").strip()
        m = re.match(r"#\s+(.+)\n", texto)
        titulo = m.group(1).strip() if m else f.stem
        cuerpo = texto[m.end():].strip() if m else texto
        slug = re.sub(r"^\d+-", "", f.stem)
        filas.append((destino, slug, titulo, cuerpo))

sql.append(f"""WITH nuevas AS (
  INSERT INTO pages (section_id, slug, titulo, contenido_md, acceso, version)
  SELECT sec.id, v.slug, v.titulo, v.md, 'general', 1
  FROM sections sec
  JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = {q(ESPACIO)}
  JOIN (VALUES""")
sql.append(",\n".join(f"    ({q(c)}, {q(s)}, {q(t)}, {lit(m)})" for c, s, t, m in filas))
sql.append(""") AS v(seccion, slug, titulo, md) ON v.seccion = sec.slug
  ON CONFLICT (section_id, slug) DO NOTHING
  RETURNING id, titulo, contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md)
SELECT id, 1, titulo, contenido_md FROM nuevas;
""")
SALIDA.write_text("\n".join(sql), encoding="utf-8")
print(f"{SALIDA}: {len(SISTEMAS)} secciones, {len(filas)} páginas")
