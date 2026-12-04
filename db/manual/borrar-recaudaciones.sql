-- Wiki MERNR · Borra la sección "Recaudaciones" (Sistemas, en Ordenamiento Territorial) con todas sus subsecciones y páginas.
-- La documentación de los sistemas ahora vive en Gabinete y Áreas Centrales > Proc. I.S. y Cómputos > Desarrollo y Sistemas (seed 010).
-- Una sola transacción; si algo falla no queda nada a medias. Muestra al final qué se borró.
--
-- Ejecutar en el server (desde la carpeta del compose):
--   docker compose exec -T db sh -c 'psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < db/manual/borrar-recaudaciones.sql
BEGIN;

CREATE TEMP TABLE sobran ON COMMIT DROP AS
WITH RECURSIVE arbol AS (
  SELECT sec.id, 0 AS nivel
  FROM sections sec JOIN spaces s ON s.id = sec.space_id
  WHERE s.slug = 'ordenamiento-territorial' AND sec.slug = 'recaudaciones'
  UNION ALL
  SELECT h.id, a.nivel + 1 FROM sections h JOIN arbol a ON h.padre_id = a.id
)
SELECT id, nivel FROM arbol;

SELECT count(*) AS secciones, (SELECT count(*) FROM pages WHERE section_id IN (SELECT id FROM sobran)) AS paginas FROM sobran;

-- Las páginas (y sus versiones) caen en cascada; las secciones se borran de las más profundas a las más altas (padre_id es RESTRICT).
DELETE FROM sections WHERE id IN (SELECT id FROM sobran WHERE nivel = 3);
DELETE FROM sections WHERE id IN (SELECT id FROM sobran WHERE nivel = 2);
DELETE FROM sections WHERE id IN (SELECT id FROM sobran WHERE nivel = 1);
DELETE FROM sections WHERE id IN (SELECT id FROM sobran WHERE nivel = 0);

DO $$ BEGIN
  IF EXISTS (SELECT 1 FROM sections sec JOIN spaces s ON s.id = sec.space_id
             WHERE s.slug = 'ordenamiento-territorial' AND sec.slug = 'recaudaciones') THEN
    RAISE EXCEPTION 'No se pudo borrar la sección recaudaciones';
  END IF;
END $$;

COMMIT;
