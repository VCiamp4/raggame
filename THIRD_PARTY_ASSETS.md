# Third-party assets

Este archivo documenta los recursos de terceros incluidos o usados por el
proyecto. La licencia MIT de [`LICENSE`](LICENSE) aplica solo al código; cada
asset conserva su licencia original.

> **Regla importante:** si un asset tiene una licencia que permite usarlo en
> proyectos (comerciales o no, con o sin atribución) pero **prohíbe volver a
> subirlo individualmente o como parte de una colección, modificado o no**,
> ese asset **no puede estar en el repositorio público**. Puede formar parte del
> paquete jugable exportado, pero sus archivos fuente deben quedar fuera de
> Git y el usuario debe obtenerlos de la fuente original.

## Resumen

| Ruta | Autor / fuente | Licencia | Redistribución en repo |
| --- | --- | --- | --- |
| `game/assets/Lab Assets/**` | MilkAndBanana (`milkandbanana.itch.io`) | CC0 1.0 (`License.txt`) | Sí, conservar licencia |
| `game/assets/LabAssets/**` | Presuntamente derivado de Lab Assets (MilkAndBanana) | CC0 1.0 (verificar) | Verificar |
| `game/assets/Bricks104_2K-JPG/**`, `PaintedBricks004_1K-JPG/**`, `PaintedPlaster016_1K-JPG/**`, `PaintedWood009C_1K-JPG/**`, `Plaster001_1K-JPG/**`, `Tiles079_1K-JPG/**`, `Tiles139_2K-JPG/**`, `WoodFloor070_1K-JPG/**`, `forest_floor_1k.blend/**` | ambientCG (`ambientcg.com`) | CC0 1.0 | Sí, conservar licencia/autor si se desea |
| `game/assets/ui/fonts/SpecialElite.ttf` | Astigmatic / Google Fonts | Apache 2.0 (`SpecialElite-LICENSE.txt`) | Sí, conservar licencia |
| `game/assets/ui/fonts/Zeyada.ttf` | Google Fonts | SIL OFL 1.1 (`Zeyada-OFL.txt`) | Sí, conservar licencia |
| `game/fonts/VCR_OSD_MONO_1.001.ttf` | Riciery Leal | Freeware (verificar términos) | Verificar antes de publicar |
| `game/audio/438135__craigsmith__g16-11-police-teletype-and-ambience.wav` | craigsmith, Freesound #438135 | Verificar en Freesound (CC0/CC-BY) | Verificar y acreditar si corresponde |
| GLBs de Google Poly: `* by Poly by Google - *.glb`, `Cork Board by Jarlan Perez - *.glb`, `Wall Corkboard by CreativeTrio - *.glb`, `Windows by Francis Chen - *.glb`, `Office Printer _ Copier by Bruno Oliveira - *.glb` | Google Poly / Poly Pizza | CC-BY 3.0 (atribución) | Sí con atribución; verificar cada archivo |
| `Debris Papers by Quaternius - MujITy1NRR.glb` | Quaternius | CC0 | Sí |
| `game/assets/demo_office_psx_asset_pack_by_alex/**` | Alex / Apfelgarten (`itch.io @Apfelgarten`) | Uso permitido, sin redistribución (según el autor) | **No** |
| `game/assets/retro_nature_pack/**` | Elegant Crow (`READ ME.txt`) | Uso permitido, sin redistribución (verificar) | **No** hasta verificar |
| `game/assets/PSX modular house interior pack/**` | Autor del pack (ver README original) | Uso permitido, sin redistribución | **No** |
| `game/assets/PSX Computer asset pack/**` | Autor del pack + piezas Poly/Quaternius | Mixta; uso permitido sin redistribución para el pack | **No** |
| `game/assets/OFFICE/**` | Pack descargado (ver README original) | Uso permitido, sin redistribución | **No** |
| `game/assets/Characters_psx/**` y `assets/characters/**` | Pack PSX Characters | Uso permitido, sin redistribución | **No** |
| `game/assets/elevator (2)/**`, `elevator (2).zip`, `Elevator/**` | Packs descargados | Uso permitido, sin redistribución | **No** |
| `game/assets/Chair/**`, `Chandelier/**`, `Couch/**`, `Couch Small/**`, `Crime Scene 🚔/**`, `drink/**`, `Flower Pot/**`, `old tv/**`, `Rug/**`, `Sofa/**`, `Table/**`, `Window2 white 1731/**` | Packs/modelos descargados | Uso permitido, sin redistribución | **No** |
| `game/assets/crimen-casi-perfecto-scripts/BS.-Un-crimen-casi-perfcto.-Arlt-.pdf` | Roberto Arlt (obra en dominio público; edición/escaneo a verificar) | Dominio público (obra) | Reemplazar por enlace o verificar edición |
| `game/assets/crimen-casi-perfecto-scripts/guiones/**` | Proyecto | CC BY 4.0 (`ASSETS_LICENSE.md`) | Sí |

## Texto de la licencia de los packs restringidos

Los packs descargados de itch.io/autores que indican:

> Este recurso puede utilizarse tanto en proyectos comerciales como no
> comerciales; no se requiere atribución. Sin embargo, no está permitido volver
> a subir este recurso —ya sea de forma individual o como parte de una
> colección— a otros lugares, independientemente de si ha sido modificado o
> alterado de cualquier otra manera.

se consideran **no redistribuibles como asset**. La licencia permite usarlos
dentro de un juego/producto, pero no publicar los archivos sueltos ni el pack
en un repositorio público.

## Qué sacar del repositorio público

Estas rutas no deberían estar versionadas en GitHub:

```text
game/assets/demo_office_psx_asset_pack_by_alex/
game/assets/retro_nature_pack/
game/assets/PSX modular house interior pack/
game/assets/PSX Computer asset pack/
game/assets/OFFICE/
game/assets/Characters_psx/
game/assets/elevator (2)/
game/assets/elevator (2).zip
game/assets/Elevator/
game/assets/Chair/
game/assets/Chandelier/
game/assets/Couch/
game/assets/Couch Small/
game/assets/Crime Scene %F0%9F%9A%94/
game/assets/drink/
game/assets/Flower Pot/
game/assets/old tv/
game/assets/Rug/
game/assets/Sofa/
game/assets/Table/
game/assets/Window2 white 1731/
assets/characters/
assets/  (duplicado de Characters_psx fuera del proyecto Godot)
```

También conviene verificar y, si no se confirma su licencia, sacar:

```text
game/fonts/VCR_OSD_MONO_1.001.ttf
game/audio/438135__craigsmith__g16-11-police-teletype-and-ambience.wav
```

Para dejar de trackearlos sin borrar los archivos locales (el juego sigue
compilando en tu máquina):

```bash
git rm -r --cached <ruta>
printf '%s\n' '<ruta>/' >> .gitignore
```

Para eliminarlos también del historial de Git antes de publicar el repo (hacer
backup y force-push con cuidado):

```bash
git filter-repo --path "<ruta>" --invert-paths
# repetir por ruta, o usar un archivo con --paths-from-file
git push --force
```

Los archivos locales pueden mantenerse en una carpeta privada (por ejemplo
`game/assets/_local/` ignorada por Git y copiada antes de exportar), o bajarse
de la fuente original en el build. Los paquetes de release (`raggame-*.tar.gz`,
`raggame-*.zip`) pueden contener los assets porque son el producto jugable, no
una redistribución del pack.

## Notas

- Esta es una guía práctica de cumplimiento, no asesoramiento legal.
- Verificar la licencia de cada pack en su página original y completar las
  filas "verificar" con URL, autor y licencia exacta.
- Si se reemplazan los packs restringidos por assets propios o CC0, el
  repositorio puede quedar completamente open source bajo MIT + CC BY 4.0.
