#!/bin/bash
# Remove symlinks created by install.sh
# Usage: ./uninstall.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIRS=("$HOME/.claude/skills" "$HOME/.agents/skills")

resolve() {
  (cd -P "$1" 2>/dev/null && pwd)
}

removed=0

for TARGET_DIR in "${TARGET_DIRS[@]}"; do
  [ -d "$TARGET_DIR" ] || continue

  for skill_dir in "$SCRIPT_DIR"/*/; do
    skill_name="$(basename "$skill_dir")"

    if [ ! -f "$skill_dir/SKILL.md" ]; then
      continue
    fi

    target="$TARGET_DIR/$skill_name"

    # Only remove symlinks that resolve back to this repo's copy.
    if [ -L "$target" ] && [ "$(resolve "$target")" = "$(resolve "${skill_dir%/}")" ]; then
      rm "$target"
      echo "  removed  $target"
      removed=$((removed + 1))
    fi
  done
done

echo ""
echo "Done. $removed removed."
