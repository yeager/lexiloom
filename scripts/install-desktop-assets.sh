#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/io.github.yeager.linguaedit.svg" "$destination/share/icons/hicolor/scalable/apps/io.github.yeager.linguaedit.svg"
install -Dm644 "$root/data/io.github.yeager.linguaedit.desktop" "$destination/share/applications/io.github.yeager.linguaedit.desktop"
