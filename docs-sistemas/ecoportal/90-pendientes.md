# Estado y pendientes

## Estado

- En producción, conectado a la base de Personal con un usuario de solo lectura.
- Panel **Administrar** disponible para los correos de `PORTAL_ADMINS`.

## Límites actuales

- El panel solo crea **enlaces directos**. Un sistema nuevo con ingreso único requiere implementar el kit (`/sso/acceso` y `/sso/login`) y cargarse con `sistemas:cargar`.
- La dirección de un sistema con ingreso único no se edita desde el panel, a propósito: ahí viaja el pase de la persona.

## Pendientes

- Definir las copias de seguridad de la base del portal en la infraestructura nueva.
- Cargar la lista de administradores (`PORTAL_ADMINS`) en el `.env` de producción si todavía no está.
