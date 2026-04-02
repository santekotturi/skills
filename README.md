# Skills

Shared Claude Code skills by [@santekotturi](https://github.com/santekotturi).

## Install

```bash
git clone git@github.com:santekotturi/skills.git
cd skills
./install.sh
```

This symlinks each skill into `~/.claude/skills/` so Claude Code discovers them automatically.

## Uninstall

```bash
./uninstall.sh
```

## Skills

| Skill | Description |
|-------|-------------|
| `screenshot-to-figma` | Convert a UI screenshot into a Figma mockup using the Figma Plugin API and Lucide icons |

## Adding Skills

Drop a new folder with a `SKILL.md` file, then re-run `./install.sh`.
