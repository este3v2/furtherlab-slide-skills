#!/usr/bin/env bash
set -e
DEST="${1:-$HOME/.claude/skills}"
mkdir -p "$DEST"
for s in slide-ghost slide-stress slide-flow slide-bullets; do
  cp -R "$(dirname "$0")/skills/$s" "$DEST/"
  echo "installed $s -> $DEST/$s"
done
