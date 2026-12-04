# Arquitectura

## Tecnología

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
- Nada de pases, claves ni secretos en los registros.
