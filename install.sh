#!/bin/bash
# Install skills by symlinking each skill folder into the runtimes' skill dirs.
# Usage: ./install.sh
#
# Targets:
#   ~/.claude/skills  — Claude Code
#   ~/.agents/skills  — cross-runtime dir (Codex, Copilot CLI, Gemini CLI)
#
# For friends: clone this repo, then run this script.
#   git clone git@github.com:santekotturi/skills.git
#   cd skills
#   ./install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIRS=("$HOME/.claude/skills" "$HOME/.agents/skills")

# Resolve a path through any chain of symlinks (portable realpath).
resolve() {
  (cd -P "$1" 2>/dev/null && pwd)
}

installed=0
skipped=0

for TARGET_DIR in "${TARGET_DIRS[@]}"; do
  mkdir -p "$TARGET_DIR"
  echo "==> $TARGET_DIR"

  for skill_dir in "$SCRIPT_DIR"/*/; do
    skill_name="$(basename "$skill_dir")"

    # Skip non-skill directories
    if [ ! -f "$skill_dir/SKILL.md" ]; then
      continue
    fi

    target="$TARGET_DIR/$skill_name"
    repo_resolved="$(resolve "${skill_dir%/}")"

    if [ -L "$target" ] || [ -e "$target" ]; then
      # Already resolves to this repo's copy (directly or via a chain)? Fine.
      if [ "$(resolve "$target")" = "$repo_resolved" ]; then
        echo "  skip  $skill_name (already linked)"
        skipped=$((skipped + 1))
      else
        echo "  warn  $skill_name exists and points elsewhere (not overwriting)"
        skipped=$((skipped + 1))
      fi
      continue
    fi

    ln -s "${skill_dir%/}" "$target"
    echo "  link  $skill_name"
    installed=$((installed + 1))
  done
done

echo ""
echo "Done. $installed installed, $skipped skipped."
