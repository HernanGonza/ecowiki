# Despliegue y operación

## Instalar

```bash
cp .env.example .env     # completar lo marcado [OBLIGATORIO]
docker compose up -d --build
docker compose ps
```

Sin editar nada arranca una instalación sin datos de demostración. `SESSION_SECRET` y `ALTCHA_HMAC_KEY` se generan solos y quedan en el volumen `secretos`.

## Variables que hay que definir en producción

| Variable | Qué poner |
| --- | --- |
| `APP_URL` | Dirección exacta con la que se abre el sistema (https) |
| `POSTGRES_PASSWORD` | Clave aleatoria (letras, números, `-` y `_`) |
| `ADMIN_EMAIL` | Correo del administrador inicial |
| `PORTAL_URL`, `PORTAL_JWT_*`, `PORTAL_API_KEY` | Las acordadas con el ECOportal |
| `PERSONAL_DATABASE_URL` | Base de Personal, solo lectura |
| `SMTP_*`, `MAIL_FROM` | Servidor de correo. Sin `SMTP_HOST` en producción los correos no se envían ni se guardan |
| `HSTS`, `CADDY_TRUSTED_PROXIES`, `TRUST_PROXY` | HTTPS y proxy: poner la IP del proxy que está delante |

No definir `SEED_DEMO` en producción: carga usuarios de demostración con contraseña pública.

## HTTPS y cookies

Las cookies son `Secure`. Detrás del proxy con TLS usar `APP_URL=https://…`. Si `APP_URL` no coincide con la dirección del navegador, la API rechaza las modificaciones. Para una red interna sin TLS: `APP_URL=http://IP:puerto` y `COOKIE_SECURE=false`.

## Uso diario

```bash
docker compose ps
docker compose logs -f --tail=100
git pull && docker compose up -d --build     # actualizar (hacer antes un backup)
```

## Volúmenes y copias de seguridad

`pgdata` (base), `uploads` (adjuntos) y `secretos` (claves generadas y contraseña inicial). `docker compose down -v` **los borra**. Si se pierde `secretos` se generan claves nuevas y todas las personas deben volver a ingresar.

```bash
npm run backup-db      # copia de la base
```

## Estadísticas (Metabase)

```bash
docker compose --profile stats up -d
```

## Comandos de desarrollo

| Comando | Qué hace |
| --- | --- |
| `npm run dev` | Todo el sistema en local, con PostgreSQL embebido |
| `npm test` | Pruebas unitarias y de integración |
| `npm run e2e` | Pruebas de punta a punta |
| `npm run db:migrate` · `db:seed` · `db:reset` | Base de datos (`db:reset` borra los datos) |
| `npm run dev:token -- --email <correo>` | Dirección de ingreso como si viniera del portal |
