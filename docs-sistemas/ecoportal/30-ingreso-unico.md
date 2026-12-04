# Ingreso único: contrato para conectar un sistema

Para que un sistema nuevo tenga ingreso único con el portal, debe implementar dos rutas y verificar el pase. Los kits de `kit/php`, `kit/node` y `kit/supabase` ya lo resuelven. Un sistema que no lo necesita se carga como enlace directo y no requiere nada de esto.

## El pase

- Firma **RS256** con `kid`. Clave pública en `GET /.well-known/jwks.json` del portal.
- Datos: `iss`, `aud` (id del sistema), `sub`, `email` (minúsculas), `name`, `use` (`acceso` o `login`), `iat`, `exp` (60 s), `jti` único.
- Opcionales: `rol` (rol cargado en Personal para ese sistema, o el rol base) y `area`. Solo viajan en pases `login`.

## Verificación (orden fijo; el primer fallo corta)

1. Formato y algoritmo: solo RS256.
2. Firma contra el JWKS (caché de 1 hora).
3. `iss` igual al configurado.
4. `aud` igual al id del sistema.
5. `exp` vigente (tolerancia de 60 s; vida máxima de 120 s).
6. `use` igual al que espera la ruta.
7. `jti` no usado antes (solo en `login`).
8. Búsqueda del usuario por correo en minúsculas, activo y sin duplicados.

El motivo del rechazo se registra en el servidor y **nunca** se informa al cliente.

## Rutas que implementa cada sistema

| Ruta | Quién la llama | Respuesta |
| --- | --- | --- |
| `GET /sso/acceso` con `Authorization: Bearer <pase acceso>` | El portal, de servidor a servidor | `200 {"acceso":true,"rol":"..."}`, `200 {"acceso":false}` o `401` |
| `POST /sso/login` con `token=<pase login>` | El navegador, por un formulario autoenviado | `302` al inicio del sistema con sesión propia, o `403` con la página «sin acceso» |

Todas las respuestas llevan `Cache-Control: no-store`. El enlace «sin acceso» apunta al portal sin `?volver`, para evitar bucles.

## Dar de alta el sistema en el portal

Con ingreso único se carga por consola (la dirección de login recibe el pase, por eso no se edita desde el panel):

```bash
docker compose exec portal-api npm run sistemas:cargar -- /deploy/sistemas.produccion.json
docker compose exec portal-api npm run sistemas:listar
```

Cada elemento del JSON lleva `id`, `nombre`, `descripcion`, `icono`, `url_login`, `url_acceso`, `siempre_visible` y, si corresponde, `rol_base` o `solo_para`. En producción las direcciones deben ser `https`.
