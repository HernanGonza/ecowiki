# ECOsoporte

Pedidos de soporte informático del Ministerio: las personas piden ayuda desde la computadora o el celular y el equipo de Desarrollo y Soporte la gestiona con tablero kanban, mensajería en tiempo real, plazos y estadísticas. Dirección: `https://ecosoporte.ecologia.misiones.gob.ar`.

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

`docs/SPEC.md` (especificación), `docs/API.md` (contrato HTTP), `docs/DECISIONES.md`, `docs/OPERACION.md` y `docs/PERFORMANCE.md`.
