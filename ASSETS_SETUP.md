# Assets para desarrollo

El repositorio público **no incluye** los packs de terceros cuya licencia
prohíbe redistribuirlos como archivos (ver
[`THIRD_PARTY_ASSETS.md`](THIRD_PARTY_ASSETS.md)). Los paquetes jugables de
release sí los incluyen, así que un jugador no necesita hacer nada.

Un clone limpio puede abrir el proyecto y el menú principal, pero las escenas
del juego (`mapa_menu`, `comisaria`, `laboratorio`, etc.) van a fallar con
`Resource file not found` hasta copiar los assets faltantes en `game/assets/`.

## Puesta en marcha

```bash
# 1. Clonar
git clone https://github.com/VCiamp4/raggame.git
cd raggame

# 2. Conseguir los assets (ver tabla de abajo) y copiarlos en game/assets/
#    Respetá los nombres de carpeta exactamente.

# 3. Verificar que no falte nada
./check_assets.sh

# 4. Importar en Godot (puede requerir dos ejecuciones la primera vez)
godot --path game --headless --import
godot --path game --headless --import

# 5. Abrir el juego
godot --path game
```

## Packs faltantes

| Carpeta destino en `game/assets/` | Fuente | Licencia | Cómo obtenerlo |
| --- | --- | --- | --- |
| `PSX modular house interior pack/` | DissonantVoid — https://dissonantvoid.itch.io/psx-retro-interior-pack | No redistribución; uso en proyectos permitido | Descargar el zip y extraer su contenido en esa carpeta |
| `Characters_psx/` | Elbolilloduro — https://elbolilloduro.itch.io/characters-psx | No redistribución; uso en proyectos permitido | Descargar `Characters_psx_1.2.zip` y extraer modelos/texturas en esa carpeta |
| `PSX Computer asset pack/` | duende — https://realduende.itch.io/psx-computer-pack | Verificar en la página; asumir solo uso dentro del juego | Descargar el zip y copiar el contenido en esa carpeta |
| `demo_office_psx_asset_pack_by_alex/` | ALEX / Apfelgarten — https://apfelgarten.itch.io/office-psx-asset-pack | CC0 | Descargar y extraer en esa carpeta |
| `retro_nature_pack/` | Elegant Crow — https://elegantcrow.itch.io/retro-psx-nature-pack | CC0 | Descargar y extraer en esa carpeta |
| `OFFICE/` | Presuntamente valsekamerplant — https://valsekamerplant.itch.io/psx-style-opulent-office | CC0 (verificar coincidencia) | Descargar `psx office pack` y extraer en esa carpeta |
| `elevator (2)/`, `Elevator/` | Packs de ascensor/modelos sueltos | Verificar fuente | Pedir copia local al equipo |
| `Chair/`, `Chandelier/`, `Couch/`, `Couch Small/`, `Crime Scene %F0%9F%9A%94/`, `drink/`, `Flower Pot/`, `old tv/`, `Rug/`, `Sofa/`, `Table/`, `Window2 white 1731/` | Modelos sueltos de packs descargados y Google Poly/Quaternius | Ver detalle en `THIRD_PARTY_ASSETS.md` | Pedir copia local al equipo o descargar de la fuente original |

El archivo `game/assets/elevator (2).zip` y la carpeta `assets/characters/` de
la raíz son copias/legado que no necesita el proyecto Godot; no hace falta
restaurarlos.

## Si tenés los assets en otra máquina

Podés copiarlos por SSH/rsync respetando `game/assets/`:

```bash
rsync -av --exclude '.godot' --exclude '*.import' \
  usuario@otra-maquina:/ruta/raggame/game/assets/ game/assets/
```

O guardarlos en `game/assets/_local/` (ignorada por Git) y copiarlos a sus
rutas antes de exportar.

## Notas

- No agregues estos archivos con `git add` ni los forces en un commit: las
  rutas ya están en `.gitignore`.
- Si Godot muestra `Cannot open file res://.godot/imported/...` en la primera
  ejecución, es porque todavía no existe la caché de importación: volvé a
  ejecutar `godot --path game --headless --import`.
