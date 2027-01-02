---
name: sketch
description: "Use when sketching, comparing or refining interactive UI."
version: 1.0.1
author: Hermes Agent (adapted from gsd-build/get-shit-done)
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [sketch, mockup, design, ui, prototype, html, variants, exploration, wireframe, comparison]
    related_skills: [spike, claude-design, popular-web-designs, excalidraw]
---

# Sketch

## When to Use

Use this skill when the user wants to **see a design direction before committing**. Build a disposable, interactive HTML example for review, not shippable application code.

Load this when the user says things like "sketch this screen", "show me what X could look like", "compare layout A vs B", "give me 2-3 takes on this UI", "let me see some variants", "mockup this before I build".

## When NOT to use this

- User wants a production component — use `claude-design` or build it properly
- User wants a polished one-off HTML artifact (landing page, deck) — `claude-design`
- User wants a diagram — `excalidraw`, `architecture-diagram`
- The design is already settled and no demonstration is requested — do not reopen it. Implement only when separately authorized.

## Core method

Identify the decision → reuse the closest example → build only the requested alternatives or refinement → verify the exported file → show the decision in context.

### 1. Intake (skip if the user already gave you enough)

Before generating variants, identify three things from the request and the existing product where available. Ask only when a missing answer genuinely blocks the work:

1. **Feel.** "What should this feel like? Adjectives, emotions, a vibe." — *"calm, editorial, like Linear"* tells you more than *"minimal"*.
2. **References.** "What apps, sites, or products capture the feel you're imagining?" — actual references beat abstract descriptions.
3. **Core action.** "What's the single most important thing a user does on this screen?" — the variants should all serve this well; if they don't, they're just decoration.

For an existing app, inspect its source, actual workflows and project rules first; preserve existing behavior as context rather than treating it as an approved requirement. Inspect existing working mockups and their approval status before creating another: reuse a suitable sketch and patch only what changed, while marking superseded flows as obsolete so the artifact index cannot mislead readers. When an accepted interaction changes, update affected controls and instructions in the mockup itself, or label that mockup visibly as outdated as well as updating its index; a README-only caveat is invisible when a screenshot or HTML is opened directly. Regenerate any saved screenshot of the changed mockup and re-exercise its transitions so an old image or a stale event handler does not contradict the current design. Respect project stage gates and keep a design proposal separate from production implementation.

### 2. Variants

- **Open exploration:** deliver the requested count, otherwise 2–3 distinct directions. Use separate files only for independent experiences.
- **Controlled comparison:** for labels, affordances, typography, style or eligibility on one screen, deliver a side-by-side mobile PNG and one offline HTML with live switches from the same renderer. Keep the option letters, order, records and progress fixed. Derive status, counters and next action per rule. Keep selection, open disclosures, scroll and audio when the destination remains valid. Only an explicit reset or scenario change should restart the example. If the difference appears after an action, include a second PNG of that proposed transition.
- **Refinement:** preserve the selected direction and vary only what was requested. When exploring type and styling together, separate the font override from the visual preset, with a way back to that preset's defaults. Keep comparison tools outside the proposed product.
- **Hybrid:** map each element to its source variant, then deliver one composition on the same records, not another gallery. Remove obsolete pickers, handlers and competing breakpoint rules. Retain useful viewing controls. Show each defining detail where it actually appears; text scales are views of the same design.

Each variant should take a **different design stance**, not different pixel values. Three good variant axes:

- **Density:** compact / airy / ultra-dense (pick two contrasting poles)
- **Emphasis:** content-first / action-first / tool-first
- **Aesthetic:** editorial / utilitarian / playful
- **Layout:** single-column / sidebar / split-pane
- **Grounding:** card-based / bare-content / document-style

For an open-ended design exploration, pick one axis and pull apart from it; variants that differ only in accent color rarely test a meaningful design stance. When comparing a specific color, token, or interaction affordance, hold unrelated layout, copy, and styling constant so the decision is attributable to that choice. Carry previously accepted navigation and device context into both variants, and label omitted agreed elements as omitted rather than implying the new sketch supersedes them; a focused visual comparison is not approval to change adjacent behavior. For an opening control, show and exercise the same closed and open states in each option; label placeholder data and unimplemented actions. Treat approval as limited to the compared decision, not the entire interface. Label every swatch provisional until the user chooses.

**Variant naming:** describe the stance, not the number.

```
sketches/
├── 001-calm-editorial/
│   ├── index.html
│   └── README.md
├── 001-utilitarian-dense/
│   ├── index.html
│   └── README.md
└── 001-playful-split/
    ├── index.html
    └── README.md
```

### Graph and model workspaces

- Compare workspace arrangements on the same working example before styling them.
- Preserve the agreed routing rather than imposing curves. Keep view state out of semantic data.
- Put a property where its owner is edited. Apply the [per-field checks](references/graph-field-appearance.md).
- Adapt embedded surfaces to their container, not just the browser window. A narrow desktop host is not a phone and resizing is not an access-control decision. Test the actual viewing and editing roles separately. Use the [graph interaction and geometry checks](references/interaction-states.md#dependency-maps) before presenting the sketch.

### 3. Make them real HTML

Make the delivered comparison **one offline HTML file** when the options share a screen; export separate files only for independent design directions.

- Inline styles, scripts and required media. If typography drives the decision, embed the permitted font subsets and licenses rather than relying on locally installed faces. Verify the exported file without runtime network or sibling-file dependencies using the [offline asset and layout checks](references/responsive-comparisons.md#offline-assets-and-hybrid-layouts).
- Use the user's actual authorized material when available; use clearly marked illustrative content only for gaps.
- Patch long inline HTML/CSS/JS by unique fragment, not by round-tripping the full `read_file` output: individual lines may contain a synthetic `... [truncated]` even when the file looks complete. Check the final source for truncation markers and run real pointer clicks on adjacent nodes after edits; a browser can still load a broken layout with overlapping controls.
- Save visual changes to the source and reload before capturing. A screenshot of a browser-only edit cannot be reproduced from the attachment. For entry and recovery, playback or dependency maps, apply the [interaction-state checks](references/interaction-states.md). Check product-specific behavior against the active project's UX guidance.
- **Interactive**: links clickable, hovers real, at least one state transition (open/close, filter, toggle). A frozen static image is a worse spike than a sloppy animated one. Bind controls explicitly with `document.getElementById` or selectors instead of relying on element IDs as globals: an ID such as `open` can resolve to a browser function and silently break the prototype.
- Label invented content, simulated actions and missing API or persistence clearly. Keep unsettled limits and policy visibly open; even decorative examples can imply an unapproved requirement.
- For stateful controls, show instructions appropriate to the visible state and place relevant settings close to the control; an instruction for a later state can mislead before the action begins. Check the approved flow before naming a mode or offering a sketch: descriptions such as “second mode” can change with context. For thumb-operated mobile controls, compare placement for both hands and treat reach as unverified until tested on a device.
- For typography decisions, render the same screen, language, glyphs, data and selection at the proposed base size and an illustrative enlarged text size. Change text metrics, not screenshot zoom. Show equal-width panels side by side on wide screens and a working scale switch on narrow ones. Label the base proposal and the simulated enlargement separately; ask about the base, not which zoom level wins. Deliver a readable comparison PNG plus the standalone HTML when attachments are supported. Use [Responsive comparisons](references/responsive-comparisons.md) to verify computed sizes and controls.
- Label mutually exclusive states as a comparison, not consecutive steps. Avoid shared actions invalid for one panel. Make pictured controls work or identify static examples. Once separate states have been reviewed, offer a coherent journey through them, marking skipped steps.
- Exercise the visible action and compare its destination with the proposed after-state: retained content, feedback, controls, caption and instructions. Verify computed visibility after toggling `hidden`; author `display` rules can keep obsolete controls visible.

Open it in a browser. If it looks broken, fix it before showing the user.

**Verify variants visually — use Hermes' browser tools.** Don't just write HTML and hope it renders; load each variant and look at it:

Use the available browser tool to open each local HTML file, capture and visually inspect screenshots at both wide and narrow viewport sizes, check document scroll width against viewport width, and exercise the mockup's primary interaction. Set the mobile viewport, scroll to the target screen and capture it in the same browser run; do not assume emulation settings persist across separate browser connections. For role or state switchers, follow the [responsive comparison checks](references/responsive-comparisons.md) before capturing the clean board, which hides the demo controls. Recheck the affected viewport after each user-requested layout change; a correct scroll width alone cannot detect overlapping controls or misplaced labels. Align adjacent input and action controls to equal rendered height and baseline; verify their bounding rectangles at desktop and narrow widths because native input styling may differ from button styling. A desktop browser's system-font rendering is not a real Android font or device-legibility test. Verify keyboard focus order matches visual order after responsive CSS reordering: `order` or `display: contents` changes presentation but not DOM tab order.

**Default CSS reset + system font stack** for fast starts:

```html
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto,
                 "Helvetica Neue", Arial, sans-serif;
    -webkit-font-smoothing: antialiased;
    color: #1a1a1a;
    background: #fafafa;
    line-height: 1.5;
  }
</style>
```

### 4. Variant README

Each variant's `README.md` answers:

```markdown
## Variant: {stance name}

### Design stance
One sentence on the principle driving this variant.

### Key choices
- Layout: ...
- Typography: ...
- Color: ...
- Interaction: ...

### Trade-offs
- Strong at: ...
- Weak at: ...

### Best for
- The kind of user or use case this variant actually serves
```

### 5. Head-to-head

After all variants are built, present them as a comparison. Don't just list — **opinionate**:

```markdown
## Three takes on the home screen

| Dimension | Calm editorial | Utilitarian dense | Playful split |
|-----------|----------------|-------------------|---------------|
| Density   | Low            | High              | Medium        |
| Primary action visibility | Low | High | Medium |
| Scan-ability | High | Medium | Low |
| Feel | Calm, trusted | Sharp, tool-like | Inviting, energetic |

**My take:** Utilitarian dense for power users, calm editorial for content-forward audiences. Playful split is weakest — tries to do both and commits to neither.
```

Let the user pick a winner, or combine two into a hybrid, or ask for another round.

## Theming (when the project has a visual identity)

Reuse the project's existing theme. Share one token source during authoring, then inline the resolved CSS in each exported file. Keep tokens minimal:

```css
/* sketches/themes/tokens.css */
:root {
  --color-bg: #fafafa;
  --color-fg: #1a1a1a;
  --color-accent: #0066ff;
  --color-muted: #666;
  --radius: 8px;
  --font-display: "Inter", sans-serif;
  --font-body: -apple-system, BlinkMacSystemFont, sans-serif;
}
```

Don't over-tokenize a throwaway sketch — three colors and one font is usually enough.

## Interactivity bar

A sketch is interactive enough when the user can:

1. **Click a primary action** and something visible happens (state change, modal, toast, navigation feint)
2. **See one meaningful state transition** (filter a list, toggle a mode, open/close a panel)
3. **Hover recognizable affordances** (buttons, rows, tabs)

More than that is over-engineering a throwaway. Less than that is a screenshot.

## Frontier mode (picking what to sketch next)

If sketches already exist and the user says "what should I sketch next?":

- **Consistency gaps** — two winning variants from different sketches made independent choices that haven't been composed together yet
- **Unsketched screens** — referenced but never explored
- **State coverage** — happy path sketched, but not empty / loading / error / 1000-items
- **Responsive gaps** — validated at one viewport; does it hold at mobile / ultrawide?
- **Interaction patterns** — static layouts exist; transitions, drag, scroll behavior don't

Propose 2-4 named candidates. Let the user pick.

## Output

- Store mockups in the project-prescribed artifact location; otherwise use `sketches/` (or `.planning/sketches/` for GSD conventions) in the repo root
- Use `NNN-stance-name/index.html` + `README.md` per independent direction; keep a controlled comparison of one affordance together with its board and notes.
- Tell the user how to open them: `open sketches/001-calm-editorial/index.html` on macOS, `xdg-open` on Linux, `start` on Windows
- Promote only the accepted interaction, not every behavior the demonstration happens to include. In a documentation-stage review, record that scope, check the destination is unused, move the whole accepted bundle into the durable mockup directory and update inbound links in the index and companions. Verify relative links and anchors, then reopen the HTML from its new path and exercise the accepted transition. Leave unrelated decisions open and implementation gated. If the owner asks to continue, take the next unresolved decision from the live draft rather than reopening the accepted design.

Write the standalone HTML and README, then open it in the available browser and inspect screenshots at desktop and mobile widths. Report what was exercised, limitations, and how to open the artifact; attach a screenshot or file when the delivery channel supports it. Compare variants only when more than one was requested or produced.

## Attribution

Adapted from the GSD (Get Shit Done) project's `/gsd-sketch` workflow — MIT © 2025 Lex Christopherson ([gsd-build/get-shit-done](https://github.com/gsd-build/get-shit-done)). The upstream GSD repo is now **archived/unmaintained** on GitHub; the `get-shit-done-cc` npm package still installs (`npx get-shit-done-cc --hermes --global`) and ships persistent sketch state, theme/variant pattern references, and consistency-audit workflows, but treat it as an archived community project.
