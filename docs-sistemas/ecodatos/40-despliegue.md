# Despliegue y operación

## Puesta en marcha

```bash
# en la carpeta del compose de ecodatos
docker compose up -d
docker compose ps
```

El compose incluye el de Supabase (`infra/supabase/docker`), `nginx` y `mailer`. El front se compila con `npm run build` dentro de `frontend/`; nginx sirve la carpeta `dist`.

## Variables del servicio de correo

`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, `SMTP_SENDER_NAME` y `SERVICE_ROLE_KEY` (en el `.env` de la VM; nunca en el repositorio).

## Actualizar el front

```bash
cd frontend && npm install && npm run build
docker compose restart nginx
```

## Actualizar una función de borde

Editar el archivo en `infra/supabase/docker/volumes/functions/<nombre>/` y reiniciar el contenedor de funciones:

```bash
docker compose restart functions
```

## Migraciones de base

Aplicar con `psql` los archivos de `db/migraciones/` en orden de fecha. Hacer antes una copia de la base.

## Copias de seguridad

La base PostgreSQL y el almacenamiento de archivos de Supabase están en volúmenes de Docker de la VM. Deben entrar en la copia de seguridad antes de cualquier migración o actualización de Supabase.

## Comprobaciones

```bash
curl -s https://ecodatos.ecologia.misiones.gob.ar/rest/v1/ -o /dev/null -w '%{http_code}\n'   # responde (401 sin clave)
curl -si https://ecodatos.ecologia.misiones.gob.ar/functions/v1/sso/acceso | head -3          # 401 sin pase
```

## Nota

El nginx de esta VM también reenvía `/mapas/` y `/geolytic-api/` al servidor de mapas. La wiki, ECOclaves y el portal ya no cuelgan de este dominio: cada uno tiene su dirección propia.
