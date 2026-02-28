#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DESTDIR="${DESTDIR:-/usr/local}"
BIN_DIR="$DESTDIR/bin"

echo "Installing to $BIN_DIR..."

install -m 755 "$SCRIPT_DIR/aes-encrypt.sh" "$BIN_DIR/aes-encrypt"
ln -sf "$BIN_DIR/aes-encrypt" "$BIN_DIR/aes-decrypt"
ln -sf "$BIN_DIR/aes-encrypt" "$BIN_DIR/aes-view"

echo "Done: aes-encrypt, aes-decrypt, and aes-view are now available."
