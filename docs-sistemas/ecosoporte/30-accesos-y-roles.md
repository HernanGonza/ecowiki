# Accesos y roles

## Ingreso desde el ECOportal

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

Cambiar la contraseña y borrar ese archivo.
