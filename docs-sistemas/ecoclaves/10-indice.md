# ECOclaves

Gestor de contraseñas del Ministerio, basado en Vaultwarden (compatible con Bitwarden), con la identidad visual del Ministerio. Dirección: `https://ecoclaves.ecologia.misiones.gob.ar`.

## Para qué sirve

Guardar y compartir contraseñas del equipo de forma cifrada. Cada persona arma su **clave maestra**; nadie más la conoce y no se puede recuperar. Se usa desde el navegador, la extensión y las aplicaciones de Bitwarden.

## Cómo se entra

ECOclaves **no** usa el ingreso único del ECOportal: su tarjeta en el portal es un enlace directo que abre la pantalla de ingreso con el correo ya completado. La persona escribe su clave maestra.

## Estado actual

- El registro de cuentas nuevas está cerrado (`SIGNUPS_ALLOWED=false`) y las invitaciones también (`INVITATIONS_ALLOWED=false`), porque todavía no hay un servidor de correo propio que envíe las invitaciones.
- Cuando el servidor de correo esté funcionando se agregará el botón de registro para las personas que aún no tienen clave maestra.
- La vista en celular está ajustada.

## Qué no va en la wiki

Las contraseñas viven solo en ECOclaves. La wiki guarda únicamente el nombre del item de referencia.
