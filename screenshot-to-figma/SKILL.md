---
name: screenshot-to-figma
description: Use when converting a screenshot, mockup, or UI reference image into a Figma design. Triggers on requests like "recreate this in Figma", "make a Figma mockup of this screenshot", "build this UI in Figma", or when a user pastes a screenshot with a Figma file URL.
---

# Screenshot to Figma Mockup

Convert a UI screenshot into a structured Figma mockup using the Figma Plugin API and Lucide icons.

## Overview

Analyze a reference image, decompose it into layout sections, build each section incrementally in Figma, and source all icons from Lucide rather than drawing SVGs by hand. Validate spacing and layout with screenshots after each section.

## Prerequisites

- Figma MCP server connected (`mcp__plugin_figma_figma__*` tools available)
- User provides: a screenshot/image + a Figma file URL with target page/node
- Load both `figma:figma-use` and `figma:figma-generate-design` skills before any `use_figma` call

## Workflow

### Step 1: Analyze the Screenshot

Before touching Figma, fully decompose the image:

1. **Identify device frame** — mobile (390-430px) vs tablet vs desktop. Note status bar style (iOS/Android).
2. **Map layout sections top-to-bottom:**
   - Status bar (time, signal, wifi, battery)
   - Header/navigation (tabs, filters, actions)
   - Content area (grid type, card shapes, scroll behavior)
   - Bottom navigation (icon count, active state)
   - Branding/footer elements
3. **Catalog every icon** — list each icon by purpose (e.g., "filter button = magic wand with sparkles", "nav tab 1 = open envelope"). Be specific about the visual, don't guess.
4. **Note spacing patterns** — padding, gaps between columns, card corner radii, relative card heights in masonry layouts.

### Step 2: Discover the Figma File

Before creating anything:

1. **`get_metadata`** on the target node to understand existing content.
2. **`search_design_system`** for components, variables, and styles. Run multiple queries (buttons, cards, colors, spacing, text styles).
3. **`use_figma`** to list pages and top-level frames — understand file conventions.
4. **Reuse design system assets** when available. Only build from scratch when the design system doesn't cover what you need.

### Step 3: Fetch Icons from Lucide

**Never hand-draw SVG icons.** Always fetch from Lucide.

1. **Reason about each icon** — match the visual in the screenshot to a Lucide icon name:

   | Visual in Screenshot | Lucide Icon Name |
   |---------------------|-----------------|
   | Magic wand with stars | `wand-sparkles` |
   | Three horizontal dots | `ellipsis` |
   | Magnifying glass | `search` |
   | Person silhouette | `user` |
   | Chat bubble | `message-circle` |
   | Plus sign | `plus` |
   | Open envelope | `mail-open` |
   | Signal bars | `signal` |
   | WiFi arcs | `wifi` |

2. **Fetch SVG data** from `https://lucide.dev/api/icons/{icon-name}` using WebFetch.
3. **All Lucide icons** use viewBox `0 0 24 24`, `stroke-width="2"`, `stroke-linecap="round"`, `stroke-linejoin="round"`.
4. **For filled/active icons**, add `fill="black"` to the SVG element.

### Step 4: Build Incrementally in Figma

**One section per `use_figma` call. Never build the entire screen in one script.**

```
Call 1: Create wrapper frame (device size, auto-layout VERTICAL, clip content)
        → return wrapperId

Call 2: Build status bar (time text + signal/wifi/battery icons via SVG)
        → return sectionId

Call 3: Build header (tabs + filter icon)
        → return sectionId

Call 4: Build content area (grid columns, cards with placeholder fills)
        → return sectionId

Call 5: Build bottom nav (Lucide icon SVGs in auto-layout)
        → return sectionId
```

**Key patterns:**
- Use `figma.createNodeFromSvg(svgString)` to insert Lucide icons
- Use auto-layout with spacers (`layoutSizingHorizontal = "FILL"`) to push elements apart
- Set `layoutSizingHorizontal = "FILL"` AFTER `parent.appendChild(child)`
- Use placeholder solid fills for image cards (match approximate tones from screenshot)
- Return all created node IDs from every call

### Step 5: Validate After Each Section

After each `use_figma` call:

1. **`get_screenshot`** of the section node — check for:
   - Clipped/cropped text
   - Overlapping elements
   - Wrong icon rendering
   - Incorrect spacing
2. **`get_screenshot`** of the full wrapper — check overall composition.
3. **Fix issues with targeted `use_figma` calls** — don't rebuild entire sections.

### Step 6: Spacing and Layout Review

After all sections are built, do a final comparison:

1. Screenshot the full mockup.
2. Compare side-by-side with the reference image mentally.
3. Check:
   - Status bar: time on far left, indicators on far right
   - Header: tabs left-aligned, action button right-aligned
   - Content grid: consistent gutters, card radii, masonry stagger
   - Bottom nav: icons evenly distributed
4. Fix any spacing issues (padding, FILL spacers, itemSpacing).

## iOS Status Bar Pattern

For iOS-style status bars, build these elements:

| Element | Implementation |
|---------|---------------|
| Time | Text node, Inter Semi Bold 17px |
| Signal | 4 rectangles with increasing heights (4/6/9/12px), 1.5px gap, aligned bottom |
| WiFi | Lucide `wifi` SVG, 16x12px |
| Battery | Rectangle outline (24x12, cornerRadius 3, stroke 1.5) + fill rectangle inside + small tip nub |

Use `SPACE_BETWEEN` or a FILL spacer to push time left and indicators right.

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Drawing icons as shapes/text | Fetch from Lucide API instead |
| Building entire screen in one `use_figma` | One section per call, validate between |
| Spacer not set to FILL | Set `layoutSizingHorizontal = "FILL"` after appending |
| Icons too small/large | Lucide default is 24x24; resize to match context (16-26px typical) |
| Forgetting `loadFontAsync` | Must call before any text property changes |
| Hardcoding colors when design system has variables | Search design system first, fall back to hex only when needed |
| Not returning node IDs | Always return `{ createdNodeIds, mutatedNodeIds }` |
