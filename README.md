# Skills

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Shared [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skills by [@santekotturi](https://github.com/santekotturi).

## What are skills?

Skills are reusable instruction files that teach Claude Code how to handle specific workflows. Once installed, Claude automatically loads the right skill when it detects a matching task — no slash commands needed.

## Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code/overview) installed and working
- A `~/.claude/` directory (created automatically when you first run Claude Code)

## Install

```bash
# 1. Clone this repo anywhere you keep projects
git clone git@github.com:santekotturi/skills.git
cd skills

# 2. Run the install script
./install.sh
```

That's it. The script creates symlinks from this repo into `~/.claude/skills/` where Claude Code discovers them. Next time you start a Claude Code session, the skills will be available.

### Verify it worked

Start a new Claude Code session and look for the skills in the system reminder, or ask Claude:

```
What skills do you have available?
```

## Update

```bash
cd skills
git pull
```

Since skills are symlinked (not copied), pulling new changes takes effect immediately. No need to re-run install.

## Uninstall

```bash
cd skills
./uninstall.sh
```

This only removes the symlinks — your `~/.claude/skills/` directory and any other skills you have installed are left untouched.

## Skills

| Skill | Description | Requirements |
|-------|-------------|-------------|
| `screenshot-to-figma` | Convert a UI screenshot into a Figma mockup using the Figma Plugin API and Lucide icons | [Figma MCP server](https://github.com/nichochar/figma-mcp) connected |

### screenshot-to-figma

Paste a screenshot + a Figma file URL and Claude will:

1. Analyze the layout — sections, spacing, icons, typography
2. Fetch proper icons from [Lucide](https://lucide.dev) instead of drawing SVGs by hand
3. Build each section incrementally in Figma via the Plugin API
4. Validate spacing and layout with screenshots after each step

**Trigger phrases**: "recreate this in Figma", "make a Figma mockup of this screenshot", "build this UI in Figma"

## Troubleshooting

**Skills not showing up?**
- Make sure you've started a *new* Claude Code session after installing
- Check the symlink exists: `ls -la ~/.claude/skills/`
- Make sure each skill folder contains a `SKILL.md` file

**Permission denied on install.sh?**
```bash
chmod +x install.sh uninstall.sh
```

**Using HTTPS instead of SSH?**
```bash
git clone https://github.com/santekotturi/skills.git
```

## Security

The install script only creates symlinks — it does not execute any skill code, download anything, or modify existing files. You can audit exactly what it does:

- [`install.sh`](install.sh) — creates symlinks into `~/.claude/skills/`, never overwrites existing files
- [`uninstall.sh`](uninstall.sh) — removes only symlinks that point back to this repo

Skills themselves are markdown instruction files (`.md`). They contain no executable code — Claude Code reads them as reference documentation at runtime.

## Adding your own skills

1. Create a new folder in this repo with a `SKILL.md` file
2. Run `./install.sh` — it will link the new skill and skip existing ones
3. Commit and push to share with others

## License

[MIT](LICENSE)
