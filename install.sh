#!/bin/bash
# Install skills by symlinking each skill folder into ~/.claude/skills/
# Usage: ./install.sh
#
# For friends: clone this repo, then run this script.
#   git clone git@github.com:santekotturi/skills.git
#   cd skills
#   ./install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$HOME/.claude/skills"

mkdir -p "$TARGET_DIR"

installed=0
skipped=0

for skill_dir in "$SCRIPT_DIR"/*/; do
  skill_name="$(basename "$skill_dir")"

  # Skip non-skill directories
  if [ ! -f "$skill_dir/SKILL.md" ]; then
    continue
  fi

  target="$TARGET_DIR/$skill_name"

  if [ -L "$target" ]; then
    existing="$(readlink "$target")"
    if [ "$existing" = "$skill_dir" ] || [ "$existing" = "${skill_dir%/}" ]; then
      echo "  skip  $skill_name (already linked)"
      skipped=$((skipped + 1))
      continue
    else
      echo "  warn  $skill_name exists -> $existing (not overwriting)"
      skipped=$((skipped + 1))
      continue
    fi
  elif [ -e "$target" ]; then
    echo "  warn  $skill_name exists as a regular file/dir (not overwriting)"
    skipped=$((skipped + 1))
    continue
  fi

  ln -s "${skill_dir%/}" "$target"
  echo "  link  $skill_name -> $target"
  installed=$((installed + 1))
done

echo ""
echo "Done. $installed installed, $skipped skipped."
