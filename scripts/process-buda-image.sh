#!/usr/bin/env bash
# Quita el fondo liso (negro por defecto) de una imagen para usarla como logo de fastfetch.
# Requiere ImageMagick 7 (`nix-shell -p imagemagick` si no está instalado).
#
# Uso: process-buda-image.sh entrada.png [salida.png] [color-de-fondo]
set -euo pipefail

IN="${1:?uso: process-buda-image.sh entrada.png [salida.png] [color-de-fondo]}"
OUT="${2:-$HOME/.config/fastfetch/buda.png}"
BG="${3:-black}"

mkdir -p "$(dirname "$OUT")"

# Rellena desde las 4 esquinas, así no se pierde el fondo si el sujeto toca un borde.
read -r W H < <(magick identify -format '%w %h' "$IN[0]")
X=$((W - 1)); Y=$((H - 1))
magick "$IN" -alpha set -fuzz 12% -fill none \
  -floodfill "+0+0"     "$BG" \
  -floodfill "+${X}+0"  "$BG" \
  -floodfill "+0+${Y}"  "$BG" \
  -floodfill "+${X}+${Y}" "$BG" \
  "$OUT"
echo "Listo: $OUT"

# Para una foto de loto/piedra con el tinte rosa de la paleta:
# magick in.jpg -modulate 100,40 -fill '#e3b5c0' -colorize 12% out.png
