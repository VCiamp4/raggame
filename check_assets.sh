#!/usr/bin/env bash
set -u

cd "$(dirname "$0")"

required=(
  "game/assets/PSX modular house interior pack"
  "game/assets/Characters_psx"
  "game/assets/PSX Computer asset pack"
  "game/assets/demo_office_psx_asset_pack_by_alex"
  "game/assets/retro_nature_pack"
  "game/assets/OFFICE"
  "game/assets/elevator (2)"
  "game/assets/Elevator"
  "game/assets/Chair"
  "game/assets/Chandelier"
  "game/assets/Couch"
  "game/assets/Couch Small"
  "game/assets/Crime Scene %F0%9F%9A%94"
  "game/assets/drink"
  "game/assets/Flower Pot"
  "game/assets/old tv"
  "game/assets/Rug"
  "game/assets/Sofa"
  "game/assets/Table"
  "game/assets/Window2 white 1731"
)

missing=0
for path in "${required[@]}"; do
  if [ ! -d "$path" ] || [ -z "$(ls -A "$path" 2>/dev/null)" ]; then
    echo "FALTA: $path"
    missing=$((missing + 1))
  fi
done

if [ "$missing" -eq 0 ]; then
  echo "OK: todos los assets requeridos están presentes."
  exit 0
fi

echo
echo "Faltan $missing carpetas. Ver ASSETS_SETUP.md para obtenerlas."
exit 1
