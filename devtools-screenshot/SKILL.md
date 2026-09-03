---
name: devtools-screenshot
description: Use when taking screenshots during UI work, visual debugging, or design review. Captures via Chrome DevTools MCP, saves to iCloud organized by git branch.
user-invocable: true
allowed-tools: Bash(mkdir *), Bash(git rev-parse *), mcp__plugin_chrome-devtools-mcp_chrome-devtools__take_screenshot
argument-hint: "[name] [--full]"
---

# Chrome DevTools Screenshot

## Steps

### 1. Determine save path

```bash
# Get branch name (falls back to "no-branch" outside a git repo)
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "no-branch")
# Sanitize slashes in branch names: feature/foo-bar → feature-foo-bar
branch=${branch//\//-}

base=~/Library/Mobile Documents/com~apple~CloudDocs/claude-screenshots
mkdir -p "$base/$branch"
```

### 2. Capture screenshot directly as JPEG

Call `take_screenshot` with:
- `filePath`: `<base>/<branch>/<name>.jpg`
- `format`: `"jpeg"`
- `quality`: `70`
- `fullPage`: `true` only if `$ARGUMENTS` contains `--full`

No PNG conversion needed — the tool outputs JPEG natively.

### 3. Naming

- Use `$ARGUMENTS` (minus flags) if provided, otherwise choose a descriptive name
- Kebab-case, no timestamps (iCloud sorts by date)
- Examples: `story-creator-badge.jpg`, `login-form-error-state.jpg`

### 4. View inline

Use the `Read` tool on the saved JPEG to display it in conversation.
