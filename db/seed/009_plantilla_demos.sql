-- Vista previa interactiva en cada página de la plantilla visual (la guía en modo ?solo= dentro de un iframe).
-- GENERADO por plantilla-eco/herramientas/generar-wiki.py: no editar a mano.
WITH act AS (
  UPDATE pages p SET contenido_md = $md$1. Descargar [plantilla-eco.zip](/eco/plantilla-eco.zip) y descomprimirlo.
2. Copiar la carpeta `plantilla-eco` al proyecto como `eco/` (en la carpeta pública o estática).
3. En el `<head>` de cada página:

```html
<link rel="icon" type="image/svg+xml" href="/eco/assets/favicon.svg">
<link rel="stylesheet" href="/eco/css/eco.css">
<link rel="stylesheet" href="/eco/vendor/tabler-icons/tabler-icons.min.css">
<link rel="stylesheet" href="/eco/vendor/sweetalert2/sweetalert2.min.css">
<script src="/eco/js/eco.js"></script>
<script src="/eco/js/eco-ui.js"></script>
```

4. Antes de cerrar `</body>` (solo si usás avisos y confirmaciones):

```html
<script src="/eco/vendor/sweetalert2/sweetalert2.all.min.js"></script>
```

Si el proyecto no está en la raíz, cambiar `/eco/` por la ruta real y definir `window.ECO_RUTA_ASSETS` con la ruta de `assets`.

> Cada sistema lleva **su propia copia** de la plantilla: no depende de que la wiki esté en línea.$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-empezar' AND p.slug = 'instalacion'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Cada componente es una función de `Eco.ui` que devuelve el HTML. Se inserta con `Eco.ui.montar`:

```js
Eco.ui.montar('#destino', Eco.ui.boton({ texto: 'Guardar', icono: 'check' }));
```

Se pueden combinar: una tarjeta dentro de una grilla, un aviso dentro de un panel, etc.

```js
Eco.ui.montar('#lista', Eco.ui.grilla([
  Eco.ui.tarjeta({ titulo: 'Soporte', texto: 'Pedidos de ayuda', href: '/soporte' }),
  Eco.ui.tarjeta({ titulo: 'Claves', texto: 'Contraseñas del equipo', href: '/claves' })
]));
```

## Comportamientos incluidos

Funcionan solos con atributos, sin escribir JavaScript:

- Pestañas `data-pestana`, ventanas `data-eco-abrir` / `data-eco-cerrar`, copiar `data-eco-copiar`.
- Mostrar u ocultar contraseña `data-eco-ver`, contador numérico `data-eco-paso`, grupos de opciones `data-eco-grupo`.
- Barra lateral colapsable `data-eco-colapsar` (recuerda la elección).
- Avisos y confirmaciones: `Eco.toast`, `Eco.confirmar`, `Eco.confirmarBorrado`, `Eco.pedirTexto`, `Eco.alerta`. No usar `alert()` ni `confirm()`.
- Pantalla de carga: `Eco.cargando.mostrar()` y `.ocultar()` (la flor que respira).
- Tema: `Eco.tema.alternar()`, `Eco.tema.set('dark')`.

Con **Mantine**, usar `ejemplos-react/brandTheme.js` del zip. Con **Tailwind/shadcn**, los nombres de `tokens.css` son los mismos.$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-empezar' AND p.slug = 'usar'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Pegalo al empezar una tarea de interfaz, o dejá el bloque corto en el `CLAUDE.md` del proyecto (ver `CLAUDE_ECO.md`).

## Para aplicar la plantilla a un proyecto existente

```
Quiero que la interfaz de este proyecto quede idéntica a los demás sistemas del Ministerio de Ecología de Misiones.
Solo estilos: no cambies funcionalidades, rutas, datos ni lógica.

1. Copiá la carpeta plantilla-eco/ al proyecto como eco/ (en la carpeta pública o estática) y leé eco/GUIA_DE_ESTILO.md y eco/index.html.
2. Importá eco/css/eco.css, eco/vendor/tabler-icons/tabler-icons.min.css y eco/vendor/sweetalert2/sweetalert2.min.css, y cargá eco/js/eco.js y eco/js/eco-ui.js (y sweetalert2.all.min.js si hay avisos).
3. Reemplazá los estilos existentes por las clases eco-* y las variables de eco/css/tokens.css. No dejes colores sueltos: todo con var(--…).
4. Usá el logo (flor + nombre con ECO en verde), cabecera, tarjetas, botones en píldora, campos, tablas, modal/cajón y pie del ejemplo.
5. Pantalla de ingreso (dos mitades: panel verde con la flor animada y frase corta + formulario): Eco.ui.pantallaIngreso({ sistema, titulo: "Frase con *palabra* rosa", texto }) o copiala de eco/ejemplo/ingreso.html. Carga: la flor que respira (Eco.cargando). Avisos: Eco.toast / Eco.confirmar; nada de alert() ni confirm().
6. Textos en minúscula normal y voseo. Íconos solo de Tabler.
7. Probá en modo claro y oscuro. Compará con eco/index.html. Al terminar, listá qué pantallas tocaste y qué quedó sin migrar.
```

## Para un sistema nuevo

```
Armá [descripción del sistema]. Tiene que usar la plantilla ECO (carpeta eco/): leé eco/GUIA_DE_ESTILO.md y partí de eco/ejemplo/.
Nombre del sistema: ECO[nombre]. Todo con clases eco-* y variables de tokens.css; sin colores sueltos, sin frameworks de estilos adicionales.
Incluí ingreso, cabecera con tema y cierre de sesión, pie con patrón, y avisos con Eco.toast/Eco.confirmar.
```

## Lista de control (para que la IA se revise antes de terminar)
- [ ] No hay colores hexadecimales ni nombres de color fuera de `tokens.css`.
- [ ] Botones y buscadores en píldora; tarjetas con radio grande y barra amarilla en hover.
- [ ] Títulos, botones y avisos sin mayúsculas sostenidas; textos en voseo.
- [ ] Logo: flor sin modificar + `ECO` verde. Firma de Misiones solo en el pie, sobre placa clara.
- [ ] Cero `alert()`, `confirm()`, `prompt()`. Borrado con `Eco.confirmarBorrado`.
- [ ] Loader = flor que respira; listas con esqueleto.
- [ ] Se ve bien en claro y oscuro, y en pantallas chicas.
- [ ] Ninguna funcionalidad cambió.

## Bloque corto para el CLAUDE.md del proyecto

Pegarlo en el `CLAUDE.md` del repositorio para que Claude Code lo tenga siempre presente:

```md
<!-- Pegar este bloque en el CLAUDE.md (o AGENTS.md) de cada proyecto que use la plantilla ECO. -->

## Estilos (obligatorio)
La interfaz usa la plantilla ECO del Ministerio, en `eco/` (viene de `plantilla-eco`). Antes de crear o modificar cualquier pantalla, leé `eco/GUIA_DE_ESTILO.md` y mirá `eco/index.html`.
- Solo clases `eco-*` y variables de `eco/css/tokens.css`. Sin colores sueltos ni estilos propios que dupliquen un componente.
- Botones y buscadores en píldora; nada en mayúsculas; voseo ("Ingresá", "Guardá"); íconos solo Tabler.
- Avisos con `Eco.toast` / `Eco.confirmar` / `Eco.confirmarBorrado`; nunca `alert()` ni `confirm()`.
- Carga con la flor que respira (`Eco.cargando`). Logo: flor sin modificar + `ECO` verde + nombre.
- Todo se ve bien en modo claro y oscuro. No se edita `eco/`: si falta algo, se agrega en la plantilla y se copia a todos.
```$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-empezar' AND p.slug = 'ia'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$La biblioteca se mantiene en un solo lugar para que lo que se ve y el código que se copia nunca difieran.

1. Escribir la función en `js/eco-ui.js` (`ui.nombre = function (o) { … return '<div class="eco-…">…</div>'; }`).
2. Los estilos van en `css/componentes.css`, con prefijo `eco-` y usando solo variables de `tokens.css`.
3. Agregarla a `herramientas/generar-docs.py` con `c(id, icono, titulo, descripción, expresión JS, funciones, nota)` y sumarla a un grupo en `GRUPOS`.
4. Regenerar la guía y las páginas de la wiki:

```bash
python3 herramientas/generar-docs.py
python3 herramientas/capturas.py        # capturas en claro y oscuro
python3 herramientas/generar-wiki.py    # genera el seed de la wiki
```

5. Revisarla en modo claro y oscuro, y volver a generar el zip.

Antes de crear algo nuevo, buscar si ya existe un componente que sirva. Si un sistema necesita una variante, se agrega como opción del componente, no como copia.$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-empezar' AND p.slug = 'agregar-componente'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$El manual completo está incluido en el kit: [abrir el PDF](/eco/brandbook/brandbook-2024.pdf) (30 páginas). Lo que más se usa al diseñar una pantalla:

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=marca&h=160)

## Colores de marca

En código **nunca se escriben estos hexadecimales**: se usan las variables semánticas de `css/tokens.css`, que ya cambian solas en modo oscuro (ver *Colores y tema*).

## Con la flor y la marca NO se puede

- Cambiar su color, ni el del fondo o del contenedor.
- Agregarle contorno o recuadro.
- Estirarla o expandirla (horizontal ni vertical).
- Rotarla o espejarla.
- Reestructurar la composición ni usar letras sueltas.
- Usar versiones o símbolos de reemplazo.

## En los sistemas

- Flor oficial (`assets/flor.svg`) siempre sin modificar, a la izquierda del nombre.
- Nombre del sistema en Oak Sans: **ECO** en verde y el resto en el color del texto.
- La firma de Misiones solo en el pie, sobre placa clara.
- Patrón de flores de fondo en el ingreso y el pie, con degradé.
- Respetar el área de seguridad alrededor del logo.

Páginas del Brandbook de referencia: p. 6 (marca gráfica y verde institucional), p. 8 (el rosado de la flor del Lapacho), p. 14 (usos no permitidos), p. 15 (instancias de la marca, contracción ECO).$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-fundamentos' AND p.slug = 'marca'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Todos los colores son variables CSS (`css/tokens.css`) y hay un juego para cada tema. En el código se usa siempre `var(--…)`, nunca un color suelto: así los dos temas funcionan sin trabajo extra.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=colores&h=160)

| Variable | Para qué | Claro | Oscuro |
|---|---|---|---|
| `--background` | Fondo de la página | `#f5f3ef` | `#0d1611` |
| `--foreground` | Texto | `#1c2a22` | `#e9efe9` |
| `--card` | Tarjetas y paneles | `#ffffff` | `#141f18` |
| `--primary` | Botón principal, enlaces, foco | `#3e6c51` | `#86b99a` |
| `--secondary` | Botón secundario, fondos suaves | `#e6ebe0` | `#1b2a21` |
| `--muted` | Fondos apagados | `#ece9e2` | `#18251d` |
| `--muted-foreground` | Texto secundario | `#5d6a62` | `#96a79b` |
| `--accent` | Acento rosado suave | `#fbe3ea` | `#3a1827` |
| `--border` | Bordes | `#dedad0` | `#243329` |
| `--destructive` | Peligro y errores | `#c0392b` | `#ef7a6d` |
| `--success` | Éxito | `#2e7d4f` | `#6fcf97` |
| `--warning` | Advertencia | `#b7791f` | `#e6b450` |

Además hay variables de marca (`--verde-900`, `--verde-700`, `--oliva`, `--verde-200`, `--beige`, `--rosa`, `--rosa-fuerte`, `--amarillo`) para usos puntuales como el patrón de flores.

## Cómo se cambia el tema

El tema se aplica con el atributo `data-theme="light|dark"` en `<html>` (o en cualquier contenedor, para una vista previa).

- **Interruptor:** `Eco.ui.botonTema()` o `Eco.ui.selectorTema()` (Claro / Oscuro / Sistema).
- **Por código:** `Eco.tema.set('dark')`, `Eco.tema.alternar()`, `Eco.tema.actual()`.
- La elección se guarda en el navegador (`eco-tema`) y por defecto sigue al sistema operativo.
- Con Mantine, el mismo esquema se activa con `data-mantine-color-scheme`.

Reglas de uso: verde para lo accionable, rosa como acento, amarillo solo en la barra de las tarjetas. El semáforo (verde/ámbar/rojo) solo para estados.$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-fundamentos' AND p.slug = 'tema'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$La tipografía institucional es **Oak Sans** (Light, Regular, Semibold, Bold e Italic), incluida en `fonts/` y declarada en `css/base.css`. Se usa con `font-family: var(--fuente)`.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=tipografia&h=160)

- Títulos en peso 700; cuerpo en 400.
- Nada en mayúsculas sostenidas, salvo encabezados de tabla y etiquetas pequeñas.
- Textos en **voseo** ("Ingresá", "Elegí", "Probá").
- Las pantallas de ingreso y los encabezados usan tracking ajustado (`letter-spacing` negativo) en títulos grandes.$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-fundamentos' AND p.slug = 'tipografia'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$- **Botones, buscadores y etiquetas:** siempre en píldora (`--radius-pildora`).
- **Tarjetas:** radio `--radius-tarjeta` (1,6 rem) y sin sombra en reposo; al pasar el mouse se levantan con `--sombra-tarjeta` y aparece la barra amarilla.
- **Campos y paneles chicos:** radio `--radius` (0,9 rem).
- **Foco visible** en todo lo accionable (anillo verde) y cursor de manito.
- Las tarjetas de una misma grilla tienen todas el mismo tamaño.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=formas&h=160)

## Estructura de pantallas

- **Ingreso:** dos columnas (panel verde + formulario), sin pie.
- **Pantallas internas:** cabecera fija, contenido y pie con patrón de flores.
- **Inicio:** grilla de tarjetas.
- **Detalles:** en cajón lateral.

## Avisos y carga

- Nunca `alert()`. `Eco.toast` para resultados, confirmación para lo que no se deshace, y el borrado siempre con botón rojo (`Eco.confirmarBorrado`).
- Carga: la flor que respira, con un mínimo de 900 ms; esqueletos en listas.
- Si se entra desde ECOportal, la flor reemplaza al ingreso mientras se arma la sesión.$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-fundamentos' AND p.slug = 'formas'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Se usan los íconos de **Tabler Icons** (versión de contorno), incluidos en el kit en `vendor/tabler-icons`. Se escriben como `<i class="ti ti-nombre"></i>` y en los componentes basta con el nombre: `icono: 'check'`.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=iconos&h=160)

Algunos de los más usados: `ti-home`, `ti-user`, `ti-users`, `ti-user-edit`, `ti-login`, `ti-logout`, `ti-settings`, `ti-search`, `ti-plus`, `ti-pencil`, `ti-trash`, `ti-eye`, `ti-download`, `ti-upload`, `ti-check`, `ti-x`, `ti-alert-circle`, `ti-info-circle`, `ti-bell`, `ti-calendar`, `ti-clock`, `ti-map-2`, `ti-map-pin`, `ti-file-text`, `ti-folder`, `ti-table`, `ti-chart-bar`, `ti-link`, `ti-mail`, `ti-lock`, `ti-key`, `ti-refresh`, `ti-filter`, `ti-dots-vertical`, `ti-chevron-right`, `ti-arrow-left`, `ti-sun`, `ti-moon`, `ti-flower`, `ti-leaf`, `ti-tree`, `ti-droplet`, `ti-building`, `ti-shield-check`.

El catálogo completo está en [tabler.io/icons](https://tabler.io/icons). Solo existen las variantes de contorno: no hay `-filled`. En la guía interactiva, al hacer clic en un ícono se copia su clase.$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-fundamentos' AND p.slug = 'iconos'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$La flor del Lapacho (sin modificar) + el nombre. **ECO** va en verde y el resto en el color del texto. La variante compacta deja solo la flor en pantallas chicas.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=logo&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.logo({ nombre: 'datos' }),
    Eco.ui.logo({ nombre: 'wiki', tamano: 'grande' }),
    Eco.ui.logo({ nombre: 'claves', tamano: 'compacto' })
  ]
);
```

## Funciones

- `Eco.ui.logo({ nombre, tamano: 'grande'|'compacto', href })`

## Capturas

**Tema claro**

![Logo del sistema, tema claro](/eco/docs/capturas/logo-claro.png)

**Tema oscuro**

![Logo del sistema, tema oscuro](/eco/docs/capturas/logo-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-marca-y-base' AND p.slug = 'logo'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$La flor que respira: es el único indicador de carga de sesión o de pantalla. Tiene un mínimo de 900 ms para que no parpadee. Para listas y tablas se usan esqueletos.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=loader&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.cargando({ texto: 'Cargando…' }),
    Eco.ui.esqueleto({ ancho: '60%' }),
    Eco.ui.esqueleto(),
    Eco.ui.esqueleto({ ancho: '80%' }),
    Eco.ui.boton({ texto: 'Probar loader de pantalla', variante: 'borde',
      onclick: "Eco.cargando.mostrar('Cargando…'); setTimeout(Eco.cargando.ocultar, 1800)" })
  ]
);
```

## Funciones

- `Eco.ui.cargando()`
- `Eco.ui.esqueleto()`
- `Eco.cargando.mostrar(texto)`
- `Eco.cargando.ocultar()`

> Para el loader de pantalla definí antes `window.ECO_RUTA_ASSETS = '/eco/assets'` (es la ruta por defecto).

## Capturas

**Tema claro**

![Loader, tema claro](/eco/docs/capturas/loader-claro.png)

**Tema oscuro**

![Loader, tema oscuro](/eco/docs/capturas/loader-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-marca-y-base' AND p.slug = 'loader'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Dos formas de cambiar el tema, ya conectadas. Se acuerda de la elección y, si nunca se eligió, sigue la configuración del sistema operativo. Probalos: cambian toda la página.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=tema&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.botonTema(),       // botón con ícono: alterna y cambia luna/sol solo
    Eco.ui.selectorTema()     // Claro / Oscuro / Sistema
  ]
);
```

## Funciones

- `Eco.ui.botonTema()`
- `Eco.ui.selectorTema()`
- `Eco.tema.alternar()`
- `Eco.tema.set()`
- `Eco.tema.actual()`

> Por código: `Eco.tema.alternar()`, `Eco.tema.set('dark' | 'light' | 'auto')`, `Eco.tema.actual()`. Para fijar el tema de una zona sola, ponerle `data-theme="dark"` a su contenedor.

## Capturas

**Tema claro**

![Interruptor de tema (claro / oscuro), tema claro](/eco/docs/capturas/tema-claro.png)

**Tema oscuro**

![Interruptor de tema (claro / oscuro), tema oscuro](/eco/docs/capturas/tema-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-marca-y-base' AND p.slug = 'tema'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$La pantalla completa que usa todo el ecosistema: a la izquierda el panel verde con el patrón de flores, la flor que entra flotando, una frase corta (la palabra entre *asteriscos* sale en rosa) y una línea que explica el sistema; a la derecha el logo, el formulario y el interruptor de tema. Sin pie de página. En pantallas chicas el panel verde se oculta. En una página real va sola, sin `incrustado`.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=ingreso&h=600)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.pantallaIngreso({
    incrustado: true,
    sistema: 'sistema',
    etiqueta: 'Ecología Misiones · ECOsistema',
    titulo: 'Una frase corta sobre el *sistema*.',
    texto: 'Una línea que explique para qué sirve.',
    subtitulo: 'Con tu cuenta del sistema.',
    boton: 'Ingresar'
  })
);
```

## Funciones

- `Eco.ui.pantallaIngreso({ sistema, etiqueta, titulo, texto, tituloForm, subtitulo, campos, boton, extra, accion, onIngresar, incrustado })`

> Para una página de ingreso real: `<body><div id="app"></div>` y `Eco.ui.montar('#app', Eco.ui.pantallaIngreso({...}))`, sin `incrustado` (ocupa toda la pantalla). Ejemplo completo en Pantallas → Ingreso.

## Capturas

**Tema claro**

![Pantalla de ingreso, tema claro](/eco/docs/capturas/ingreso-claro.png)

**Tema oscuro**

![Pantalla de ingreso, tema oscuro](/eco/docs/capturas/ingreso-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-pantallas' AND p.slug = 'ingreso'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Estructura de cualquier pantalla interna: cabecera fija con el interruptor de tema y el usuario, título, grilla de tarjetas y pie con patrón de flores.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=p-inicio&h=660)

## Cómo se arma

La página completa está en `ejemplo/inicio.html` del kit, lista para copiar. Combina estos componentes: *Cabecera*, *Tarjetas* (con `Eco.ui.grilla`) y *Pie de página*.

```js
Eco.ui.montar('#app', [
  Eco.ui.cabecera({ sistema: 'sistema', usuario: 'Nombre Apellido', rol: 'administrador' }),
  '<main class="eco-contenedor">',
  Eco.ui.encabezado({ titulo: 'Inicio', texto: 'Elegí con qué querés trabajar.' }),
  Eco.ui.grilla([
    Eco.ui.tarjeta({ icono: 'users', titulo: 'Usuarios', texto: 'Control de accesos y perfiles.', href: '/usuarios' }),
    Eco.ui.tarjeta({ icono: 'map-2', titulo: 'Visor de mapas', texto: 'Datos georreferenciados.', href: '/mapas' })
  ]),
  '</main>',
  Eco.ui.pie({ sistema: 'sistema' })
]);
```$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-pantallas' AND p.slug = 'pantalla-inicio'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Elementos de texto en línea y en bloque con el estilo del Ministerio.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=texto&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    '<p style="margin:0">Más info en ' + Eco.ui.enlace({ texto: 'la wiki', href: '#' }) + ' y en ' + Eco.ui.enlace({ texto: 'el sitio externo', externo: true }) + '. Usá ' + Eco.ui.codigo('npm run build') + ' o presioná ' + Eco.ui.tecla('Ctrl') + ' + ' + Eco.ui.tecla('K') + '. Esto está ' + Eco.ui.resaltado('resaltado') + '.</p>',
    Eco.ui.cita({ texto: 'Cuidar el monte es cuidar la casa de todos.', autor: 'Ministerio de Ecología' }),
    Eco.ui.codigoBloque("docker compose up -d --build\ndocker compose logs -f api"),
    Eco.ui.separador('o continuá con'),
    Eco.ui.separador(),
    Eco.ui.copiar({ valor: 'https://ecologia.misiones.gob.ar', texto: 'Copiar enlace' })
  ]
);
```

## Funciones

- `Eco.ui.enlace()`
- `Eco.ui.codigo()`
- `Eco.ui.codigoBloque()`
- `Eco.ui.tecla()`
- `Eco.ui.resaltado()`
- `Eco.ui.cita()`
- `Eco.ui.separador(texto?)`
- `Eco.ui.copiar({ valor, texto })`

## Capturas

**Tema claro**

![Texto: enlace, código, tecla, resaltado y cita, tema claro](/eco/docs/capturas/texto-claro.png)

**Tema oscuro**

![Texto: enlace, código, tecla, resaltado y cita, tema oscuro](/eco/docs/capturas/texto-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-texto' AND p.slug = 'texto'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Recorta un texto largo y lo expande con un botón.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=spoiler&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.spoiler({ contenido: '<p style="margin:0">El Ministerio de Ecología y Recursos Naturales Renovables de Misiones trabaja en la conservación de la selva paranaense, el ordenamiento territorial, el control ambiental y la educación ambiental. Cada sistema del Ministerio comparte el mismo ingreso, la misma marca y la misma forma de trabajar, para que las personas y los equipos encuentren todo en un solo lugar.</p>' })
);
```

## Funciones

- `Eco.ui.spoiler({ contenido })`

## Capturas

**Tema claro**

![Ver más (spoiler), tema claro](/eco/docs/capturas/spoiler-claro.png)

**Tema oscuro**

![Ver más (spoiler), tema oscuro](/eco/docs/capturas/spoiler-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-texto' AND p.slug = 'spoiler'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Siempre en píldora. El principal (verde) es uno por pantalla; el resto, secundarios o de borde. El rojo es solo para acciones destructivas.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=botones&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.boton({ texto: 'Primario' }),
    Eco.ui.boton({ texto: 'Secundario', variante: 'secundario' }),
    Eco.ui.boton({ texto: 'Borde', variante: 'borde' }),
    Eco.ui.boton({ texto: 'Eliminar', variante: 'peligro', icono: 'trash' }),
    Eco.ui.boton({ texto: 'Deshabilitado', deshabilitado: true }),
    Eco.ui.boton({ texto: 'Chico', tamano: 'chico' }),
    Eco.ui.boton({ icono: 'pencil', soloIcono: true, variante: 'borde', etiqueta: 'Editar' }),
    Eco.ui.boton({ texto: 'Ocupa todo el ancho', bloque: true })
  ]
);
```

## Funciones

- `Eco.ui.boton({ texto, icono, variante: 'secundario'|'borde'|'peligro', tamano: 'chico', soloIcono, bloque, deshabilitado, onclick, ayuda })`

## Capturas

**Tema claro**

![Botones, tema claro](/eco/docs/capturas/botones-claro.png)

**Tema oscuro**

![Botones, tema oscuro](/eco/docs/capturas/botones-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-formularios' AND p.slug = 'botones'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Etiqueta arriba, ayuda o error abajo. El campo en píldora es para buscadores y para el ingreso. El foco se marca con un anillo verde.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=campos&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.campo({ etiqueta: 'Correo electrónico', tipo: 'email', placeholder: 'nombre@misiones.gob.ar' }),
    Eco.ui.campo({ etiqueta: 'Buscar', pildora: true, placeholder: 'Buscar…' }),
    Eco.ui.campo({ etiqueta: 'Con ayuda', ayuda: 'Mínimo 8 caracteres.' }),
    Eco.ui.campo({ etiqueta: 'Con error', valor: 'dato inválido', error: 'Revisá este campo' }),
    Eco.ui.campo({ etiqueta: 'Deshabilitado', valor: 'No editable', deshabilitado: true }),
    Eco.ui.areaTexto({ etiqueta: 'Observaciones', placeholder: 'Escribí acá…' })
  ]
);
```

## Funciones

- `Eco.ui.campo({ etiqueta, tipo, placeholder, valor, nombre, ayuda, error, pildora, deshabilitado })`
- `Eco.ui.areaTexto({ etiqueta, filas, placeholder })`

## Capturas

**Tema claro**

![Campos de texto, tema claro](/eco/docs/capturas/campos-claro.png)

**Tema oscuro**

![Campos de texto, tema oscuro](/eco/docs/capturas/campos-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-formularios' AND p.slug = 'campos'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Buscador con ícono, contraseña con ojo para mostrarla, selector numérico con + y −, y deslizador. Para fechas y horas usá el campo normal con `tipo: 'date'`, `'time'` o `'datetime-local'`.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=campos-avanzados&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.campoIcono({ etiqueta: 'Buscar usuario', icono: 'search', placeholder: 'Nombre o correo' }),
    Eco.ui.campoContrasena({ etiqueta: 'Contraseña' }),
    Eco.ui.campoNumero({ etiqueta: 'Cantidad', valor: 2, min: 0, max: 10 }),
    Eco.ui.rango({ etiqueta: 'Prioridad', valor: 40 }),
    Eco.ui.campo({ etiqueta: 'Fecha', tipo: 'date' }),
    Eco.ui.campo({ etiqueta: 'Hora', tipo: 'time' })
  ]
);
```

## Funciones

- `Eco.ui.campoIcono()`
- `Eco.ui.campoContrasena()`
- `Eco.ui.campoNumero()`
- `Eco.ui.rango()`
- `Eco.ui.campo({ tipo: 'date'|'time'|'datetime-local' })`

## Capturas

**Tema claro**

![Campos con ícono, contraseña, número y rango, tema claro](/eco/docs/capturas/campos-avanzados-claro.png)

**Tema oscuro**

![Campos con ícono, contraseña, número y rango, tema oscuro](/eco/docs/capturas/campos-avanzados-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-formularios' AND p.slug = 'campos-avanzados'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Para elegir una opción entre varias.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=select&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.select({ etiqueta: 'Área', opciones: ['Fauna', 'Flora', 'Impacto ambiental'], valor: 'Fauna' })
);
```

## Funciones

- `Eco.ui.select({ etiqueta, opciones: ['a','b'] | [{valor, texto}], valor, nombre })`

## Capturas

**Tema claro**

![Lista desplegable, tema claro](/eco/docs/capturas/select-claro.png)

**Tema oscuro**

![Lista desplegable, tema oscuro](/eco/docs/capturas/select-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-formularios' AND p.slug = 'select'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Casilla para marcar varias, opción para elegir una, interruptor para activar o desactivar.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=opciones&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.casilla({ texto: 'Recibir avisos por correo', marcada: true }),
    Eco.ui.casilla({ texto: 'Solo lectura' }),
    Eco.ui.casilla({ texto: 'Editor', tipo: 'radio', nombre: 'rol', marcada: true }),
    Eco.ui.casilla({ texto: 'Lectura', tipo: 'radio', nombre: 'rol' }),
    Eco.ui.interruptor({ texto: 'Cuenta activa', marcado: true })
  ]
);
```

## Funciones

- `Eco.ui.casilla({ texto, tipo: 'checkbox'|'radio', nombre, marcada })`
- `Eco.ui.interruptor({ texto, marcado })`

## Capturas

**Tema claro**

![Casillas, opciones e interruptor, tema claro](/eco/docs/capturas/opciones-claro.png)

**Tema oscuro**

![Casillas, opciones e interruptor, tema oscuro](/eco/docs/capturas/opciones-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-formularios' AND p.slug = 'opciones'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Para elegir una opción entre pocas (vista, período, modo). El grupo de botones junta acciones relacionadas. El control avisa con el evento `eco-cambio`.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=segmentos&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.segmentos({ activo: 'lista', opciones: [
      { valor: 'lista', texto: 'Lista', icono: 'list' },
      { valor: 'tablero', texto: 'Tablero', icono: 'layout-kanban' },
      { valor: 'mapa', texto: 'Mapa', icono: 'map-2' } ] }),
    Eco.ui.grupoBotones([
      Eco.ui.boton({ texto: 'Día', variante: 'borde' }),
      Eco.ui.boton({ texto: 'Semana', variante: 'borde' }),
      Eco.ui.boton({ texto: 'Mes' }) ])
  ]
);
```

## Funciones

- `Eco.ui.segmentos({ opciones, activo })`
- `Eco.ui.grupoBotones([botones])`

## Capturas

**Tema claro**

![Control segmentado y grupo de botones, tema claro](/eco/docs/capturas/segmentos-claro.png)

**Tema oscuro**

![Control segmentado y grupo de botones, tema oscuro](/eco/docs/capturas/segmentos-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-formularios' AND p.slug = 'segmentos'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Zona para hacer clic o arrastrar archivos; la lista de elegidos aparece sola. Los archivos están en `input.files` dentro de la zona.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=archivos&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.zonaArchivos({ titulo: 'Arrastrá los adjuntos acá', ayuda: 'PDF, JPG o PNG · hasta 10 MB', multiple: true })
);
```

## Funciones

- `Eco.ui.zonaArchivos({ titulo, ayuda, multiple, acepta })`

## Capturas

**Tema claro**

![Subir archivos, tema claro](/eco/docs/capturas/archivos-claro.png)

**Tema oscuro**

![Subir archivos, tema oscuro](/eco/docs/capturas/archivos-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-formularios' AND p.slug = 'archivos'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Para estados, roles y conteos. Verde y gris son neutras; las de color solo se usan para estados (semáforo).

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=badges&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.badge({ texto: 'Verde' }),
    Eco.ui.badge({ texto: 'Gris', variante: 'gris' }),
    Eco.ui.badge({ texto: 'Solo lectura', variante: 'borde' }),
    Eco.ui.badge({ texto: 'Aprobada', variante: 'exito', icono: 'check' }),
    Eco.ui.badge({ texto: 'Pendiente', variante: 'aviso' }),
    Eco.ui.badge({ texto: 'Rechazada', variante: 'peligro' })
  ]
);
```

## Funciones

- `Eco.ui.badge({ texto, variante: 'gris'|'borde'|'exito'|'aviso'|'peligro', icono })`

## Capturas

**Tema claro**

![Etiquetas, tema claro](/eco/docs/capturas/badges-claro.png)

**Tema oscuro**

![Etiquetas, tema oscuro](/eco/docs/capturas/badges-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-etiquetas-e-indicadores' AND p.slug = 'badges'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Etiquetas que se pueden quitar (filtros activos, destinatarios, categorías). El botón x las elimina solas y avisan con el evento `eco-quitar`. Con `quitable: false` sirven como filtros.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=chips&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.chip({ texto: 'Fauna' }),
    Eco.ui.chip({ texto: 'Flora' }),
    Eco.ui.chip({ texto: 'Impacto ambiental', icono: 'leaf' }),
    Eco.ui.chip({ texto: 'Todos', quitable: false, activo: true }),
    Eco.ui.chip({ texto: 'Pendientes', quitable: false })
  ]
);
```

## Funciones

- `Eco.ui.chip({ texto, icono, quitable, activo })`

## Capturas

**Tema claro**

![Chips, tema claro](/eco/docs/capturas/chips-claro.png)

**Tema oscuro**

![Chips, tema oscuro](/eco/docs/capturas/chips-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-etiquetas-e-indicadores' AND p.slug = 'chips'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Punto de color para estado (con pulso para "en vivo"), número sobre un ícono para notificaciones, estrellas y anillo de progreso.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=indicadores&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.punto({ tipo: 'exito', pulso: true, texto: 'En línea' }),
    Eco.ui.punto({ tipo: 'aviso', texto: 'Pendiente' }),
    Eco.ui.punto({ tipo: 'peligro', texto: 'Caído' }),
    Eco.ui.indicador({ valor: 3, contenido: Eco.ui.boton({ icono: 'bell', soloIcono: true, variante: 'borde', etiqueta: 'Notificaciones' }) }),
    Eco.ui.estrellas(4),
    Eco.ui.anillo(65)
  ]
);
```

## Funciones

- `Eco.ui.punto({ tipo, pulso, texto })`
- `Eco.ui.indicador({ valor, contenido })`
- `Eco.ui.estrellas(valor, total)`
- `Eco.ui.anillo(0-100)`

## Capturas

**Tema claro**

![Punto de estado, indicador y calificación, tema claro](/eco/docs/capturas/indicadores-claro.png)

**Tema oscuro**

![Punto de estado, indicador y calificación, tema oscuro](/eco/docs/capturas/indicadores-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-etiquetas-e-indicadores' AND p.slug = 'indicadores'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Con color de semáforo según el estado (por ejemplo, el tiempo de respuesta de un pedido) y versión gruesa.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=progreso&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.progreso(30, { tipo: 'exito' }),
    Eco.ui.progreso(70, { tipo: 'aviso' }),
    Eco.ui.progreso(95, { tipo: 'peligro', grueso: true })
  ]
);
```

## Funciones

- `Eco.ui.progreso(valor, { tipo: 'exito'|'aviso'|'peligro', grueso })`

## Capturas

**Tema claro**

![Barras de progreso y SLA, tema claro](/eco/docs/capturas/progreso-claro.png)

**Tema oscuro**

![Barras de progreso y SLA, tema oscuro](/eco/docs/capturas/progreso-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-etiquetas-e-indicadores' AND p.slug = 'progreso'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$La tarjeta del portal. Al pasar el mouse sube 2 px, el borde se vuelve verde y aparece la barra amarilla. Con `href` es un enlace completo; con `acciones` tiene botones propios. La gris es para lo no disponible.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=tarjetas&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.grilla([
    Eco.ui.tarjeta({ titulo: 'ECOwiki', texto: 'Documentación y procedimientos del Ministerio.',
                     icono: 'book-2', href: '#', insignias: ['3 formularios'] }),
    Eco.ui.tarjeta({ titulo: 'Con acciones', texto: 'Botones propios dentro de la tarjeta.', icono: 'map-2',
                     acciones: [ Eco.ui.boton({ texto: 'Abrir', tamano: 'chico' }),
                                 Eco.ui.boton({ texto: 'Detalle', tamano: 'chico', variante: 'borde' }) ] }),
    Eco.ui.tarjeta({ titulo: 'No disponible', texto: 'Tarjeta deshabilitada.', icono: 'lock', gris: true })
  ])
);
```

## Funciones

- `Eco.ui.tarjeta({ titulo, texto, icono, href, insignias, acciones, gris })`
- `Eco.ui.grilla([tarjetas])`

## Capturas

**Tema claro**

![Tarjetas, tema claro](/eco/docs/capturas/tarjetas-claro.png)

**Tema oscuro**

![Tarjetas, tema oscuro](/eco/docs/capturas/tarjetas-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-contenido' AND p.slug = 'tarjetas'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$El panel agrupa secciones de formularios o estadísticas. El dato destacado muestra una cifra.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=panel&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.panel({ titulo: 'Geoposicionamiento', contenido: '<p style="margin:0;color:var(--muted-foreground)">Contenido del panel.</p>' }),
    Eco.ui.dato({ titulo: 'Registros', valor: '1.284', detalle: '+12 esta semana' }),
    Eco.ui.dato({ titulo: 'Usuarios activos', valor: '48' })
  ]
);
```

## Funciones

- `Eco.ui.panel({ titulo, contenido })`
- `Eco.ui.dato({ titulo, valor, detalle })`

## Capturas

**Tema claro**

![Panel y dato destacado, tema claro](/eco/docs/capturas/panel-claro.png)

**Tema oscuro**

![Panel y dato destacado, tema oscuro](/eco/docs/capturas/panel-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-contenido' AND p.slug = 'panel'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Pares etiqueta / valor para el detalle de un registro, y burbujas de conversación (con nota interna).

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=ficha&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.ficha([
      ['Estado', Eco.ui.badge({ texto: 'En curso', variante: 'aviso' })],
      ['Solicitante', 'Ana Pérez'],
      ['Área', 'Fauna'],
      ['Creado', '02/12/2026']
    ]),
    Eco.ui.chat([
      { texto: 'Hola, no puedo entrar al sistema.', autor: 'Ana', hora: '09:10' },
      { texto: 'Ya te reinicié la contraseña, probá de nuevo.', autor: 'Soporte', hora: '09:25', propio: true },
      { texto: 'Nota interna: verificar el acceso por el portal.', autor: 'Soporte', hora: '09:26', nota: true }
    ])
  ]
);
```

## Funciones

- `Eco.ui.ficha([[etiqueta, valor]])`
- `Eco.ui.chat([{ texto, autor, hora, propio, nota }])`

## Capturas

**Tema claro**

![Ficha de datos y mensajes, tema claro](/eco/docs/capturas/ficha-claro.png)

**Tema oscuro**

![Ficha de datos y mensajes, tema oscuro](/eco/docs/capturas/ficha-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-contenido' AND p.slug = 'ficha'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Encabezado fijo con texto chico en mayúsculas (único lugar donde se usan), filas con cebra suave y resaltado al pasar el mouse. Las celdas aceptan HTML (por ejemplo, etiquetas). Sin filas muestra el estado vacío.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=tabla&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.tabla({
      columnas: ['Estado', 'Usuario', 'Rol solicitado', 'Fecha'],
      filas: [
        [Eco.ui.badge({ texto: 'Pendiente', variante: 'aviso' }), 'Ana Pérez',   Eco.ui.badge({ texto: 'Editor' }),                  '02/12/2026'],
        [Eco.ui.badge({ texto: 'Aprobada', variante: 'exito' }),  'Luis Gómez',  Eco.ui.badge({ texto: 'Lectura', variante: 'gris' }), '01/12/2026'],
        [Eco.ui.badge({ texto: 'Rechazada', variante: 'peligro' }), 'Marta Silva', Eco.ui.badge({ texto: 'Editor' }),                  '30/11/2026']
      ],
      seleccionada: 1
    }),
    Eco.ui.tabla({ vacio: 'Sin registros' })
  ]
);
```

## Funciones

- `Eco.ui.tabla({ columnas, filas, seleccionada, vacio })`

## Capturas

**Tema claro**

![Tabla, tema claro](/eco/docs/capturas/tabla-claro.png)

**Tema oscuro**

![Tabla, tema oscuro](/eco/docs/capturas/tabla-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-contenido' AND p.slug = 'tabla'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Para el historial de un pedido o registro: quién hizo qué y cuándo.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=linea&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.linea([
    { titulo: 'Pedido creado', fecha: '01/12/2026 09:10', texto: 'Por Ana Pérez.', icono: 'plus' },
    { titulo: 'Asignado a Soporte', fecha: '01/12/2026 09:40', icono: 'user-check' },
    { titulo: 'Resuelto', fecha: '02/12/2026 11:05', texto: 'Se reinició el servicio.', icono: 'check', tipo: 'exito' }
  ])
);
```

## Funciones

- `Eco.ui.linea([{ titulo, fecha, texto, icono, tipo }])`

## Capturas

**Tema claro**

![Línea de tiempo (historial), tema claro](/eco/docs/capturas/linea-claro.png)

**Tema oscuro**

![Línea de tiempo (historial), tema oscuro](/eco/docs/capturas/linea-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-contenido' AND p.slug = 'linea'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Columnas con tarjetas, como el tablero de pedidos de Soporte.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=kanban&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.kanban([
    { titulo: 'Nuevos', tarjetas: [
      { titulo: 'No anda el correo', texto: 'Oficina de Fauna', pie: '#142', badge: 'Alta', variante: 'peligro' },
      { titulo: 'Alta de usuario', pie: '#143', badge: 'Baja', variante: 'gris' } ] },
    { titulo: 'En curso', tarjetas: [ { titulo: 'Impresora de planta baja', texto: 'Sin tóner', pie: '#139', badge: 'Media', variante: 'aviso' } ] },
    { titulo: 'Resueltos', tarjetas: [ { titulo: 'Acceso a la wiki', pie: '#131', badge: 'Listo', variante: 'exito' } ] }
  ])
);
```

## Funciones

- `Eco.ui.kanban([{ titulo, tarjetas: [{ titulo, texto, pie, badge, variante }] }])`

## Capturas

**Tema claro**

![Tablero (kanban), tema claro](/eco/docs/capturas/kanban-claro.png)

**Tema oscuro**

![Tablero (kanban), tema oscuro](/eco/docs/capturas/kanban-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-contenido' AND p.slug = 'kanban'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Para mensajes que no necesitan una ventana. Pueden llevar título y botón de cierre. Para resultados de una acción usá el aviso emergente (toast).

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=avisos-linea&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.aviso({ texto: 'Información general.' }),
    Eco.ui.aviso({ texto: 'Todo salió bien.', tipo: 'exito' }),
    Eco.ui.aviso({ titulo: 'Atención', texto: 'Esta acción no se puede deshacer.', tipo: 'aviso' }),
    Eco.ui.aviso({ titulo: 'Error', texto: 'No se pudo completar la acción.', tipo: 'peligro', cerrable: true })
  ]
);
```

## Funciones

- `Eco.ui.aviso({ texto, titulo, tipo: 'info'|'exito'|'aviso'|'peligro', cerrable })`

## Capturas

**Tema claro**

![Avisos en línea (alertas), tema claro](/eco/docs/capturas/avisos-linea-claro.png)

**Tema oscuro**

![Avisos en línea (alertas), tema oscuro](/eco/docs/capturas/avisos-linea-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-mensajes-y-estados' AND p.slug = 'avisos-linea'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Para pantallas o secciones sin contenido, sin resultados o con un fallo. Siempre con una salida (botón).

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=estado&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.estado({ icono: 'inbox', titulo: 'No hay pedidos todavía', texto: 'Cuando alguien cree uno, lo vas a ver acá.',
                    acciones: [ Eco.ui.boton({ texto: 'Crear pedido', icono: 'plus' }) ] }),
    Eco.ui.estado({ tipo: 'error', titulo: 'No pudimos cargar los datos', texto: 'Revisá tu conexión e intentá de nuevo.',
                    acciones: [ Eco.ui.boton({ texto: 'Reintentar', icono: 'refresh', variante: 'borde' }) ] })
  ]
);
```

## Funciones

- `Eco.ui.estado({ icono, titulo, texto, tipo: 'error', acciones })`

## Capturas

**Tema claro**

![Estado vacío y de error, tema claro](/eco/docs/capturas/estado-claro.png)

**Tema oscuro**

![Estado vacío y de error, tema oscuro](/eco/docs/capturas/estado-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-mensajes-y-estados' AND p.slug = 'estado'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Tapa una zona con la flor mientras se actualiza (equivale al LoadingOverlay de Mantine). El loader de pantalla completa está en "Loader".

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=carga-sobre&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.cargandoSobre(
    Eco.ui.panel({ titulo: 'Resumen', contenido: '<p style="margin:0">Este contenido se está actualizando…</p>' })
  )
);
```

## Funciones

- `Eco.ui.cargandoSobre(contenido)`

## Capturas

**Tema claro**

![Carga sobre un contenido, tema claro](/eco/docs/capturas/carga-sobre-claro.png)

**Tema oscuro**

![Carga sobre un contenido, tema oscuro](/eco/docs/capturas/carga-sobre-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-mensajes-y-estados' AND p.slug = 'carga-sobre'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Reemplazan a `alert()`, `confirm()` y `prompt()`, que no se usan nunca. Toast para el resultado de una acción; confirmación para lo que no se deshace; el borrado siempre con botón rojo. Requieren cargar `sweetalert2.all.min.js`. Ya son JavaScript puro, no hay HTML que copiar.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=avisos&h=520)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
// Se llaman directo, por ejemplo al terminar de guardar:
Eco.toast.ok('Registro guardado correctamente');
Eco.toast.error('No se pudo guardar');
Eco.alerta('Faltan datos', 'Completá el nombre antes de seguir.', 'warning');

if (await Eco.confirmar({ titulo: '¿Enviar la solicitud?', texto: 'Los administradores la van a revisar.', confirmar: 'Enviar' })) { /* … */ }
if (await Eco.confirmarBorrado('este registro')) { /* … */ }
const correo = await Eco.pedirTexto({ titulo: 'Recuperar contraseña', etiqueta: 'Correo', tipo: 'email', confirmar: 'Enviar enlace' });
```

## Funciones

- `Eco.toast.ok()`
- `Eco.toast.error()`
- `Eco.toast.info()`
- `Eco.alerta()`
- `Eco.confirmar()`
- `Eco.confirmarBorrado()`
- `Eco.pedirTexto()`

> `confirmar` y `confirmarBorrado` devuelven `true/false`; `pedirTexto` devuelve el texto o `null` si se cancela. Probalos con los botones de la vista previa.

## Capturas

**Tema claro**

![Avisos y confirmaciones (SweetAlert2), tema claro](/eco/docs/capturas/avisos-claro.png)

**Tema oscuro**

![Avisos y confirmaciones (SweetAlert2), tema oscuro](/eco/docs/capturas/avisos-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-mensajes-y-estados' AND p.slug = 'avisos'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Cambian entre paneles sin recargar. Funcionan solas, sin escribir nada más.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=pestanas&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.pestanas({ items: [
    { titulo: 'Datos',     contenido: 'Contenido de datos.' },
    { titulo: 'Mapa',      contenido: 'Contenido del mapa.' },
    { titulo: 'Historial', contenido: 'Contenido del historial.' }
  ] })
);
```

## Funciones

- `Eco.ui.pestanas({ items: [{ titulo, contenido }], activa })`

## Capturas

**Tema claro**

![Pestañas, tema claro](/eco/docs/capturas/pestanas-claro.png)

**Tema oscuro**

![Pestañas, tema oscuro](/eco/docs/capturas/pestanas-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-navegacion' AND p.slug = 'pestanas'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Navegación entre páginas de una lista, ubicación dentro del sistema y avance de un proceso.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=paginacion&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.paginacion({ actual: 1, total: 3 }),
    Eco.ui.migas([{ texto: 'Inicio', href: '#' }, { texto: 'Fauna', href: '#' }, { texto: 'Nuevo registro' }]),
    Eco.ui.progreso(65)
  ]
);
```

## Funciones

- `Eco.ui.paginacion({ actual, total })`
- `Eco.ui.migas([{ texto, href }])`
- `Eco.ui.progreso(0-100)`

## Capturas

**Tema claro**

![Paginación, migas y progreso, tema claro](/eco/docs/capturas/paginacion-claro.png)

**Tema oscuro**

![Paginación, migas y progreso, tema oscuro](/eco/docs/capturas/paginacion-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-navegacion' AND p.slug = 'paginacion'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Muestra en qué paso va un proceso de varias etapas.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=pasos&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.pasos({ items: ['Datos', 'Revisión', 'Confirmación', 'Listo'], actual: 1 })
);
```

## Funciones

- `Eco.ui.pasos({ items, actual })`

## Capturas

**Tema claro**

![Pasos (stepper), tema claro](/eco/docs/capturas/pasos-claro.png)

**Tema oscuro**

![Pasos (stepper), tema oscuro](/eco/docs/capturas/pasos-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-navegacion' AND p.slug = 'pasos'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$El menú y el acordeón usan `<details>` nativo (sin JavaScript extra). La ayuda aparece al pasar el mouse con la opción `ayuda` del botón.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=menu&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.menu({ texto: 'Acciones', items: [
      { texto: 'Ver', icono: 'eye', href: '#' },
      { texto: 'Editar', icono: 'pencil', href: '#' },
      { texto: 'Eliminar', icono: 'trash', onclick: "Eco.confirmarBorrado('este registro')" }
    ] }),
    Eco.ui.acordeon({ titulo: '¿Cómo pido acceso?', contenido: 'Desde tu usuario, en "Mis solicitudes".', abierto: true }),
    Eco.ui.acordeon({ titulo: '¿Quién aprueba?', contenido: 'Los administradores del sistema.' }),
    Eco.ui.boton({ icono: 'download', soloIcono: true, variante: 'borde', etiqueta: 'Descargar', ayuda: 'Descargar' }),
    Eco.ui.avatar('AP')
  ]
);
```

## Funciones

- `Eco.ui.menu({ texto, icono, items: [{ texto, icono, href, onclick }] })`
- `Eco.ui.acordeon({ titulo, contenido, abierto })`
- `Eco.ui.avatar(iniciales)`

## Capturas

**Tema claro**

![Menú desplegable, acordeón y ayuda, tema claro](/eco/docs/capturas/menu-claro.png)

**Tema oscuro**

![Menú desplegable, acordeón y ayuda, tema oscuro](/eco/docs/capturas/menu-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-navegacion' AND p.slug = 'menu'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Jerarquías (categorías, carpetas, áreas) con ramas que se abren y cierran, y el índice de una página larga.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=arbol&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.arbol([
      { texto: 'Ministerio', abierto: true, hijos: [
        { texto: 'Fauna', hijos: [ { texto: 'Aves', href: '#' }, { texto: 'Mamíferos', href: '#', activo: true } ] },
        { texto: 'Flora', hijos: [ { texto: 'Árboles nativos', href: '#' } ] },
        { texto: 'Informe anual', href: '#' }
      ] }
    ]),
    Eco.ui.toc([ { texto: 'Introducción', href: '#', activo: true }, { texto: 'Requisitos', href: '#' }, { texto: 'Pasos', sub: true }, { texto: 'Preguntas' } ])
  ]
);
```

## Funciones

- `Eco.ui.arbol([{ texto, icono, href, hijos, abierto, activo }])`
- `Eco.ui.toc([{ texto, href, activo, sub }])`

## Capturas

**Tema claro**

![Árbol y tabla de contenidos, tema claro](/eco/docs/capturas/arbol-claro.png)

**Tema oscuro**

![Árbol y tabla de contenidos, tema oscuro](/eco/docs/capturas/arbol-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-navegacion' AND p.slug = 'arbol'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Menú lateral colapsable (el botón de arriba lo reduce a solo íconos y recuerda la elección), con secciones, ícono, contador y página actual; y la estructura completa de una aplicación (lateral + contenido con encabezado). Es el equivalente de NavLink y AppShell.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=nav&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.app({
    sistema: 'sistema', recordar: true,
    lateral: Eco.ui.nav([
      { items: [ { texto: 'Inicio', icono: 'home', activo: true }, { texto: 'Pedidos', icono: 'ticket', badge: 12 } ] },
      { titulo: 'Administración', items: [ { texto: 'Usuarios', icono: 'users' }, { texto: 'Configuración', icono: 'settings' } ] }
    ]),
    contenido: Eco.ui.encabezado({
      migas: Eco.ui.migas([{ texto: 'Inicio', href: '#' }, { texto: 'Pedidos' }]),
      titulo: 'Pedidos', texto: 'Todos los pedidos del Ministerio.',
      acciones: [ Eco.ui.boton({ texto: 'Nuevo pedido', icono: 'plus' }) ]
    })
  })
);
```

## Funciones

- `Eco.ui.nav([{ titulo, items }])`
- `Eco.ui.app({ sistema, lateral, contenido, colapsado, recordar })`
- `Eco.ui.colapsarLateral(app)`
- `Eco.ui.encabezado({ titulo, texto, migas, acciones })`

## Capturas

**Tema claro**

![Navegación lateral y estructura de app, tema claro](/eco/docs/capturas/nav-claro.png)

**Tema oscuro**

![Navegación lateral y estructura de app, tema oscuro](/eco/docs/capturas/nav-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-navegacion' AND p.slug = 'nav'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Ícono verde en un cuadro + título + subtítulo. Va en la cabecera de modales y cajones.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=titulo-panel&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.tituloPanel({ icono: 'user-edit', titulo: 'Editar usuario', subtitulo: 'Datos y permisos' })
);
```

## Funciones

- `Eco.ui.tituloPanel({ icono, titulo, subtitulo })`

## Capturas

**Tema claro**

![Título de panel, tema claro](/eco/docs/capturas/titulo-panel-claro.png)

**Tema oscuro**

![Título de panel, tema oscuro](/eco/docs/capturas/titulo-panel-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-ventanas-y-capas' AND p.slug = 'titulo-panel'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Usa el `<dialog>` nativo: fondo oscuro con desenfoque, se cierra con Esc, con el fondo o con un botón `data-eco-cerrar`. Se abre con `Eco.ui.abrir('id')`.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=modal&h=520)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.boton({ texto: 'Abrir modal', variante: 'borde', onclick: "Eco.ui.abrir('modal-ej')" }),
    Eco.ui.modal({
      id: 'modal-ej', icono: 'user-edit', titulo: 'Editar usuario', subtitulo: 'Datos y permisos',
      cuerpo: Eco.ui.campo({ etiqueta: 'Nombre', valor: 'Ana Pérez' }),
      pie: [ Eco.ui.boton({ texto: 'Cancelar', variante: 'borde', attrs: { 'data-eco-cerrar': true } }),
             Eco.ui.boton({ texto: 'Guardar', attrs: { 'data-eco-cerrar': true } }) ]
    })
  ]
);
```

## Funciones

- `Eco.ui.modal({ id, icono, titulo, subtitulo, cuerpo, pie })`
- `Eco.ui.abrir(id)`
- `Eco.ui.cerrar(id)`

## Capturas

**Tema claro**

![Modal, tema claro](/eco/docs/capturas/modal-claro.png)

**Tema oscuro**

![Modal, tema oscuro](/eco/docs/capturas/modal-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-ventanas-y-capas' AND p.slug = 'modal'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Para detalles y formularios largos. Entra deslizando desde la derecha. Mismo funcionamiento que el modal.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=cajon&h=520)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.boton({ texto: 'Abrir cajón', variante: 'borde', onclick: "Eco.ui.abrir('cajon-ej')" }),
    Eco.ui.cajon({
      id: 'cajon-ej', icono: 'file-text', titulo: 'Detalle del registro', subtitulo: 'Solo lectura',
      cuerpo: '<p style="margin:0;color:var(--muted-foreground)">Contenido del cajón.</p>'
    })
  ]
);
```

## Funciones

- `Eco.ui.cajon({ id, icono, titulo, subtitulo, cuerpo, pie })`

## Capturas

**Tema claro**

![Cajón lateral, tema claro](/eco/docs/capturas/cajon-claro.png)

**Tema oscuro**

![Cajón lateral, tema oscuro](/eco/docs/capturas/cajon-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-ventanas-y-capas' AND p.slug = 'cajon'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Caja flotante con contenido libre que se abre con un clic, y un área con barra de desplazamiento fina.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=popover&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  [
    Eco.ui.popover({ texto: 'Ver filtros', icono: 'filter', contenido: [
      Eco.ui.casilla({ texto: 'Solo mis pedidos' }), '<br>', Eco.ui.casilla({ texto: 'Con adjuntos' }) ] }),
    Eco.ui.scroll({ alto: '7rem', contenido: ['<p>Línea 1</p>','<p>Línea 2</p>','<p>Línea 3</p>','<p>Línea 4</p>','<p>Línea 5</p>','<p>Línea 6</p>','<p>Línea 7</p>','<p>Línea 8</p>'] })
  ]
);
```

## Funciones

- `Eco.ui.popover({ texto, icono, contenido })`
- `Eco.ui.scroll({ alto, contenido })`

## Capturas

**Tema claro**

![Popover y área con scroll, tema claro](/eco/docs/capturas/popover-claro.png)

**Tema oscuro**

![Popover y área con scroll, tema oscuro](/eco/docs/capturas/popover-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-ventanas-y-capas' AND p.slug = 'popover'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Aparece abajo al seleccionar filas de una tabla, con borde verde. Acá se muestra en el lugar; en un sistema queda fija al pie de la pantalla.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=barra-flotante&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.barraFlotante({ cantidad: 3, acciones: [
    Eco.ui.boton({ texto: 'Ver', icono: 'eye', tamano: 'chico', variante: 'secundario' }),
    Eco.ui.boton({ texto: 'Aprobar', icono: 'check', tamano: 'chico' }),
    Eco.ui.boton({ icono: 'x', soloIcono: true, tamano: 'chico', variante: 'borde', etiqueta: 'Cerrar' })
  ] })
);
```

## Funciones

- `Eco.ui.barraFlotante({ cantidad, acciones })`

## Capturas

**Tema claro**

![Barra de acciones flotante, tema claro](/eco/docs/capturas/barra-flotante-claro.png)

**Tema oscuro**

![Barra de acciones flotante, tema oscuro](/eco/docs/capturas/barra-flotante-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-ventanas-y-capas' AND p.slug = 'barra-flotante'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Fija arriba, con desenfoque. Logo a la izquierda; a la derecha el interruptor de tema, el usuario (nombre y rol) y "Cerrar sesión".

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=cabecera&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.cabecera({ sistema: 'sistema', usuario: 'Nombre Apellido', rol: 'administrador',
                    onSalir: "location.href = '/salir'" })
);
```

## Funciones

- `Eco.ui.cabecera({ sistema, usuario, rol, onSalir, salir })`

## Capturas

**Tema claro**

![Cabecera, tema claro](/eco/docs/capturas/cabecera-claro.png)

**Tema oscuro**

![Cabecera, tema oscuro](/eco/docs/capturas/cabecera-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-estructura-de-pagina' AND p.slug = 'cabecera'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;

WITH act AS (
  UPDATE pages p SET contenido_md = $md$Verde oscuro con el patrón de flores desvaneciéndose a la derecha. La firma de Misiones va sobre una placa clara y no se recolorea. Las pantallas de ingreso no llevan pie.

## Vista previa interactiva

Probala acá mismo: se puede tocar y cambiar entre tema claro y oscuro.

[Demo interactiva](/eco/index.html?solo=pie&h=160)

## Código JavaScript

Copiá el código y cambiá los textos y opciones.

```js
Eco.ui.montar('#destino',
  Eco.ui.pie({ sistema: 'sistema' })
);
```

## Funciones

- `Eco.ui.pie({ sistema })`

## Capturas

**Tema claro**

![Pie de página, tema claro](/eco/docs/capturas/pie-claro.png)

**Tema oscuro**

![Pie de página, tema oscuro](/eco/docs/capturas/pie-oscuro.png)$md$, version = p.version + 1, updated_at = now()
  FROM sections sec JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'gabinete-ministerial'
  WHERE sec.id = p.section_id AND sec.slug = 'pv-estructura-de-pagina' AND p.slug = 'pie'
  RETURNING p.id, p.version, p.titulo, p.contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md) SELECT id, version, titulo, contenido_md FROM act;
