# Accesos y roles

## Ingreso

- **Por el ECOportal** (recomendado): ver [ECOportal · Ingreso único](/gabinete-ministerial/s/ecoportal-ingreso-unico). Quien ingresa por primera vez queda como lector.
- **Con contraseña**, como respaldo, en `/login`.

## Roles

| Rol | Qué puede |
| --- | --- |
| Lector (`general`) | Leer el contenido general, los anuncios y el estado de sistemas |
| Administrador de espacio (`admin_espacio`) | Además edita contenido, publica anuncios, gestiona sistemas y referencias de credenciales, y ve la auditoría de su espacio |
| Administrador global | Todo, incluidos espacios y usuarios |

Un usuario puede tener roles distintos en espacios distintos. Sin rol en un espacio, la API responde 404 para no revelar que existe.

| Recurso | Lector | Admin de espacio | Admin global |
| --- | --- | --- | --- |
| Páginas y secciones generales | leer | leer y editar | todo |
| Páginas y secciones restringidas | no | leer y editar | todo |
| Anuncios del espacio | leer | crear y publicar | todo |
| Referencias de credenciales | no | leer y editar | todo |
| Auditoría | no | su espacio | todo |
| Espacios y usuarios | no | no | todo |

## Alta y baja de personas

Con ingreso único el alta es automática (lector). Para dar un rol: **Administración → Usuarios y roles**, elegir espacio y rol y pulsar *Asignar*. Para quitar el acceso se **desactiva** a la persona: su sesión deja de valer en el acto y el portal deja de mostrarle la wiki.

## Auditoría

Se registran `login_sso`, `sso_rechazado` y los cambios de contenido. Nunca se guardan pases ni contraseñas.
