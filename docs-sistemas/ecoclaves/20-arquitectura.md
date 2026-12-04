# Arquitectura

## Servicios

| Servicio | Función |
| --- | --- |
| `vaultwarden` | Imagen oficial con el tema del Ministerio montado desde `branding/`. Datos en `./vw-data` |
| `caddy` | Proxy interno (`Caddyfile.interno`): sirve HTTP, porque el HTTPS lo termina el proxy central del Ministerio |

## Tema del Ministerio (`branding/`)

| Carpeta | Qué es |
| --- | --- |
| `scss/` | CSS que Vaultwarden mezcla en su hoja de estilos (mecanismo oficial; no se toca la imagen) |
| `js/tema.js` | Botón de tema claro y oscuro y franja de la pantalla de ingreso |
| `fonts/` | Oak Sans (licencia OFL) |
| `images/` | Flor del Lapacho |
| `favicon/` | Favicon, apple-touch e íconos de Android |
| `locales/es/` | Español con «caja fuerte» cambiado por «gestor de claves» y los textos que quedaron en inglés traducidos |
| `admin/` | Plantillas del panel de administración |

El `Dockerfile` carga `tema.js` en el `index.html` y fija el viewport (`width=device-width, initial-scale=1, viewport-fit=cover`) para el celular.

## Panel de administración

`/admin` responde 404 salvo desde las redes de `ADMIN_REDES` (por defecto `10.0.0.0/8 192.168.0.0/16`). Esto depende de que el proxy central informe la IP real del cliente (`option forwardfor`); hay que comprobarlo desde fuera.

## Probar en local

```bash
npm install
npm run dev      # https://localhost:5180 (aceptar el certificado de desarrollo)
```

Baja el Vaultwarden oficial desde su imagen y lo ejecuta con datos propios en `.dev/`. `npm run dev:reset` borra los datos de prueba.
