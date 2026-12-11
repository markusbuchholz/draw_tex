#!/usr/bin/env bash
# Builds an installable Debian/Ubuntu package:  ./linux/build-deb.sh [version]
# Result: dist/drawtex_<version>_all.deb   Install with:  sudo apt install ./dist/drawtex_<version>_all.deb
set -eu
SRC="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="${1:-1.0.0}"
OUT="$SRC/dist"; ROOT="$(mktemp -d)"; trap 'rm -rf "$ROOT"' EXIT
PKG="$ROOT/drawtex_${VERSION}_all"

install -d "$PKG/DEBIAN" "$PKG/usr/bin" "$PKG/usr/share/drawtex" "$PKG/usr/share/applications" \
           "$PKG/usr/share/icons/hicolor/scalable/apps" "$PKG/usr/share/doc/drawtex"
install -m644 "$SRC"/{index.html,style.css,app.js,geometry.js,shapes.js,tikz.js,run_server.js} "$PKG/usr/share/drawtex/"
sed 's|^APP_DIR=.*|APP_DIR="${DRAWTEX_DIR:-/usr/share/drawtex}"|' "$SRC/linux/drawtex" > "$PKG/usr/bin/drawtex"
chmod 755 "$PKG/usr/bin/drawtex"
sed 's|^Exec=.*|Exec=/usr/bin/drawtex|' "$SRC/linux/drawtex.desktop" > "$PKG/usr/share/applications/drawtex.desktop"
install -m644 "$SRC/linux/drawtex.svg" "$PKG/usr/share/icons/hicolor/scalable/apps/drawtex.svg"
install -m644 "$SRC/README.md" "$PKG/usr/share/doc/drawtex/README.md"

cat > "$PKG/DEBIAN/control" <<CTRL
Package: drawtex
Version: $VERSION
Section: graphics
Priority: optional
Architecture: all
Depends: nodejs, texlive-latex-base, texlive-pictures, poppler-utils
Recommends: chromium-browser | chromium | google-chrome-stable, libnotify-bin
Maintainer: DrawTEX maintainers <noreply@localhost>
Installed-Size: $(du -sk "$PKG/usr" | cut -f1)
Description: sketch diagrams and turn them into TikZ code for LaTeX
 DrawTEX is a drawing canvas that cleans up hand-drawn sketches into exact
 shapes and generates TikZ code for LaTeX/Overleaf, with a live PDF preview.
CTRL

cat > "$PKG/DEBIAN/postinst" <<'SH'
#!/bin/sh
set -e
command -v update-desktop-database >/dev/null && update-desktop-database -q /usr/share/applications || true
command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -q /usr/share/icons/hicolor || true
SH
cp "$PKG/DEBIAN/postinst" "$PKG/DEBIAN/postrm"
chmod 755 "$PKG/DEBIAN/postinst" "$PKG/DEBIAN/postrm"

mkdir -p "$OUT"
dpkg-deb --root-owner-group --build "$PKG" "$OUT/drawtex_${VERSION}_all.deb"
