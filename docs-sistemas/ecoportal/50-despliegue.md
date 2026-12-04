# Despliegue y operación

Producción: `https://ecoportal.ecologia.misiones.gob.ar`, en la VM de Personal. El repositorio trae `docker-compose.yml` con `portal-db`, `portal-api` y `portal-web`.

## Variables principales (`.env`)

| Variable | Uso |
| --- | --- |
| `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB` | Base propia del portal |
| `SSO_ISSUER`, `PORTAL_URL` | Dirección pública del portal (https). El `iss` de los pases es `SSO_ISSUER` tal cual |
| `ALTCHA_HMAC_KEY` | Obligatoria; mínimo 32 caracteres |
| `PERSONAL_ADAPTER`, `PERSONAL_DATABASE_URL` | `mysql` y la base de Personal, con un usuario de solo lectura |
| `PERSONAL_REGISTRO_URL`, `PERSONAL_RECUPERO_URL` | Enlaces de registro y recupero de clave |
| `PORTAL_ADMINS` | Correos que ven el panel Administrar |
| `TRUST_PROXY` | Cantidad exacta de proxies delante de la API |
| `PORTAL_BIND` | Dirección y puerto que publica `portal-web` (por defecto `127.0.0.1:8088`) |

`TRUST_PROXY` debe contar exactamente los saltos: si es menor, todas las personas comparten una IP y los límites de intentos bloquean a todos; si es mayor, se puede falsear la IP.

## Primera instalación

```bash
cp .env.example .env && chmod 600 .env
deploy/generar-clave.sh          # crea secrets/sso-private.pem; hacerlo ANTES de levantar
docker compose up -d --build
docker compose ps                # los tres deben quedar "healthy"
```

## Actualizar

```bash
git pull
docker compose up -d --build
```

Los datos se conservan en el volumen de la base. Hacer una copia antes de cambios grandes.

## Comandos de operación

```bash
docker compose exec portal-api npm run sistemas:listar
docker compose exec portal-api npm run sistemas:cargar -- /deploy/sistemas.produccion.json
docker compose exec portal-api npm run usuarios:listar     # solo con el adaptador de prueba
```

## Rotar la clave de firma

Mover `secrets/sso-private.pem` a otro nombre, correr `deploy/generar-clave.sh` y `docker compose up -d portal-api`. Los sistemas toman el JWKS nuevo; los pases anteriores vencen solos (duran 60 s).

## Problemas frecuentes

| Síntoma | Causa probable |
| --- | --- |
| El ingreso «no queda» | Se entró por `http`: la cookie es `Secure` y el navegador la descarta |
| Un sistema dice que el pase está vencido | Reloj desfasado en la VM del portal o del sistema; activar NTP en ambas |
| Todas las personas se bloquean a la vez | `TRUST_PROXY` con menos saltos de los reales |
| Una tarjeta aparece gris («No disponible») | El sistema no respondió a `/sso/acceso` en 3 segundos |
| `portal-api` no arranca | Falta una variable obligatoria; ver `docker compose logs portal-api` |
