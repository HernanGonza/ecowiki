# Arquitectura

## Servidor web (nginx)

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

`infra/mailer` (Node.js) envía por SMTP los informes y avisos; usa `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` y `SMTP_SENDER_NAME`.
