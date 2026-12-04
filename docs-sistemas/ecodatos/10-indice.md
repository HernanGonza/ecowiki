# ECOdatos

Plataforma de formularios y datos ambientales del Ministerio: relevamientos de campo, solicitudes, actas y perforaciones, con una web para el escritorio y una aplicación móvil. Dirección: `https://ecodatos.ecologia.misiones.gob.ar`.

## Partes

| Parte | Qué es |
| --- | --- |
| Web (`ecodatos/frontend`) | Formularios, solicitudes, mapa (Geolytic) y administración |
| Backend (`ecodatos/infra/supabase`) | Supabase auto-alojado: base PostgreSQL, autenticación, API REST, almacenamiento y funciones de borde |
| Aplicación móvil (`ecodatos-app`) | App de Expo (React Native) para completar formularios en campo |
| Servicio de correo (`infra/mailer`) | Envío de informes y avisos por SMTP |
| Tiempo real | NATS (con puente a las funciones) |

## Qué se puede hacer

- Crear y completar **formularios dinámicos**; hay formularios específicos como el Plan Provincial de Manejo del Fuego.
- Gestionar **solicitudes**: crear, listar, aprobar, rechazar y reiterar.
- Administrar **áreas, módulos, usuarios y formularios**.
- Consultar el **mapa** (Geolytic) desde la misma web.
- Subir la **APK** de la aplicación móvil desde la propia web.
- Recibir actualizaciones en vivo por NATS.

## Sistemas relacionados

La función `sso` de este backend también admite el modo de Alerta Temprana (variable `SSO_SISTEMA`). Ver [Accesos y roles](/gabinete-ministerial/s/ecodatos-accesos-y-roles).
