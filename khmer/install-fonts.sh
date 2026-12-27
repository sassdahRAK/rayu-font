#!/bin/bash
# Rayu Khmer installer (macOS).
#   1. backs up the currently installed RayuKhmer-Regular.ttf to
#      /Users/mac/.rayu/scratch/font-backup/RayuKhmer-Regular.ttf.bak
#      (an existing .bak is never overwritten, a timestamped copy is kept)
#   2. copies the new RayuKhmer-Regular.ttf into ~/Library/Fonts
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
FONT="$HERE/RayuKhmer-Regular.ttf"
DEST="$HOME/Library/Fonts"
BACKUP_DIR="/Users/mac/.rayu/scratch/font-backup"
BACKUP="$BACKUP_DIR/RayuKhmer-Regular.ttf.bak"

if [ ! -f "$FONT" ]; then
  echo "error: $FONT not found (run build_khmer.py first)" >&2
  exit 1
fi

mkdir -p "$DEST" "$BACKUP_DIR"

if [ -f "$DEST/RayuKhmer-Regular.ttf" ]; then
  cp -p "$DEST/RayuKhmer-Regular.ttf" "$BACKUP"
  echo "backed up installed font -> $BACKUP"
  cp -p "$DEST/RayuKhmer-Regular.ttf" \
     "$BACKUP_DIR/RayuKhmer-Regular.ttf.$(date +%Y%m%d-%H%M%S).bak"
else
  echo "no previously installed RayuKhmer-Regular.ttf to back up"
fi

cp -f "$FONT" "$DEST/RayuKhmer-Regular.ttf"
echo "installed -> $DEST/RayuKhmer-Regular.ttf"
ls -la "$DEST/RayuKhmer-Regular.ttf"
