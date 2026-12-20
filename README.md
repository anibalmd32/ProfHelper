# ProfHelper

Addon de **WoW Forever** para subir profesiones sin abrir guías en el navegador. Te dice qué craftear en cada nivel, cuánto oro te falta para terminar, dónde farmear los materiales y dónde están los instructores y las forjas.

Profesiones disponibles: **Herrería**, **Minería**, **Alquimia**, **Herboristería**, **Cocina**, **Primeros auxilios** y **Pesca**. Idioma: español (esMX).

## Qué hace

- **Ruta:** el paso que te toca según tu nivel, cuántas veces craftear y los materiales. Botón para craftear o fundir sin buscar la receta.
- **Compras:** todos los materiales de la ruta restante, lo que ya tienes (bolsas y banco), lo que te falta y su precio.
- **Origen de cada material:** vendedor, subasta, o "puedes farmearlo en…" si tienes Minería con nivel suficiente.
- **Subasta:** un panel junto a la Casa de Subastas. Un clic abre la compra del material; un botón escanea todos los precios; otro crea la lista en Auctionator.
- **Lugares:** instructores de tu facción, forjas y zonas de minería. El botón Marcar pone el punto en el mapa (o en TomTom).
- **Aviso de entrenamiento:** te dice cuándo entrenar el siguiente rango y con quién.

## Instalación

- **CurseForge:** instala ProfHelper desde la app de CurseForge.
- **Manual:** descarga el zip de la última versión en [Releases](https://github.com/anibalmd32/ProfHelper/releases) y copia la carpeta `ProfHelper` en `World of Warcraft\_forever_\Interface\AddOns\`.

## Uso

| Acción | Resultado |
|---|---|
| `/ph` o clic en el icono del minimapa | Abre o cierra la ventana |
| Clic derecho en el icono | Abre la pestaña Compras |
| `/ph map` | Muestra el ID del mapa actual (útil para reportar coordenadas) |

Abre tu profesión una vez por personaje: así ProfHelper lee las recetas reales del juego y activa el botón Craftear.

## Precios

ProfHelper usa, en este orden: tu último escaneo en la subasta, los precios de Auctionator si lo tienes, y el precio del vendedor (lo aprende al abrir uno).

## Fuentes de las rutas

Las rutas siguen las guías de WoW Forever de [Warcraft Tavern](https://www.warcrafttavern.com/forever/guides/type/professions/). Los IDs de objetos están verificados en [Wowhead Forever](https://www.wowhead.com/forever).

## Desarrollo

- El icono se genera con `uv run tools/draw_icon.py` (escribe `Media/ProfHelper.tga`). Con `--logo <archivo.png>` genera el logo de 400×400 para CurseForge.
- Cada etiqueta `v*` publica una versión: GitHub Actions empaqueta el addon con el [BigWigs packager](https://github.com/BigWigsMods/packager) y lo sube a GitHub Releases y a CurseForge.

## Licencia

[MIT](LICENSE)
