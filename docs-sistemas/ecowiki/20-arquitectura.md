# Arquitectura

## Tecnología

| Parte | Tecnología |
| --- | --- |
| Base de datos | PostgreSQL 16, contenedor propio (red `wiki_net`, volumen `wiki_db`) |
| API | Node.js 20, Express, `pg` con SQL explícito, migraciones numeradas |
| Interfaz | React 18, Vite, TypeScript, Tailwind v4, Motion, cmdk y SweetAlert2 |
| Servidor web | nginx, que además hace proxy de `/api` |
| Tipografía | Oak Sans (licencia OFL) |

## Contenedores

`db`, `api` y `web`. `db` y `api` no publican puertos al host; `web` publica el 8090.

## Arranque de la API

`migrate.js`, luego `seed.js`, luego `server.js`. Las migraciones y los seeds se registran (`schema_migrations`, `seed_applied`) y se aplican **una sola vez**: reiniciar no duplica ni «resucita» contenido borrado. Para cambiar contenido ya cargado hay que usar un seed nuevo o la propia wiki.

## Modelo de contenido

- El contenido canónico de cada página es `contenido_json` (lista de bloques); el servidor lo valida con un esquema estricto y deriva `contenido_md` para la búsqueda.
- No hay HTML crudo: la interfaz dibuja cada bloque con componentes React. Los enlaces solo pueden ser `http(s)`, `mailto:`, rutas internas o anclas.
- Una página dentro de una sección restringida es restringida aunque figure como general.

## Archivos

Se suben arrastrando o pegando. Permitidos: png, jpg, gif, webp, pdf, docx, xlsx, pptx, odt, ods, odp, txt y csv (sin SVG), validados por firma. Máximo 10 MB para imágenes y 25 MB para el resto. Se sirven solo con sesión y permiso del espacio, siempre con `nosniff`.

## Plantilla visual (`/eco/`)

La guía interactiva, las capturas y el zip de la plantilla visual se sirven dentro de la wiki en `/eco/`, con la misma restricción que la subárea *Desarrollo y Sistemas*. Los archivos vienen del volumen `./eco`.
