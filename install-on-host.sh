#!/usr/bin/env bash
set -euo pipefail
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
# Prefer HERMES_HOME, then default profile
DEST_ROOT="${HERMES_HOME:-$HOME/.hermes}"
DEST="$DEST_ROOT/skills/slant3d-portals"
mkdir -p "$DEST"
cp -f "$SRC_DIR/SKILL.md" "$DEST/SKILL.md"
chmod 644 "$DEST/SKILL.md"
echo "Installed: $DEST/SKILL.md"
echo "Slash command: /slant3d-portals"
echo "Restart or start a new Hermes turn if the skill list was already cached."
