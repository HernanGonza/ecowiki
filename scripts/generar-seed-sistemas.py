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

ICONO = {"arquitectura": "🧱", "accesos-y-roles": "🔑", "despliegue": "🚀", "ingreso-unico": "🔐", "tarjetas-y-administracion": "🗂️", "pendientes": "✅"}
DESC = {"arquitectura": "Tecnología, estructura y decisiones de diseño", "accesos-y-roles": "Ingreso, permisos y roles",
        "despliegue": "Instalación, variables, actualización y copias", "ingreso-unico": "Contrato para conectar un sistema con el portal",
        "tarjetas-y-administracion": "Alta, edición y baja de tarjetas desde el portal", "pendientes": "Qué está hecho y qué falta"}

def leer(f):
    texto = f.read_text(encoding="utf-8").strip()
    m = re.match(r"#\s+(.+)\n", texto)
    return (m.group(1).strip() if m else f.stem), (texto[m.end():].strip() if m else texto)

# Cada sistema: una portada ("indice") en su sección y una subsección por tema, cada una con su página "indice" (como ECOtrámites).
filas, subsecciones = [("sistemas", "indice") + leer(DOCS / "_sistemas" / "10-indice.md")], []
for carpeta, *_ in SISTEMAS:
    for n, f in enumerate(sorted((DOCS / carpeta).glob("*.md"))):
        base = re.sub(r"^\d+-", "", f.stem)
        titulo, cuerpo = leer(f)
        if base == "indice":
            filas.append((carpeta, "indice", titulo, cuerpo))
        else:
            sec = f"{carpeta}-{base}"
            subsecciones.append((carpeta, sec, titulo, DESC.get(base, ""), (n + 1) * 10, ICONO.get(base, "📄")))
            filas.append((sec, "indice", titulo, cuerpo))

sql.append("INSERT INTO sections (space_id, slug, titulo, descripcion, padre_id, orden, icono, acceso)\nSELECT p.space_id, v.slug, v.titulo, v.descripcion, p.id, v.orden, v.icono, 'general'\nFROM sections p\nJOIN spaces s ON s.id = p.space_id AND s.slug = %s\nJOIN (VALUES" % q(ESPACIO))
sql.append(",\n".join(f"  ({q(pa)}, {q(sl)}, {q(t)}, {q(d)}, {o}, {q(i)})" for pa, sl, t, d, o, i in subsecciones))
sql.append(") AS v(padre, slug, titulo, descripcion, orden, icono) ON p.slug = v.padre\nON CONFLICT (space_id, slug) DO NOTHING;\n")

sql.append(f"""WITH nuevas AS (
  INSERT INTO pages (section_id, slug, titulo, contenido_md, acceso, version)
  SELECT sec.id, v.slug, v.titulo, v.md, 'general', 1
  FROM sections sec
  JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = {q(ESPACIO)}
  JOIN (VALUES""")
sql.append(",\n".join(f"    ({q(c)}, {q(s_)}, {q(t)}, {lit(m)})" for c, s_, t, m in filas))
sql.append(""") AS v(seccion, slug, titulo, md) ON v.seccion = sec.slug
  ON CONFLICT (section_id, slug) DO NOTHING
  RETURNING id, titulo, contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md)
SELECT id, 1, titulo, contenido_md FROM nuevas;
""")
SALIDA.write_text("\n".join(sql), encoding="utf-8")

# Versión para correr a mano en una wiki que ya tiene cargado el seed anterior: primero borra las secciones de estos sistemas
# (las páginas caen en cascada; padre_id es RESTRICT, de ahí el orden) y después inserta todo de nuevo.
MANUAL = RAIZ / "db" / "manual" / "recrear-documentacion-sistemas.sql"
slugs = [c for c, *_ in SISTEMAS]
lista = ", ".join(q(x) for x in slugs)
cabecera = f"""-- Recrea la documentación de los sistemas (ECOdatos, ECOportal, ECOclaves, ECOwiki, ECOsoporte) con una subsección por tema.
-- GENERADO por scripts/generar-seed-sistemas.py. BORRA y vuelve a crear esas secciones (y lo que se haya editado en ellas); no toca ECOtrámites.
-- Ejecutar en el server (desde la carpeta del compose):
--   docker compose exec -T db sh -c 'psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < db/manual/recrear-documentacion-sistemas.sql
BEGIN;
DELETE FROM sections WHERE space_id = (SELECT id FROM spaces WHERE slug = {q(ESPACIO)})
  AND padre_id IN (SELECT id FROM sections WHERE slug IN ({lista}) AND space_id = (SELECT id FROM spaces WHERE slug = {q(ESPACIO)}));
DELETE FROM pages WHERE section_id IN (SELECT id FROM sections WHERE slug IN ({lista}, 'sistemas') AND space_id = (SELECT id FROM spaces WHERE slug = {q(ESPACIO)}));
DELETE FROM sections WHERE slug IN ({lista}) AND space_id = (SELECT id FROM spaces WHERE slug = {q(ESPACIO)});
"""
MANUAL.parent.mkdir(exist_ok=True)
MANUAL.write_text(cabecera + "\n".join(sql[1:]) + "\nCOMMIT;\n", encoding="utf-8")
print(f"{SALIDA}: {len(SISTEMAS)} sistemas, {len(subsecciones)} subsecciones, {len(filas)} páginas")
