#!/bin/bash
# Remove symlinks created by install.sh
# Usage: ./uninstall.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$HOME/.claude/skills"

removed=0

for skill_dir in "$SCRIPT_DIR"/*/; do
  skill_name="$(basename "$skill_dir")"

  if [ ! -f "$skill_dir/SKILL.md" ]; then
    continue
  fi

  target="$TARGET_DIR/$skill_name"

  if [ -L "$target" ]; then
    existing="$(readlink "$target")"
    if [ "$existing" = "$skill_dir" ] || [ "$existing" = "${skill_dir%/}" ]; then
      rm "$target"
      echo "  removed  $skill_name"
      removed=$((removed + 1))
    fi
  fi
done

echo ""
echo "Done. $removed removed."
