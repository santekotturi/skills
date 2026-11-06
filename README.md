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

That's it. The script creates symlinks from this repo into `~/.claude/skills/` (Claude Code) and `~/.agents/skills/` (the cross-runtime dir read by Codex, Copilot CLI, and Gemini CLI). Next time you start a session, the skills will be available. It never overwrites anything that already exists.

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

| Skill | Description |
|-------|-------------|
| `devtools-screenshot` | Screenshot workflows via Chrome DevTools MCP, saved to iCloud organized by git branch |
| `diagnosing-bugs` | Diagnosis loop for hard bugs and performance regressions |
| `domain-modeling` | Build and sharpen a project's domain model (CONTEXT.md, ADRs) |
| `find-skills` | Discover and install agent skills |
| `grilling` | Grill the user relentlessly about a plan, decision, or idea |
| `prototype` | Build a throwaway prototype to answer a design question |
| `remotion-best-practices` | Best practices for Remotion video creation in React |
| `research` | Investigate a question against high-trust primary sources, capture findings as Markdown |
| `screenshot-to-figma` | Convert a UI screenshot into a Figma mockup (needs a Figma MCP server connected) |
| `sentry-cli` | Using the Sentry CLI: issues, events, projects, auth |
| `setup-matt-pocock-skills` | Configure a repo for the engineering skills (issue tracker, triage labels, domain docs) |
| `to-tickets` | Break a plan or spec into tracer-bullet tickets with blocking relationships |
| `unslop` | Cut AI tells from any writing; blends ASD-STE100 technical precision with human voice |
| `vercel-react-best-practices` | React/Next.js performance guidelines from Vercel Engineering |
| `wayfinder` | Plan work bigger than one agent session as a shared map of decision tickets |
| `writing-for-agents` | Writing documents for agents (skills, AGENTS.md, CLAUDE.md) |

### Provenance

Not all of these are mine. `remotion-best-practices` is Remotion's official skill, `vercel-react-best-practices` is Vercel's, `sentry-cli` is Sentry's, and several of the engineering-process skills (`diagnosing-bugs`, `domain-modeling`, `grilling`, `prototype`, `research`, `to-tickets`, `wayfinder`, `writing-for-agents`, `find-skills`, `setup-matt-pocock-skills`) come from Matt Pocock's skills collection. `babysit-pr`, `council`, `file-pr`, `full-send`, `full-stop`, `leaving-pr-comments`, `modernize`, `sol-loop` and `takeover` come from Theo Browne's [tstack](https://github.com/t3dotgg/tstack) (MIT). They're vendored here (some with local edits) so one clone sets up a whole machine; upstream credit belongs to their authors.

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

Skills themselves are markdown instruction files (`.md`). Most contain no executable code — Claude Code reads them as reference documentation at runtime. The exception is `babysit-pr/scripts/pr-wait`, a Python script that polls a PR through the `gh` CLI and keeps state in `~/.local/state/pr-wait/`.

## Adding your own skills

1. Create a new folder in this repo with a `SKILL.md` file
2. Run `./install.sh` — it will link the new skill and skip existing ones
3. Commit and push to share with others

## License

[MIT](LICENSE)
