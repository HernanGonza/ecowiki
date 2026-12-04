# Tarjetas y panel de administración

Las personas administradoras ven un botón **Administrar** en la parte superior del portal. Desde ahí agregan sistemas sin tocar la consola.

## Quién es administrador

Quienes figuren en la variable `PORTAL_ADMINS` del portal (correos separados por comas, en minúsculas). Cualquier otra persona recibe `403` en esas rutas aunque conozca la dirección.

```bash
# .env del portal
PORTAL_ADMINS=persona1@ecologia.misiones.gob.ar,persona2@ecologia.misiones.gob.ar
docker compose up -d portal-api
```

## Agregar un sistema

1. Entrar a **Administrar**.
2. Escribir solo la **dirección web o la IP**. Si falta el esquema se completa: `https://` para nombres y `http://` para IP.
3. Opcionalmente, nombre, descripción e ícono. Si no se escribe nombre, sale de la dirección.
4. **Visible solo para** (opcional): lista de correos. Vacío significa todas las personas.
5. **Agregar**. La tarjeta aparece de inmediato en la botonera.

Lo que se crea desde el panel es siempre un **enlace directo**: no emite pase ni consulta acceso. Un enlace directo admite una IP interna por `http`, porque solo es un vínculo.

## Editar, ocultar y quitar

| Acción | Enlaces directos | Sistemas con ingreso único |
| --- | --- | --- |
| Cambiar nombre, descripción, ícono y «visible solo para» | Sí | Sí |
| Cambiar la dirección | Sí | **No** |
| Ocultar (casilla «Visible») | Sí | Sí |
| Quitar | Sí | No (se oculta) |

La dirección de un sistema con ingreso único no se cambia desde el panel: ahí viaja el pase de la persona, y una dirección equivocada lo enviaría a otro sitio. Se modifica por consola con `sistemas:cargar`.

## Auditoría

Cada alta, cambio, baja y rechazo queda en el registro del servidor (`admin_alta`, `admin_cambio`, `admin_baja`, `admin_rechazado`) con el identificador de la persona y del sistema.

## Rutas de la API

Todas exigen sesión y permiso de administrador.

| Ruta | Función |
| --- | --- |
| `GET /api/admin/sistemas` | Lista todos los sistemas, también los ocultos |
| `POST /api/admin/sistemas` | Alta de un enlace directo |
| `PUT /api/admin/sistemas/:id` | Cambios parciales |
| `DELETE /api/admin/sistemas/:id` | Baja de un enlace directo |
