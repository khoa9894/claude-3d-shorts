#!/usr/bin/env bash
# Copies the skills into ~/.claude/skills/
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills"
for s in "$here"/skills/*/; do
  name="$(basename "$s")"
  rm -rf "$HOME/.claude/skills/$name"
  cp -R "$s" "$HOME/.claude/skills/$name"
  echo "installed: $name"
done
