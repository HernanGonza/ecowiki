-- Recrea la documentación de los sistemas (ECOdatos, ECOportal, ECOclaves, ECOwiki, ECOsoporte) con una subsección por tema.
-- GENERADO por scripts/generar-seed-sistemas.py. BORRA y vuelve a crear esas secciones (y lo que se haya editado en ellas); no toca ECOtrámites.
-- Ejecutar en el server (desde la carpeta del compose):
--   docker compose exec -T db sh -c 'psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < db/manual/recrear-documentacion-sistemas.sql
BEGIN;
DELETE FROM sections WHERE space_id = (SELECT id FROM spaces WHERE slug = 'gabinete-ministerial')
  AND padre_id IN (SELECT id FROM sections WHERE slug IN ('ecodatos', 'ecoportal', 'ecoclaves', 'ecowiki', 'ecosoporte') AND space_id = (SELECT id FROM spaces WHERE slug = 'gabinete-ministerial'));
DELETE FROM pages WHERE section_id IN (SELECT id FROM sections WHERE slug IN ('ecodatos', 'ecoportal', 'ecoclaves', 'ecowiki', 'ecosoporte', 'sistemas') AND space_id = (SELECT id FROM spaces WHERE slug = 'gabinete-ministerial'));
DELETE FROM sections WHERE slug IN ('ecodatos', 'ecoportal', 'ecoclaves', 'ecowiki', 'ecosoporte') AND space_id = (SELECT id FROM spaces WHERE slug = 'gabinete-ministerial');
INSERT INTO sections (space_id, slug, titulo, descripcion, padre_id, orden, icono, acceso)
SELECT p.space_id, 'sistemas', 'Sistemas', 'Documentación de los sistemas del Ministerio que están desplegados.', p.id, 20, '🧩', 'general'
FROM sections p JOIN spaces s ON s.id = p.space_id AND s.slug = 'gabinete-ministerial' AND p.slug = 'desarrollo-y-sistemas'
ON CONFLICT (space_id, slug) DO NOTHING;

INSERT INTO sections (space_id, slug, titulo, descripcion, padre_id, orden, icono, acceso)
SELECT p.space_id, v.slug, v.titulo, v.descripcion, p.id, v.orden, v.icono, 'general'
FROM sections p
JOIN spaces s ON s.id = p.space_id AND s.slug = 'gabinete-ministerial' AND p.slug = 'sistemas'
JOIN (VALUES
  ('ecodatos', 'ECOdatos', 'Formularios y datos ambientales: web, aplicación móvil y backend Supabase.', 10, '📊'),
  ('ecoportal', 'ECOportal', 'Ingreso único y botonera de sistemas; panel de administración de tarjetas.', 20, '🚪'),
  ('ecoclaves', 'ECOclaves', 'Gestor de contraseñas del Ministerio (Vaultwarden con el tema ECO).', 30, '🔑'),
  ('ecowiki', 'ECOwiki', 'Base de conocimiento del Ministerio.', 40, '📚'),
  ('ecosoporte', 'ECOsoporte', 'Pedidos de soporte informático con tablero, chat y plazos.', 50, '🛟')
) AS v(slug, titulo, descripcion, orden, icono) ON true
ON CONFLICT (space_id, slug) DO NOTHING;

INSERT INTO sections (space_id, slug, titulo, descripcion, padre_id, orden, icono, acceso)
SELECT p.space_id, v.slug, v.titulo, v.descripcion, p.id, v.orden, v.icono, 'general'
FROM sections p
JOIN spaces s ON s.id = p.space_id AND s.slug = 'gabinete-ministerial'
JOIN (VALUES
  ('ecodatos', 'ecodatos-arquitectura', 'Arquitectura', 'Tecnología, estructura y decisiones de diseño', 20, '🧱'),
  ('ecodatos', 'ecodatos-accesos-y-roles', 'Accesos y roles', 'Ingreso, permisos y roles', 30, '🔑'),
  ('ecodatos', 'ecodatos-despliegue', 'Despliegue y operación', 'Instalación, variables, actualización y copias', 40, '🚀'),
  ('ecoportal', 'ecoportal-arquitectura', 'Arquitectura', 'Tecnología, estructura y decisiones de diseño', 20, '🧱'),
  ('ecoportal', 'ecoportal-ingreso-unico', 'Ingreso único', 'Contrato para conectar un sistema con el portal', 30, '🔐'),
  ('ecoportal', 'ecoportal-tarjetas-y-administracion', 'Tarjetas y administración', 'Alta, edición y baja de tarjetas desde el portal', 40, '🗂️'),
  ('ecoportal', 'ecoportal-despliegue', 'Despliegue y operación', 'Instalación, variables, actualización y copias', 50, '🚀'),
  ('ecoportal', 'ecoportal-pendientes', 'Estado y pendientes', 'Qué está hecho y qué falta', 60, '✅'),
  ('ecoclaves', 'ecoclaves-arquitectura', 'Arquitectura', 'Tecnología, estructura y decisiones de diseño', 20, '🧱'),
  ('ecoclaves', 'ecoclaves-despliegue', 'Despliegue y operación', 'Instalación, variables, actualización y copias', 30, '🚀'),
  ('ecoclaves', 'ecoclaves-pendientes', 'Estado y pendientes', 'Qué está hecho y qué falta', 40, '✅'),
  ('ecowiki', 'ecowiki-arquitectura', 'Arquitectura', 'Tecnología, estructura y decisiones de diseño', 20, '🧱'),
  ('ecowiki', 'ecowiki-accesos-y-roles', 'Accesos y roles', 'Ingreso, permisos y roles', 30, '🔑'),
  ('ecowiki', 'ecowiki-despliegue', 'Despliegue y operación', 'Instalación, variables, actualización y copias', 40, '🚀'),
  ('ecowiki', 'ecowiki-pendientes', 'Estado y pendientes', 'Qué está hecho y qué falta', 50, '✅'),
  ('ecosoporte', 'ecosoporte-arquitectura', 'Arquitectura', 'Tecnología, estructura y decisiones de diseño', 20, '🧱'),
  ('ecosoporte', 'ecosoporte-accesos-y-roles', 'Accesos y roles', 'Ingreso, permisos y roles', 30, '🔑'),
  ('ecosoporte', 'ecosoporte-despliegue', 'Despliegue y operación', 'Instalación, variables, actualización y copias', 40, '🚀'),
  ('ecosoporte', 'ecosoporte-pendientes', 'Estado y pendientes', 'Qué está hecho y qué falta', 50, '✅')
) AS v(padre, slug, titulo, descripcion, orden, icono) ON p.slug = v.padre
ON CONFLICT (space_id, slug) DO NOTHING;

WITH nuevas AS (
  INSERT INTO pages (section_id, slug, titulo, contenido_md, acceso, version)
  SELECT sec.id, v.slug, v.titulo, v.md, 'general', 1
  FROM sections sec
  JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  JOIN (VALUES
    ('sistemas', 'indice', 'Sistemas', $md$Documentación de los sistemas del Ministerio que están desplegados. Cada uno tiene su propia sección, con subsecciones para arquitectura, accesos y roles, despliegue y operación, y estado y pendientes.

| Sistema | Para qué sirve |
| --- | --- |
| [ECOportal](/gabinete-ministerial/s/ecoportal) | Ingreso único y botonera de sistemas; panel para agregar tarjetas |
| [ECOwiki](/gabinete-ministerial/s/ecowiki) | Base de conocimiento del Ministerio |
| [ECOsoporte](/gabinete-ministerial/s/ecosoporte) | Pedidos de soporte informático |
| [ECOclaves](/gabinete-ministerial/s/ecoclaves) | Gestor de contraseñas |
| [ECOdatos](/gabinete-ministerial/s/ecodatos) | Formularios y datos ambientales, con aplicación móvil |
| [ECOtrámites](/gabinete-ministerial/s/ecotramites) | Trámites, pagos y recaudación |$md$),
    ('ecodatos', 'indice', 'ECOdatos', $md$Plataforma de formularios y datos ambientales del Ministerio: relevamientos de campo, solicitudes, actas y perforaciones, con una web para el escritorio y una aplicación móvil. Dirección: `https://ecodatos.ecologia.misiones.gob.ar`.

## Partes

| Parte | Qué es |
| --- | --- |
| Web (`ecodatos/frontend`) | Formularios, solicitudes, mapa (Geolytic) y administración |
| Backend (`ecodatos/infra/supabase`) | Supabase auto-alojado: base PostgreSQL, autenticación, API REST, almacenamiento y funciones de borde |
| Aplicación móvil (`ecodatos-app`) | App de Expo (React Native) para completar formularios en campo |
| Servicio de correo (`infra/mailer`) | Envío de informes y avisos por SMTP |
| Tiempo real | NATS (con puente a las funciones) |

## Qué se puede hacer

- Crear y completar **formularios dinámicos**; hay formularios específicos como el Plan Provincial de Manejo del Fuego.
- Gestionar **solicitudes**: crear, listar, aprobar, rechazar y reiterar.
- Administrar **áreas, módulos, usuarios y formularios**.
- Consultar el **mapa** (Geolytic) desde la misma web.
- Subir la **APK** de la aplicación móvil desde la propia web.
- Recibir actualizaciones en vivo por NATS.

## Sistemas relacionados

La función `sso` de este backend también admite el modo de Alerta Temprana (variable `SSO_SISTEMA`). Ver [Accesos y roles](/gabinete-ministerial/s/ecodatos-accesos-y-roles).$md$),
    ('ecodatos-arquitectura', 'indice', 'Arquitectura', $md$## Servidor web (nginx)

El nginx de la VM (`ecodatos/infra/nginx/nginx.conf`) recibe el tráfico y reparte:

| Ruta | Destino |
| --- | --- |
| `/auth/v1/`, `/rest/v1/`, `/storage/v1/`, `/functions/v1/` | Kong (la puerta de entrada de Supabase) |
| `/studio/` | Supabase Studio |
| `/nats/` | NATS (monitor y WebSocket) |
| `/mapas/`, `/geolytic-api/` y archivos estáticos del mapa | Servidor de mapas Geolytic |
| `/` | Front compilado (`frontend/dist`) |

## Supabase auto-alojado

Se levanta con `docker-compose.yml` (que incluye el compose de `infra/supabase/docker`) en la red `supabase`. Otros sistemas se conectan a esa red para llegar a sus servicios por nombre.

## Funciones de borde (`volumes/functions`)

| Grupo | Funciones |
| --- | --- |
| Formularios | `formularios-create`, `formularios-update`, `formulario-metadata`, `universal-create`, `universal-list`, `universal-update`, `universal-delete` |
| Solicitudes | `solicitudes-create`, `solicitudes-list`, `solicitudes-update`, `solicitudes-approve`, `solicitudes-reject`, `solicitudes-reiterar` |
| Administración | `areas-create`, `areas-update`, `modulo-create`, `users-create`, `users-update`, `users-delete`, `users-list`, `users-me` |
| Mensajería y tiempo real | `broadcast-nats`, `nats-bridge`, `queue`, `queue-publish`, `send-report` |
| Ingreso único | `sso` |

## Base de datos

Las migraciones propias están en `ecodatos/db/migraciones/` con fecha en el nombre (por ejemplo vinculaciones, importación de perforaciones, subida de APK desde el front, tipos de acta). Se aplican a mano sobre la base de Supabase, y cada archivo explica qué hace.

## Aplicación móvil

`ecodatos-app` usa Expo con rutas por archivos (`app/login`, `app/inicio`, `app/formulario`). Los formularios se dibujan con un registro (`formularios/registry.tsx`) que resuelve formularios dinámicos y específicos.

## Servicio de correo

`infra/mailer` (Node.js) envía por SMTP los informes y avisos; usa `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` y `SMTP_SENDER_NAME`.$md$),
    ('ecodatos-accesos-y-roles', 'indice', 'Accesos y roles', $md$## Ingreso por el ECOportal

La función de borde `sso` (`/functions/v1/sso/...`) implementa el contrato del portal (ver [ECOportal · Ingreso único](/gabinete-ministerial/s/ecoportal-ingreso-unico)):

| Ruta | Función |
| --- | --- |
| `GET /functions/v1/sso/acceso` | El portal pregunta, con un pase, si la persona tiene acceso |
| `POST /functions/v1/sso/login` | El navegador envía el pase y la función abre la sesión de ECOdatos |

Variables de la función: `SSO_JWKS_URL` (https), `SSO_ISSUER`, `SSO_AUD`, `SSO_SISTEMA` (`ecodatos` o `alerta`), `SSO_INICIO_URL` y `SSO_PORTAL_URL`, además de las claves de Supabase. La persona se busca **por correo** con una función de base (`buscar_usuario_ecodatos`); si el correo no existe o está duplicado, no hay acceso. El esquema `sso` debe estar expuesto en PostgREST.

## Ingreso con contraseña

La pantalla de ingreso de la web (`/login`) sigue disponible, con recuperación de clave por correo.

## Roles y áreas

Los usuarios, las áreas y los módulos se administran desde la web, a través de las funciones `users-*`, `areas-*` y `modulo-create`. Para conocer los permisos exactos de cada rol, ver el código de esas funciones y `ecodatos/db/`.$md$),
    ('ecodatos-despliegue', 'indice', 'Despliegue y operación', $md$## Puesta en marcha

```bash
# en la carpeta del compose de ecodatos
docker compose up -d
docker compose ps
```

El compose incluye el de Supabase (`infra/supabase/docker`), `nginx` y `mailer`. El front se compila con `npm run build` dentro de `frontend/`; nginx sirve la carpeta `dist`.

## Variables del servicio de correo

`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, `SMTP_SENDER_NAME` y `SERVICE_ROLE_KEY` (en el `.env` de la VM; nunca en el repositorio).

## Actualizar el front

```bash
cd frontend && npm install && npm run build
docker compose restart nginx
```

## Actualizar una función de borde

Editar el archivo en `infra/supabase/docker/volumes/functions/<nombre>/` y reiniciar el contenedor de funciones:

```bash
docker compose restart functions
```

## Migraciones de base

Aplicar con `psql` los archivos de `db/migraciones/` en orden de fecha. Hacer antes una copia de la base.

## Copias de seguridad

La base PostgreSQL y el almacenamiento de archivos de Supabase están en volúmenes de Docker de la VM. Deben entrar en la copia de seguridad antes de cualquier migración o actualización de Supabase.

## Comprobaciones

```bash
curl -s https://ecodatos.ecologia.misiones.gob.ar/rest/v1/ -o /dev/null -w '%{http_code}\n'   # responde (401 sin clave)
curl -si https://ecodatos.ecologia.misiones.gob.ar/functions/v1/sso/acceso | head -3          # 401 sin pase
```

## Nota

El nginx de esta VM también reenvía `/mapas/` y `/geolytic-api/` al servidor de mapas. La wiki, ECOclaves y el portal ya no cuelgan de este dominio: cada uno tiene su dirección propia.$md$),
    ('ecoportal', 'indice', 'ECOportal', $md$Puerta única de los sistemas del Ministerio: la persona ingresa una vez con su correo y su clave de Personal y desde ahí abre cada sistema sin volver a escribir su contraseña. Dirección: `https://ecoportal.ecologia.misiones.gob.ar`.

## Qué hace

- **Ingreso único.** Verifica el correo y la clave contra la base de Personal (solo lectura) y abre una sesión del portal de 8 horas.
- **Botonera.** Muestra una tarjeta por sistema. Cada sistema con ingreso único responde si esa persona tiene acceso; si no lo tiene, la tarjeta no aparece.
- **Pase firmado.** Al tocar una tarjeta, el portal emite un pase (JWT RS256, vida de 60 segundos, de un solo uso) y lo envía por POST al sistema, que abre su propia sesión.
- **Enlaces directos.** Hay sistemas que no usan ingreso único (por ejemplo ECOclaves o el correo): su tarjeta es solo un enlace.
- **Panel Administrar.** Las personas administradoras agregan, editan, ocultan y quitan tarjetas desde el propio portal. Ver [Tarjetas y panel de administración](/gabinete-ministerial/s/ecoportal-tarjetas-y-administracion).

## Tarjetas actuales

| Tarjeta | Tipo |
| --- | --- |
| ECOwiki | Ingreso único |
| ECOsoporte | Ingreso único |
| ECOdatos | Ingreso único |
| ECOtrámites | Ingreso único |
| Alerta Temprana | Ingreso único |
| ECOclaves | Enlace directo |
| ECOcorreo y ECOcorreo Admin | Enlace directo, visibles solo para el equipo de desarrollo |$md$),
    ('ecoportal-arquitectura', 'indice', 'Arquitectura', $md$## Tecnología

| Parte | Tecnología |
| --- | --- |
| API (`server/`) | Node.js, Express, `pg` |
| Interfaz (`web/`) | React y Vite, estilo de la plantilla ECO (Oak Sans, claro y oscuro) |
| Base propia del portal | PostgreSQL (`sso_sistemas`, `sso_sesiones`, intentos de ingreso, `jti_usados`) |
| Base de Personal | MySQL, solo lectura, a través de un adaptador (`server/src/personal/`) |
| Captcha | ALTCHA auto-alojado, sin servicios de terceros |
| Firma de pases | RS256; clave privada en un archivo fuera del repositorio |

## Estructura del repositorio

| Carpeta | Contenido |
| --- | --- |
| `server/` | API: emisor de pases, JWKS, sesión, tarjetas, panel de administración |
| `web/` | Ingreso, botonera y panel Administrar |
| `kit/php`, `kit/node`, `kit/supabase` | Código listo para que un sistema verifique los pases |
| `sistema-falso/` | Servicio de prueba que usa el kit de Node |
| `docs/sso/` | Contrato SSO y vectores de prueba |
| `deploy/` | Guías de despliegue, script de claves y lista de sistemas |

## Contenedores

`portal-db` (PostgreSQL), `portal-api` y `portal-web` (nginx con la interfaz). Solo `portal-web` publica un puerto, por defecto `127.0.0.1:8088`; delante va el proxy del Ministerio con el certificado.

## Seguridad

- El portal falla cerrado: solo `NODE_ENV=development` habilita lo inseguro (claves efímeras, http, adaptador de prueba). Cualquier otro valor se comporta como producción.
- Límites de ingreso por par (correo, IP), por IP y por correo, con la reserva del intento antes de verificar la clave.
- La cookie de sesión es `HttpOnly`, `Secure`, `SameSite=Lax`, y la base guarda solo su `sha256`.
- Los pedidos que modifican datos (`POST`, `PUT`, `DELETE`) se rechazan si vienen de otro origen.
- Cabeceras: CSP con `form-action` limitado a los sistemas con ingreso único, `X-Frame-Options: DENY`, HSTS.
- Nada de pases, claves ni secretos en los registros.$md$),
    ('ecoportal-ingreso-unico', 'indice', 'Ingreso único', $md$Para que un sistema nuevo tenga ingreso único con el portal, debe implementar dos rutas y verificar el pase. Los kits de `kit/php`, `kit/node` y `kit/supabase` ya lo resuelven. Un sistema que no lo necesita se carga como enlace directo y no requiere nada de esto.

## El pase

- Firma **RS256** con `kid`. Clave pública en `GET /.well-known/jwks.json` del portal.
- Datos: `iss`, `aud` (id del sistema), `sub`, `email` (minúsculas), `name`, `use` (`acceso` o `login`), `iat`, `exp` (60 s), `jti` único.
- Opcionales: `rol` (rol cargado en Personal para ese sistema, o el rol base) y `area`. Solo viajan en pases `login`.

## Verificación (orden fijo; el primer fallo corta)

1. Formato y algoritmo: solo RS256.
2. Firma contra el JWKS (caché de 1 hora).
3. `iss` igual al configurado.
4. `aud` igual al id del sistema.
5. `exp` vigente (tolerancia de 60 s; vida máxima de 120 s).
6. `use` igual al que espera la ruta.
7. `jti` no usado antes (solo en `login`).
8. Búsqueda del usuario por correo en minúsculas, activo y sin duplicados.

El motivo del rechazo se registra en el servidor y **nunca** se informa al cliente.

## Rutas que implementa cada sistema

| Ruta | Quién la llama | Respuesta |
| --- | --- | --- |
| `GET /sso/acceso` con `Authorization: Bearer <pase acceso>` | El portal, de servidor a servidor | `200 {"acceso":true,"rol":"..."}`, `200 {"acceso":false}` o `401` |
| `POST /sso/login` con `token=<pase login>` | El navegador, por un formulario autoenviado | `302` al inicio del sistema con sesión propia, o `403` con la página «sin acceso» |

Todas las respuestas llevan `Cache-Control: no-store`. El enlace «sin acceso» apunta al portal sin `?volver`, para evitar bucles.

## Dar de alta el sistema en el portal

Con ingreso único se carga por consola (la dirección de login recibe el pase, por eso no se edita desde el panel):

```bash
docker compose exec portal-api npm run sistemas:cargar -- /deploy/sistemas.produccion.json
docker compose exec portal-api npm run sistemas:listar
```

Cada elemento del JSON lleva `id`, `nombre`, `descripcion`, `icono`, `url_login`, `url_acceso`, `siempre_visible` y, si corresponde, `rol_base` o `solo_para`. En producción las direcciones deben ser `https`.$md$),
    ('ecoportal-tarjetas-y-administracion', 'indice', 'Tarjetas y administración', $md$Las personas administradoras ven un botón **Administrar** en la parte superior del portal. Desde ahí agregan sistemas sin tocar la consola.

## Quién es administrador

Quienes figuren en la variable `PORTAL_ADMINS` del portal (correos separados por comas, en minúsculas). Cualquier otra persona recibe `403` en esas rutas aunque conozca la dirección.

```bash
# .env del portal
PORTAL_ADMINS=persona1@ecologia.misiones.gob.ar,persona2@ecologia.misiones.gob.ar
docker compose up -d portal-api
```

## Agregar un sistema

1. Entrar a **Administrar**.
2. Escribir solo la **dirección web o la IP**. Si falta el esquema se completa: `https://` para nombres y `http://` para IP.
3. Opcionalmente, nombre, descripción e ícono. Si no se escribe nombre, sale de la dirección.
4. **Visible solo para** (opcional): lista de correos. Vacío significa todas las personas.
5. **Agregar**. La tarjeta aparece de inmediato en la botonera.

Lo que se crea desde el panel es siempre un **enlace directo**: no emite pase ni consulta acceso. Un enlace directo admite una IP interna por `http`, porque solo es un vínculo.

## Editar, ocultar y quitar

| Acción | Enlaces directos | Sistemas con ingreso único |
| --- | --- | --- |
| Cambiar nombre, descripción, ícono y «visible solo para» | Sí | Sí |
| Cambiar la dirección | Sí | **No** |
| Ocultar (casilla «Visible») | Sí | Sí |
| Quitar | Sí | No (se oculta) |

La dirección de un sistema con ingreso único no se cambia desde el panel: ahí viaja el pase de la persona, y una dirección equivocada lo enviaría a otro sitio. Se modifica por consola con `sistemas:cargar`.

## Auditoría

Cada alta, cambio, baja y rechazo queda en el registro del servidor (`admin_alta`, `admin_cambio`, `admin_baja`, `admin_rechazado`) con el identificador de la persona y del sistema.

## Rutas de la API

Todas exigen sesión y permiso de administrador.

| Ruta | Función |
| --- | --- |
| `GET /api/admin/sistemas` | Lista todos los sistemas, también los ocultos |
| `POST /api/admin/sistemas` | Alta de un enlace directo |
| `PUT /api/admin/sistemas/:id` | Cambios parciales |
| `DELETE /api/admin/sistemas/:id` | Baja de un enlace directo |$md$),
    ('ecoportal-despliegue', 'indice', 'Despliegue y operación', $md$Producción: `https://ecoportal.ecologia.misiones.gob.ar`, en la VM de Personal. El repositorio trae `docker-compose.yml` con `portal-db`, `portal-api` y `portal-web`.

## Variables principales (`.env`)

| Variable | Uso |
| --- | --- |
| `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB` | Base propia del portal |
| `SSO_ISSUER`, `PORTAL_URL` | Dirección pública del portal (https). El `iss` de los pases es `SSO_ISSUER` tal cual |
| `ALTCHA_HMAC_KEY` | Obligatoria; mínimo 32 caracteres |
| `PERSONAL_ADAPTER`, `PERSONAL_DATABASE_URL` | `mysql` y la base de Personal, con un usuario de solo lectura |
| `PERSONAL_REGISTRO_URL`, `PERSONAL_RECUPERO_URL` | Enlaces de registro y recupero de clave |
| `PORTAL_ADMINS` | Correos que ven el panel Administrar |
| `TRUST_PROXY` | Cantidad exacta de proxies delante de la API |
| `PORTAL_BIND` | Dirección y puerto que publica `portal-web` (por defecto `127.0.0.1:8088`) |

`TRUST_PROXY` debe contar exactamente los saltos: si es menor, todas las personas comparten una IP y los límites de intentos bloquean a todos; si es mayor, se puede falsear la IP.

## Primera instalación

```bash
cp .env.example .env && chmod 600 .env
deploy/generar-clave.sh          # crea secrets/sso-private.pem; hacerlo ANTES de levantar
docker compose up -d --build
docker compose ps                # los tres deben quedar "healthy"
```

## Actualizar

```bash
git pull
docker compose up -d --build
```

Los datos se conservan en el volumen de la base. Hacer una copia antes de cambios grandes.

## Comandos de operación

```bash
docker compose exec portal-api npm run sistemas:listar
docker compose exec portal-api npm run sistemas:cargar -- /deploy/sistemas.produccion.json
docker compose exec portal-api npm run usuarios:listar     # solo con el adaptador de prueba
```

## Rotar la clave de firma

Mover `secrets/sso-private.pem` a otro nombre, correr `deploy/generar-clave.sh` y `docker compose up -d portal-api`. Los sistemas toman el JWKS nuevo; los pases anteriores vencen solos (duran 60 s).

## Problemas frecuentes

| Síntoma | Causa probable |
| --- | --- |
| El ingreso «no queda» | Se entró por `http`: la cookie es `Secure` y el navegador la descarta |
| Un sistema dice que el pase está vencido | Reloj desfasado en la VM del portal o del sistema; activar NTP en ambas |
| Todas las personas se bloquean a la vez | `TRUST_PROXY` con menos saltos de los reales |
| Una tarjeta aparece gris («No disponible») | El sistema no respondió a `/sso/acceso` en 3 segundos |
| `portal-api` no arranca | Falta una variable obligatoria; ver `docker compose logs portal-api` |$md$),
    ('ecoportal-pendientes', 'indice', 'Estado y pendientes', $md$## Estado

- En producción, conectado a la base de Personal con un usuario de solo lectura.
- Panel **Administrar** disponible para los correos de `PORTAL_ADMINS`.

## Límites actuales

- El panel solo crea **enlaces directos**. Un sistema nuevo con ingreso único requiere implementar el kit (`/sso/acceso` y `/sso/login`) y cargarse con `sistemas:cargar`.
- La dirección de un sistema con ingreso único no se edita desde el panel, a propósito: ahí viaja el pase de la persona.

## Pendientes

- Definir las copias de seguridad de la base del portal en la infraestructura nueva.
- Cargar la lista de administradores (`PORTAL_ADMINS`) en el `.env` de producción si todavía no está.$md$),
    ('ecoclaves', 'indice', 'ECOclaves', $md$Gestor de contraseñas del Ministerio, basado en Vaultwarden (compatible con Bitwarden), con la identidad visual del Ministerio. Dirección: `https://ecoclaves.ecologia.misiones.gob.ar`.

## Para qué sirve

Guardar y compartir contraseñas del equipo de forma cifrada. Cada persona arma su **clave maestra**; nadie más la conoce y no se puede recuperar. Se usa desde el navegador, la extensión y las aplicaciones de Bitwarden.

## Cómo se entra

ECOclaves **no** usa el ingreso único del ECOportal: su tarjeta en el portal es un enlace directo que abre la pantalla de ingreso con el correo ya completado. La persona escribe su clave maestra.

## Estado actual

- El registro de cuentas nuevas está cerrado (`SIGNUPS_ALLOWED=false`) y las invitaciones también (`INVITATIONS_ALLOWED=false`), porque todavía no hay un servidor de correo propio que envíe las invitaciones.
- Cuando el servidor de correo esté funcionando se agregará el botón de registro para las personas que aún no tienen clave maestra.
- La vista en celular está ajustada.

## Qué no va en la wiki

Las contraseñas viven solo en ECOclaves. La wiki guarda únicamente el nombre del item de referencia.$md$),
    ('ecoclaves-arquitectura', 'indice', 'Arquitectura', $md$## Servicios

| Servicio | Función |
| --- | --- |
| `vaultwarden` | Imagen oficial con el tema del Ministerio montado desde `branding/`. Datos en `./vw-data` |
| `caddy` | Proxy interno (`Caddyfile.interno`): sirve HTTP, porque el HTTPS lo termina el proxy central del Ministerio |

## Tema del Ministerio (`branding/`)

| Carpeta | Qué es |
| --- | --- |
| `scss/` | CSS que Vaultwarden mezcla en su hoja de estilos (mecanismo oficial; no se toca la imagen) |
| `js/tema.js` | Botón de tema claro y oscuro y franja de la pantalla de ingreso |
| `fonts/` | Oak Sans (licencia OFL) |
| `images/` | Flor del Lapacho |
| `favicon/` | Favicon, apple-touch e íconos de Android |
| `locales/es/` | Español con «caja fuerte» cambiado por «gestor de claves» y los textos que quedaron en inglés traducidos |
| `admin/` | Plantillas del panel de administración |

El `Dockerfile` carga `tema.js` en el `index.html` y fija el viewport (`width=device-width, initial-scale=1, viewport-fit=cover`) para el celular.

## Panel de administración

`/admin` responde 404 salvo desde las redes de `ADMIN_REDES` (por defecto `10.0.0.0/8 192.168.0.0/16`). Esto depende de que el proxy central informe la IP real del cliente (`option forwardfor`); hay que comprobarlo desde fuera.

## Probar en local

```bash
npm install
npm run dev      # https://localhost:5180 (aceptar el certificado de desarrollo)
```

Baja el Vaultwarden oficial desde su imagen y lo ejecuta con datos propios en `.dev/`. `npm run dev:reset` borra los datos de prueba.$md$),
    ('ecoclaves-despliegue', 'indice', 'Despliegue y operación', $md$## Variables (`.env`, permisos 600, no se commitea)

| Variable | Valor |
| --- | --- |
| `DOMAIN` | `https://ecoclaves.ecologia.misiones.gob.ar` |
| `SIGNUPS_ALLOWED` | `false` |
| `INVITATIONS_ALLOWED` | `false`. Para sumar a alguien, habilitar e invitar solo cuando vaya a registrarse en el momento |
| `ADMIN_REDES` | Redes desde las que se puede abrir `/admin` |
| `INVITATION_ORG_NAME` | `ECOclaves`, el nombre que figura en los correos de invitación |
| `ADMIN_TOKEN` | Hash Argon2 (nunca en texto plano), entre comillas simples |

Generar el hash del token de administración:

```bash
docker compose exec -it vaultwarden /vaultwarden hash
```

## Actualizar el tema o la configuración

```bash
cd ~/EcoClaves
git pull
docker compose -f docker-compose.yml up -d --build --force-recreate vaultwarden
```

`--force-recreate` hace falta: Vaultwarden guarda el CSS al arrancar y los favicon son montajes de archivo. Después, en el navegador, Ctrl+Shift+R. Para actualizar Vaultwarden en sí: `docker compose -f docker-compose.yml build --pull` antes del `up`.

## Copias de seguridad

Todo el estado está en `./vw-data` (base de datos, adjuntos y claves del servidor). Debe entrar en la copia de seguridad. Las bóvedas están cifradas con la clave maestra de cada persona: sin ella, ni la copia ni el administrador pueden leerlas.

## Registrar cuentas nuevas (hasta que haya correo propio)

1. Poner `SIGNUPS_ALLOWED=true` o invitar desde `/admin`.
2. La persona crea su cuenta y su clave maestra.
3. Volver a `SIGNUPS_ALLOWED=false` y recrear el contenedor.

## Problemas frecuentes

| Síntoma | Causa probable |
| --- | --- |
| No se ven los cambios de textos o estilo | Caché del navegador; recargar con Ctrl+Shift+R |
| `/admin` da 404 desde la red interna | El proxy no informa la IP real del cliente |
| El tema no cambia después de `git pull` | Falta `--force-recreate` |$md$),
    ('ecoclaves-pendientes', 'indice', 'Estado y pendientes', $md$## Estado

- En producción, con el tema del Ministerio y vista de celular ajustada.
- Registro de cuentas e invitaciones cerrados (`SIGNUPS_ALLOWED=false`, `INVITATIONS_ALLOWED=false`).

## Pendientes

- **Registro de personas nuevas:** agregar el botón «Registrarse» en la pantalla de ingreso cuando el servidor de correo propio esté funcionando, para que quienes aún no tienen clave maestra puedan crearla.
- Definir las copias de seguridad de `vw-data` en la infraestructura nueva.$md$),
    ('ecowiki', 'indice', 'ECOwiki', $md$Base de conocimiento del Ministerio. Cada área tiene su espacio, con secciones, páginas, anuncios, estado de sistemas y referencias a credenciales. Dirección: `https://ecowiki.ecologia.misiones.gob.ar`.

## Qué ofrece

- **Espacios por área**, con administradores propios.
- **Editor de bloques**: texto, títulos, listas, llamados, tablas, código, imágenes, archivos, PDF incrustado y organigrama.
- **Versiones** de cada página, con restauración y control de edición simultánea.
- **Estado de sistemas**: la API verifica cada 60 segundos los sistemas cargados y marca en línea, lento o caído.
- **Referencias de credenciales**: guarda solo el nombre del item de ECOclaves, nunca contraseñas.
- **Lectura pública** de lo marcado como general; lo restringido solo lo ven los administradores del espacio.
- **Ingreso único** desde el ECOportal.
- Buscador (Ctrl+K), modo oscuro y sidebar colapsable.

## Espacios

Ordenamiento Territorial, Gabinete y Áreas Centrales (con *Proc. I.S. y Cómputos* y la subárea restringida *Desarrollo y Sistemas*, donde está esta documentación).$md$),
    ('ecowiki-arquitectura', 'indice', 'Arquitectura', $md$## Tecnología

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

La guía interactiva, las capturas y el zip de la plantilla visual se sirven dentro de la wiki en `/eco/`, con la misma restricción que la subárea *Desarrollo y Sistemas*. Los archivos vienen del volumen `./eco`.$md$),
    ('ecowiki-accesos-y-roles', 'indice', 'Accesos y roles', $md$## Ingreso

- **Por el ECOportal** (recomendado): ver [ECOportal · Ingreso único](/gabinete-ministerial/s/ecoportal-ingreso-unico). Quien ingresa por primera vez queda como lector.
- **Con contraseña**, como respaldo, en `/login`.

## Roles

| Rol | Qué puede |
| --- | --- |
| Lector (`general`) | Leer el contenido general, los anuncios y el estado de sistemas |
| Administrador de espacio (`admin_espacio`) | Además edita contenido, publica anuncios, gestiona sistemas y referencias de credenciales, y ve la auditoría de su espacio |
| Administrador global | Todo, incluidos espacios y usuarios |

Un usuario puede tener roles distintos en espacios distintos. Sin rol en un espacio, la API responde 404 para no revelar que existe.

| Recurso | Lector | Admin de espacio | Admin global |
| --- | --- | --- | --- |
| Páginas y secciones generales | leer | leer y editar | todo |
| Páginas y secciones restringidas | no | leer y editar | todo |
| Anuncios del espacio | leer | crear y publicar | todo |
| Referencias de credenciales | no | leer y editar | todo |
| Auditoría | no | su espacio | todo |
| Espacios y usuarios | no | no | todo |

## Alta y baja de personas

Con ingreso único el alta es automática (lector). Para dar un rol: **Administración → Usuarios y roles**, elegir espacio y rol y pulsar *Asignar*. Para quitar el acceso se **desactiva** a la persona: su sesión deja de valer en el acto y el portal deja de mostrarle la wiki.

## Auditoría

Se registran `login_sso`, `sso_rechazado` y los cambios de contenido. Nunca se guardan pases ni contraseñas.$md$),
    ('ecowiki-despliegue', 'indice', 'Despliegue y operación', $md$La wiki corre con Docker Compose (`db`, `api`, `web`). Dirección pública: `https://ecowiki.ecologia.misiones.gob.ar`.

## Variables principales (`.env`)

| Variable | Uso |
| --- | --- |
| `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB` | Superusuario del contenedor; lo usan solo `migrate.js` y `seed.js` |
| `APP_DB_USER`, `APP_DB_PASSWORD` | Usuario de la API con permisos mínimos |
| `SESSION_SECRET` | Firma del token de sesión (mínimo 32 caracteres) |
| `COOKIE_SECURE` | `true` detrás de HTTPS |
| `ADMIN_EMAIL`, `ADMIN_PASSWORD_INICIAL` | Administrador global inicial (cambia la clave al primer ingreso) |
| `SSO_JWKS_URL`, `SSO_ISSUER`, `SSO_AUDIENCE`, `SSO_PORTAL_URL` | Ingreso único. Con `SSO_JWKS_URL` vacío el SSO queda desactivado |
| `VAULTWARDEN_URL` | Enlace de las referencias de credenciales (ECOclaves) |

## Instalar y actualizar

```bash
cp .env.example .env && chmod 600 .env
docker compose up -d --build
docker compose ps                  # db, api y web deben quedar "healthy"
```

Para actualizar: `git pull` y `docker compose up -d --build`. Las migraciones y los seeds nuevos se aplican al arrancar.

## Cargar o corregir contenido por SQL

```bash
docker compose exec -T db sh -c 'psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < archivo.sql
```

Los archivos de `db/manual/` están pensados para correrse a mano; los de `db/seed/` se aplican una sola vez al arrancar.

## Comprobaciones del ingreso único

```bash
curl -si https://ecowiki.ecologia.misiones.gob.ar/sso/acceso | head -3    # 401 sin pase
curl -si -X POST -d token=x https://ecowiki.ecologia.misiones.gob.ar/sso/login | head -3   # 403
```

Un 404 indica `SSO_JWKS_URL` vacío; recibir la página de la web indica que `web` no se reconstruyó.

## Copias de seguridad

La base está en el volumen `wiki_db` y los archivos subidos en `wiki_files`. Ambos deben entrar en la copia de seguridad antes de cualquier cambio importante.

## Monitor de sistemas

La API (nunca el navegador) verifica cada 60 s los sistemas activos: con `url`, un `HEAD` con timeout de 5 s y certificados estrictos; sin `url`, una conexión TCP a `ip:puerto`. Menos de 2 s es en línea, de 2 a 5 s es lento, y error, timeout o 5xx es caído. Se conservan 30 días de verificaciones.$md$),
    ('ecowiki-pendientes', 'indice', 'Estado y pendientes', $md$## Estado

- En producción, con ingreso único desde el ECOportal y el login con contraseña como respaldo.
- Documentación de los sistemas cargada en *Desarrollo y Sistemas → Sistemas*.

## Pendientes

- **Anuncios:** siguen guardándose en Markdown. La columna `announcements.cuerpo_json` ya existe, pero faltan la API y la pantalla para el editor de bloques.
- **Monitor de sistemas:** anotar los hosts que no resultan alcanzables desde el contenedor `api` (aparecen como caídos aunque funcionen).
- **Archivos huérfanos:** los archivos subidos y luego no usados no se limpian solos.
- Definir las copias de seguridad de `wiki_db` y `wiki_files` en la infraestructura nueva.$md$),
    ('ecosoporte', 'indice', 'ECOsoporte', $md$Pedidos de soporte informático del Ministerio: las personas piden ayuda desde la computadora o el celular y el equipo de Desarrollo y Soporte la gestiona con tablero kanban, mensajería en tiempo real, plazos y estadísticas. Dirección: `https://ecosoporte.ecologia.misiones.gob.ar`.

## Qué ofrece

- **Pedidos** con adjuntos, estados, prioridades y plazos en horas hábiles.
- **Tablero kanban** para el equipo técnico.
- **Mensajería en tiempo real** dentro de cada pedido, con presencia y «está escribiendo».
- **Notificaciones y correos** (con un servidor de correo configurado).
- **Alertas de plazo, autocierre y asignación** a cargo de un proceso aparte (worker).
- **Estadísticas**, con Metabase opcional.
- **Documentación de la API** en `/api/docs`.

## Roles

| Rol | Qué hace |
| --- | --- |
| Solicitante | Crea pedidos y sigue los suyos |
| Técnico | Atiende y gestiona pedidos |
| Administrador | Configura el sistema y las personas |

Quien figura en Personal y entra por primera vez desde el ECOportal se crea como solicitante.

## Documentación del repositorio

`docs/SPEC.md` (especificación), `docs/API.md` (contrato HTTP), `docs/DECISIONES.md`, `docs/OPERACION.md` y `docs/PERFORMANCE.md`.$md$),
    ('ecosoporte-arquitectura', 'indice', 'Arquitectura', $md$```mermaid
flowchart LR
  N[Navegador<br/>React] -->|HTTP| P[Caddy<br/>web + proxy]
  N <-->|Socket.IO| P
  P --> A[API<br/>Fastify + Socket.IO]
  A -->|datos + outbox<br/>en la misma transacción| D[(PostgreSQL)]
  D -->|LISTEN/NOTIFY| W[Worker<br/>pg-boss]
  W -->|eventos en vivo vía Postgres| A
  W --> M[Correo SMTP]
  A -->|solo lectura| S[(Base de Personal)]
  Portal[ECOportal] -->|pase JWT| P
```

## Tecnología

| Parte | Tecnología |
| --- | --- |
| Interfaz | React |
| API | Fastify con Socket.IO, base con Drizzle |
| Worker | Misma imagen que la API, colas con pg-boss |
| Proxy y web | Caddy |
| Base de datos | PostgreSQL 16 |
| Pruebas | Unitarias y de integración con Postgres real; extremo a extremo con Playwright |

## Carpetas

| Carpeta | Contenido |
| --- | --- |
| `packages/shared` | Reglas de dominio (estados, plazos, permisos), esquemas y contratos |
| `apps/api` | API, autenticación, base de datos y tiempo real |
| `apps/worker` | Publicación del outbox, correos, alertas de plazo, autocierre y asignación |
| `apps/web` | Interfaz |
| `docker/`, `scripts/`, `tests/` | Despliegue, utilidades y pruebas |

## Patrón de eventos (outbox)

La API no encola ni emite eventos por su cuenta: cada cambio escribe un evento en `outbox_eventos` dentro de la misma transacción y el worker lo publica (sockets, notificaciones, correos). Si el worker se detiene no se pierde nada: se publica al volver. Solo la presencia y «está escribiendo» viajan directo.

## Contenedores

`proxy` (Caddy: web, `/api`, `/auth/portal`, `/socket.io`; `/dev` bloqueado), `api` (al arrancar migra, carga datos iniciales y actualiza permisos), `worker`, `db` y, opcionalmente, `metabase`. Solo el proxy publica un puerto.$md$),
    ('ecosoporte-accesos-y-roles', 'indice', 'Accesos y roles', $md$## Ingreso desde el ECOportal

El portal autentica a la persona y la envía con un pase firmado. ECOsoporte lo valida, abre una sesión propia y quita el pase de la dirección.

| Ruta | Uso |
| --- | --- |
| `POST /auth/portal` con `token` | Ingreso desde la botonera (recomendado: el pase no queda en la URL) |
| `GET /sso/acceso` (según el contrato del portal) | Consulta de acceso para mostrar la tarjeta |
| `GET /api/sso/usuario-existe?email=` con `X-Portal-Key` | Consulta de existencia de usuarios |

Datos del pase: `email` y `exp` obligatorios; `iss` igual a `PORTAL_JWT_ISSUER`; `aud` si se define `PORTAL_JWT_AUDIENCE`; `jti` opcional (si viene, sirve una sola vez). Tolerancia de reloj: 30 s. Firma RS256 (clave pública o JWKS) o HS256. El único lugar para ajustar nombres de datos del pase es `apps/api/src/auth/mapear-claims.ts`.

Quien no figura en Personal ve «Su usuario no está habilitado».

## Ingreso de respaldo

`/login` admite correo y contraseña (argon2id) con verificación ALTCHA propia y recupero por correo.

## Base de Personal

Con `PERSONAL_DATABASE_URL` se consulta en cada ingreso, siempre en modo de solo lectura, para actualizar nombre, área y estado; quien figura inactivo queda bloqueado. Los nombres de la tabla y de las columnas se ajustan en un único archivo: `apps/api/src/auth/personal/tabla.ts`. Usar un usuario de base de datos que solo pueda leer esa tabla.

## Roles

Solicitante, técnico y administrador. El administrador inicial se crea con `ADMIN_EMAIL`; su contraseña generada queda en el volumen `secretos`:

```bash
docker compose exec api cat /data/secretos/admin-inicial
```

Cambiar la contraseña y borrar ese archivo.$md$),
    ('ecosoporte-despliegue', 'indice', 'Despliegue y operación', $md$## Instalar

```bash
cp .env.example .env     # completar lo marcado [OBLIGATORIO]
docker compose up -d --build
docker compose ps
```

Sin editar nada arranca una instalación sin datos de demostración. `SESSION_SECRET` y `ALTCHA_HMAC_KEY` se generan solos y quedan en el volumen `secretos`.

## Variables que hay que definir en producción

| Variable | Qué poner |
| --- | --- |
| `APP_URL` | Dirección exacta con la que se abre el sistema (https) |
| `POSTGRES_PASSWORD` | Clave aleatoria (letras, números, `-` y `_`) |
| `ADMIN_EMAIL` | Correo del administrador inicial |
| `PORTAL_URL`, `PORTAL_JWT_*`, `PORTAL_API_KEY` | Las acordadas con el ECOportal |
| `PERSONAL_DATABASE_URL` | Base de Personal, solo lectura |
| `SMTP_*`, `MAIL_FROM` | Servidor de correo. Sin `SMTP_HOST` en producción los correos no se envían ni se guardan |
| `HSTS`, `CADDY_TRUSTED_PROXIES`, `TRUST_PROXY` | HTTPS y proxy: poner la IP del proxy que está delante |

No definir `SEED_DEMO` en producción: carga usuarios de demostración con contraseña pública.

## HTTPS y cookies

Las cookies son `Secure`. Detrás del proxy con TLS usar `APP_URL=https://…`. Si `APP_URL` no coincide con la dirección del navegador, la API rechaza las modificaciones. Para una red interna sin TLS: `APP_URL=http://IP:puerto` y `COOKIE_SECURE=false`.

## Uso diario

```bash
docker compose ps
docker compose logs -f --tail=100
git pull && docker compose up -d --build     # actualizar (hacer antes un backup)
```

## Volúmenes y copias de seguridad

`pgdata` (base), `uploads` (adjuntos) y `secretos` (claves generadas y contraseña inicial). `docker compose down -v` **los borra**. Si se pierde `secretos` se generan claves nuevas y todas las personas deben volver a ingresar.

```bash
npm run backup-db      # copia de la base
```

## Estadísticas (Metabase)

```bash
docker compose --profile stats up -d
```

## Comandos de desarrollo

| Comando | Qué hace |
| --- | --- |
| `npm run dev` | Todo el sistema en local, con PostgreSQL embebido |
| `npm test` | Pruebas unitarias y de integración |
| `npm run e2e` | Pruebas de punta a punta |
| `npm run db:migrate` · `db:seed` · `db:reset` | Base de datos (`db:reset` borra los datos) |
| `npm run dev:token -- --email <correo>` | Dirección de ingreso como si viniera del portal |$md$),
    ('ecosoporte-pendientes', 'indice', 'Estado y pendientes', $md$## Estado

- En producción, con ingreso desde el ECOportal y el ingreso con contraseña como respaldo.

## Pendientes

- **Correo saliente:** sin un servidor SMTP configurado no se envían avisos ni recuperos de clave. Depende del servidor de correo propio del Ministerio (Stalwart), que está en preparación.
- Definir las copias de seguridad de `pgdata`, `uploads` y `secretos` en la infraestructura nueva.
- Metabase (estadísticas) es opcional y no está habilitado por defecto.$md$)
) AS v(seccion, slug, titulo, md) ON v.seccion = sec.slug
  ON CONFLICT (section_id, slug) DO NOTHING
  RETURNING id, titulo, contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md)
SELECT id, 1, titulo, contenido_md FROM nuevas;

COMMIT;
