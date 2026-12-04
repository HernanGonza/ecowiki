# Accesos y roles

## Ingreso por el ECOportal

La función de borde `sso` (`/functions/v1/sso/...`) implementa el contrato del portal (ver [ECOportal · Ingreso único](/gabinete-ministerial/s/ecoportal-ingreso-unico)):

| Ruta | Función |
| --- | --- |
| `GET /functions/v1/sso/acceso` | El portal pregunta, con un pase, si la persona tiene acceso |
| `POST /functions/v1/sso/login` | El navegador envía el pase y la función abre la sesión de ECOdatos |

Variables de la función: `SSO_JWKS_URL` (https), `SSO_ISSUER`, `SSO_AUD`, `SSO_SISTEMA` (`ecodatos` o `alerta`), `SSO_INICIO_URL` y `SSO_PORTAL_URL`, además de las claves de Supabase. La persona se busca **por correo** con una función de base (`buscar_usuario_ecodatos`); si el correo no existe o está duplicado, no hay acceso. El esquema `sso` debe estar expuesto en PostgREST.

## Ingreso con contraseña

La pantalla de ingreso de la web (`/login`) sigue disponible, con recuperación de clave por correo.

## Roles y áreas

Los usuarios, las áreas y los módulos se administran desde la web, a través de las funciones `users-*`, `areas-*` y `modulo-create`. Para conocer los permisos exactos de cada rol, ver el código de esas funciones y `ecodatos/db/`.
