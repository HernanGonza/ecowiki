# Despliegue y operación

## Variables (`.env`, permisos 600, no se commitea)

| Variable | Valor |
| --- | --- |
| `DOMAIN` | `https://ecoclaves.ecologia.misiones.gob.ar` |
| `SIGNUPS_ALLOWED` | `false` |
| `INVITATIONS_ALLOWED` | `false`. Para sumar a alguien, habilitar e invitar solo cuando vaya a registrarse en el momento |
| `ADMIN_REDES` | Redes desde las que se puede abrir `/admin` |
| `INVITATION_ORG_NAME` | `ECOclaves`, el nombre que figura en los correos de invitación |
| `ADMIN_TOKEN` | Hash Argon2 (nunca en texto plano), entre comillas simples |

Generar el hash del token de administración:

```bash
docker compose exec -it vaultwarden /vaultwarden hash
```

## Actualizar el tema o la configuración

```bash
cd ~/EcoClaves
git pull
docker compose -f docker-compose.yml up -d --build --force-recreate vaultwarden
```

`--force-recreate` hace falta: Vaultwarden guarda el CSS al arrancar y los favicon son montajes de archivo. Después, en el navegador, Ctrl+Shift+R. Para actualizar Vaultwarden en sí: `docker compose -f docker-compose.yml build --pull` antes del `up`.

## Copias de seguridad

Todo el estado está en `./vw-data` (base de datos, adjuntos y claves del servidor). Debe entrar en la copia de seguridad. Las bóvedas están cifradas con la clave maestra de cada persona: sin ella, ni la copia ni el administrador pueden leerlas.

## Registrar cuentas nuevas (hasta que haya correo propio)

1. Poner `SIGNUPS_ALLOWED=true` o invitar desde `/admin`.
2. La persona crea su cuenta y su clave maestra.
3. Volver a `SIGNUPS_ALLOWED=false` y recrear el contenedor.

## Problemas frecuentes

| Síntoma | Causa probable |
| --- | --- |
| No se ven los cambios de textos o estilo | Caché del navegador; recargar con Ctrl+Shift+R |
| `/admin` da 404 desde la red interna | El proxy no informa la IP real del cliente |
| El tema no cambia después de `git pull` | Falta `--force-recreate` |
