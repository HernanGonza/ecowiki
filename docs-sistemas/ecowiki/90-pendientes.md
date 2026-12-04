# Estado y pendientes

## Estado

- En producción, con ingreso único desde el ECOportal y el login con contraseña como respaldo.
- Documentación de los sistemas cargada en *Desarrollo y Sistemas → Sistemas*.

## Pendientes

- **Anuncios:** siguen guardándose en Markdown. La columna `announcements.cuerpo_json` ya existe, pero faltan la API y la pantalla para el editor de bloques.
- **Monitor de sistemas:** anotar los hosts que no resultan alcanzables desde el contenedor `api` (aparecen como caídos aunque funcionen).
- **Archivos huérfanos:** los archivos subidos y luego no usados no se limpian solos.
- Definir las copias de seguridad de `wiki_db` y `wiki_files` en la infraestructura nueva.
