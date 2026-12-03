-- Espacio PRIVADO del equipo de desarrollo (no se lista ni se lee sin rol en él): documentación de la plantilla visual ECO.
-- Revisar el texto con quien mantiene la plantilla; el zip se adjunta a mano en "Instalación".
INSERT INTO spaces (slug, nombre, subtitulo, descripcion, activo, orden, privado) VALUES
  ('desarrollo', 'Desarrollo y Sistemas', NULL, 'Documentación técnica del equipo de desarrollo: plantilla visual, guías y estándares. Espacio privado.', true, 5, true);

INSERT INTO sections (space_id, slug, titulo, padre_id, orden, icono, acceso)
SELECT s.id, 'plantilla-visual', 'Plantilla visual', NULL, 10, '🎨', 'general'
FROM spaces s WHERE s.slug = 'desarrollo';

WITH nuevas AS (
  INSERT INTO pages (section_id, slug, titulo, contenido_md, acceso, version)
  SELECT sec.id, v.slug, v.titulo, v.md, 'general', 1
  FROM sections sec
  JOIN spaces sp ON sp.id = sec.space_id AND sp.slug = 'desarrollo' AND sec.slug = 'plantilla-visual'
  JOIN (VALUES
    ('indice', 'Plantilla visual ECO', $md$# Plantilla visual ECO

Kit de estilos y **biblioteca de componentes** que usan todos los sistemas del Ministerio (ECOclaves, Soporte, Wiki, Portal, ECOtrámites…). Sirve para que cualquier sistema nuevo se vea y se comporte igual: misma marca, mismos colores (claro y oscuro), misma tipografía y los mismos componentes.

Es independiente del framework: son archivos CSS y JavaScript sin dependencias. Funciona con HTML simple, React, Vue, Laravel, Django, Mantine o Tailwind.

## Dónde está

- **Guía de estilos y componentes (interactiva):** [abrir la guía](/eco/) — cada componente tiene su vista previa y el código JavaScript para copiar. Está dentro de la wiki y solo la ve quien tiene acceso a este espacio.
- **Descarga del kit completo:** [plantilla-eco.zip](/eco/plantilla-eco.zip).

## Qué incluye

- Colores, tipografía (Oak Sans), formas e íconos (Tabler), con tema **claro y oscuro**.
- 40 componentes en JavaScript (`Eco.ui.*`): botones, campos, tablas, tarjetas, modales, navegación lateral colapsable, pantalla de ingreso, etc.
- Dos pantallas completas listas para copiar: **ingreso** (dos mitades, flor animada y frase corta) e **inicio con tarjetas**.
- Un prompt para que Claude Code arme pantallas con el mismo estilo.

Ver las páginas siguientes: *Instalación*, *Cómo usar los componentes*, *Pantallas*, *Tema claro y oscuro*, *Agregar o cambiar un componente* y *Usarla con IA*.$md$),
    ('instalacion', 'Instalación', $md$# Instalación

1. Descargar [plantilla-eco.zip](/eco/plantilla-eco.zip) y descomprimirlo.
2. Copiar la carpeta `plantilla-eco` al proyecto como `eco/` (o servirla en `/eco/`).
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

## Dónde está publicada

La guía y el zip están dentro de la wiki, en `/eco/` (acceso solo con sesión y rol en este espacio). El zip se descarga de [plantilla-eco.zip](/eco/plantilla-eco.zip).

Los demás sistemas **no** cargan la plantilla desde la wiki: cada uno lleva su copia (paso 2), así que no dependen de que la wiki esté en línea.

## Actualizar la plantilla publicada

En la VM de la wiki, copiar la carpeta nueva (y el zip) a `~/EcoWiki/eco/`. Es contenido estático: no hace falta reiniciar nada.
$md$),
    ('componentes', 'Cómo usar los componentes', $md$# Cómo usar los componentes

Cada componente es una función de `Eco.ui` que devuelve el HTML. Se inserta con `Eco.ui.montar`:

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
- Mostrar/ocultar contraseña `data-eco-ver`, contador numérico `data-eco-paso`, grupos de opciones `data-eco-grupo`.
- Barra lateral colapsable `data-eco-colapsar` (recuerda la elección).
- Avisos y confirmaciones: `Eco.toast`, `Eco.confirmar`, `Eco.confirmarBorrado`, `Eco.pedirTexto`, `Eco.alerta`. No usar `alert()` ni `confirm()`.
- Pantalla de carga: `Eco.cargando.mostrar()` / `.ocultar()` (la flor que respira).

La guía en `/eco/` lista cada componente con su código para copiar.$md$),
    ('pantallas', 'Pantallas', $md$# Pantallas

## Ingreso

Pantalla dividida en dos: a la izquierda el panel verde con el patrón de flores, la **flor que entra flotando** y una **frase corta** que presenta el sistema; a la derecha el logo, el formulario y el interruptor de tema. Sin pie de página. En pantallas chicas el panel verde se oculta.

```js
Eco.ui.montar('#app', Eco.ui.pantallaIngreso({
  sistema: 'claves',
  titulo: 'Tus claves, *seguras* y en un solo lugar.',
  texto: 'Guardá y compartí accesos del equipo.'
}));
```

La palabra entre `*asteriscos*` sale en rosa. La frase debe ser corta; el texto de abajo, una sola línea que explique para qué sirve el sistema. También hay una página lista en `ejemplo/ingreso.html`.

## Inicio con tarjetas

Cabecera con el interruptor de tema y el usuario, tarjetas de acceso a los módulos y pie con el patrón de flores. Ver `ejemplo/inicio.html`.

## Estructura de una app

Barra lateral colapsable + contenido: `Eco.ui.app({ sistema, recordar: true, lateral: Eco.ui.nav([...]), contenido: ... })`.$md$),
    ('tema', 'Tema claro y oscuro', $md$# Tema claro y oscuro

Todos los colores son variables CSS (`css/tokens.css`) y hay un juego para cada tema. El tema se aplica con el atributo `data-theme` en `<html>` (o en cualquier contenedor).

- **Interruptor:** `Eco.ui.botonTema()` o `Eco.ui.selectorTema()` (Claro / Oscuro / Sistema).
- **Por código:** `Eco.tema.set('dark')`, `Eco.tema.alternar()`, `Eco.tema.actual()`.
- La elección se guarda en el navegador (`eco-tema`) y por defecto sigue al sistema operativo.
- Con Mantine, el mismo esquema se activa con `data-mantine-color-scheme`.

No usar colores sueltos en el código de cada sistema: usar siempre las variables (`var(--primary)`, `var(--card)`, `var(--border)`…), así los dos temas funcionan sin trabajo extra.$md$),
    ('agregar-componente', 'Agregar o cambiar un componente', $md$# Agregar o cambiar un componente

La biblioteca se mantiene en un solo lugar para que lo que se ve en la guía y el código que se copia nunca difieran.

1. Escribir la función en `js/eco-ui.js` (`ui.nombre = function (o) { … return '<div class="eco-…">…</div>'; }`).
2. Los estilos van en `css/componentes.css`, con prefijo `eco-` y usando solo variables de `tokens.css`.
3. Agregarla a `herramientas/generar-docs.py` con `c(id, icono, titulo, descripción, expresión JS, funciones, nota)` y sumarla a un grupo en `GRUPOS`.
4. Regenerar la guía: `python3 herramientas/generar-docs.py`.
5. Revisarla en modo claro y oscuro, y volver a generar el zip.

Antes de crear algo nuevo, buscar si ya existe un componente que sirva. Si un sistema necesita una variante, se agrega como opción del componente, no como copia.$md$),
    ('ia', 'Usarla con IA', $md$# Usarla con IA (Claude Code)

El kit incluye `PROMPT_IA.md` y `CLAUDE_ECO.md`. Para que Claude Code arme pantallas con el estilo del Ministerio:

1. Copiar `CLAUDE_ECO.md` al proyecto (o su contenido al `CLAUDE.md`).
2. Pegar el prompt de `PROMPT_IA.md` al empezar una pantalla nueva.
3. Pedirle que use `Eco.ui.*` y las variables de `tokens.css`, sin colores ni fuentes propias.

El prompt indica el orden de carga, la pantalla de ingreso (`Eco.ui.pantallaIngreso`), la carga con la flor y los avisos con `Eco.toast` / `Eco.confirmar`.$md$)
) AS v(slug, titulo, md) ON true
  RETURNING id, titulo, contenido_md
)
INSERT INTO page_versions (page_id, version, titulo, contenido_md)
SELECT id, 1, titulo, contenido_md FROM nuevas;
