#!/usr/bin/env bash
# Publica una versión nueva de la muestra: pisa index.html, hace commit y push a main.
# GitHub Pages la sirve en https://hernanjvillarino.github.io/carpinteria-gestion-demo/
# Uso: ./publicar.sh [ruta/al/archivo.html] ["descripción de la versión"]
set -euo pipefail
cd "$(dirname "$0")"

ORIGEN="${1:-/mnt/project-files/carpinteria/muestra-cliente/muestra-sistema-carpinteria.html}"
DESCRIPCION="${2:-}"

if [ ! -f "$ORIGEN" ]; then
  echo "No encuentro el archivo: $ORIGEN" >&2
  exit 1
fi

git pull --ff-only origin main
cp "$ORIGEN" index.html

if git diff --quiet -- index.html; then
  echo "index.html ya está igual a $ORIGEN. No hay nada que publicar."
  exit 0
fi

FECHA="$(date '+%Y-%m-%d %H:%M')"
git add index.html
git commit -m "Muestra actualizada ${FECHA}${DESCRIPCION:+: $DESCRIPCION}"
git push origin main
echo "Publicada. En uno o dos minutos se ve en https://hernanjvillarino.github.io/carpinteria-gestion-demo/"
