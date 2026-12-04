# Arquitectura

```mermaid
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

`proxy` (Caddy: web, `/api`, `/auth/portal`, `/socket.io`; `/dev` bloqueado), `api` (al arrancar migra, carga datos iniciales y actualiza permisos), `worker`, `db` y, opcionalmente, `metabase`. Solo el proxy publica un puerto.
