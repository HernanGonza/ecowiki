# ECOportal

Puerta única de los sistemas del Ministerio: la persona ingresa una vez con su correo y su clave de Personal y desde ahí abre cada sistema sin volver a escribir su contraseña. Dirección: `https://ecoportal.ecologia.misiones.gob.ar`.

## Qué hace

- **Ingreso único.** Verifica el correo y la clave contra la base de Personal (solo lectura) y abre una sesión del portal de 8 horas.
- **Botonera.** Muestra una tarjeta por sistema. Cada sistema con ingreso único responde si esa persona tiene acceso; si no lo tiene, la tarjeta no aparece.
- **Pase firmado.** Al tocar una tarjeta, el portal emite un pase (JWT RS256, vida de 60 segundos, de un solo uso) y lo envía por POST al sistema, que abre su propia sesión.
- **Enlaces directos.** Hay sistemas que no usan ingreso único (por ejemplo ECOclaves o el correo): su tarjeta es solo un enlace.
- **Panel Administrar.** Las personas administradoras agregan, editan, ocultan y quitan tarjetas desde el propio portal. Ver [Tarjetas y panel de administración](/gabinete-ministerial/s/ecoportal/tarjetas-y-administracion).

## Tarjetas actuales

| Tarjeta | Tipo |
| --- | --- |
| ECOwiki | Ingreso único |
| ECOsoporte | Ingreso único |
| ECOdatos | Ingreso único |
| ECOtrámites | Ingreso único |
| Alerta Temprana | Ingreso único |
| ECOclaves | Enlace directo |
| ECOcorreo y ECOcorreo Admin | Enlace directo, visibles solo para el equipo de desarrollo |

## Páginas de esta sección

- Arquitectura
- Ingreso único: contrato para conectar un sistema
- Tarjetas y panel de administración
- Despliegue y operación
