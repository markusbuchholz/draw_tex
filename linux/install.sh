#!/usr/bin/env bash
# Installs DrawTEX as a desktop app for the current user (no sudo needed).
#   ./linux/install.sh            install / update
#   ./linux/install.sh --uninstall
set -eu
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
APP="$DATA/drawtex/app"; BIN="$HOME/.local/bin"
ICON="$DATA/icons/hicolor/scalable/apps/drawtex.svg"; DESK="$DATA/applications/drawtex.desktop"

if [ "${1:-}" = "--uninstall" ]; then
  rm -rf "$DATA/drawtex" "$BIN/drawtex" "$ICON" "$DESK"
  update-desktop-database "$DATA/applications" 2>/dev/null || true
  echo "DrawTEX removed."; exit 0
fi

command -v node >/dev/null || echo "Warning: Node.js not found - install it with: sudo apt install nodejs"
command -v pdflatex >/dev/null || echo "Warning: pdflatex not found - install it with: sudo apt install texlive-pictures texlive-latex-base poppler-utils"

mkdir -p "$APP" "$BIN" "$(dirname "$ICON")" "$(dirname "$DESK")"
cp "$SRC"/{index.html,style.css,app.js,geometry.js,shapes.js,tikz.js,run_server.js} "$APP/"
sed "s|^APP_DIR=.*|APP_DIR=\"\${DRAWTEX_DIR:-$APP}\"|" "$SRC/linux/drawtex" > "$BIN/drawtex"
chmod +x "$BIN/drawtex"
cp "$SRC/linux/drawtex.svg" "$ICON"
sed "s|^Exec=.*|Exec=$BIN/drawtex|" "$SRC/linux/drawtex.desktop" > "$DESK"
update-desktop-database "$DATA/applications" 2>/dev/null || true
gtk-update-icon-cache -q "$DATA/icons/hicolor" 2>/dev/null || true

echo "DrawTEX installed. Find it in the app grid (Super key, type DrawTEX) or run: drawtex"
