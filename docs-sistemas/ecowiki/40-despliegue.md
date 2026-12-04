# Despliegue y operación

La wiki corre con Docker Compose (`db`, `api`, `web`). Dirección pública: `https://ecowiki.ecologia.misiones.gob.ar`.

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

La API (nunca el navegador) verifica cada 60 s los sistemas activos: con `url`, un `HEAD` con timeout de 5 s y certificados estrictos; sin `url`, una conexión TCP a `ip:puerto`. Menos de 2 s es en línea, de 2 a 5 s es lento, y error, timeout o 5xx es caído. Se conservan 30 días de verificaciones.
