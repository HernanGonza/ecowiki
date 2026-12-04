# Estado y pendientes

## Estado

- En producción, con ingreso desde el ECOportal y el ingreso con contraseña como respaldo.

## Pendientes

- **Correo saliente:** sin un servidor SMTP configurado no se envían avisos ni recuperos de clave. Depende del servidor de correo propio del Ministerio (Stalwart), que está en preparación.
- Definir las copias de seguridad de `pgdata`, `uploads` y `secretos` en la infraestructura nueva.
- Metabase (estadísticas) es opcional y no está habilitado por defecto.
