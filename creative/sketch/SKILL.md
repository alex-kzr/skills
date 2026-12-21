---
name: sketch
description: "Throwaway HTML mockups: 2-3 design variants to compare."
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

## If the user has the full GSD system installed

If `gsd-sketch` shows up as a sibling skill (installed via `npx get-shit-done-cc --hermes`), you can use **`gsd-sketch`** for the fuller workflow: persistent `.planning/sketches/` with MANIFEST, frontier mode analysis, consistency audits across past sketches, and integration with the rest of GSD. This skill is the lightweight standalone version — one-off sketching without the state machinery.

> **Note:** The upstream GSD project ([gsd-build/get-shit-done](https://github.com/gsd-build/get-shit-done)) is **archived / no longer maintained** on GitHub. The npm package (`get-shit-done-cc`) still installs, but treat it as an archived community project — this standalone `sketch` skill is the maintained path and needs nothing extra.

## Core method

```
intake  →  variants  →  head-to-head  →  pick winner (or iterate)
```

### 1. Intake (skip if the user already gave you enough)

Before generating variants, identify three things from the request and the existing product where available. Ask only when a missing answer genuinely blocks the work:

1. **Feel.** "What should this feel like? Adjectives, emotions, a vibe." — *"calm, editorial, like Linear"* tells you more than *"minimal"*.
2. **References.** "What apps, sites, or products capture the feel you're imagining?" — actual references beat abstract descriptions.
3. **Core action.** "What's the single most important thing a user does on this screen?" — the variants should all serve this well; if they don't, they're just decoration.

For an existing app, inspect its source, actual workflows and project rules first; preserve existing behavior as context rather than treating it as an approved requirement. Inspect existing working mockups and their approval status before creating another: reuse a suitable sketch and patch only what changed, while marking superseded flows as obsolete so the artifact index cannot mislead readers. When an accepted interaction changes, update affected controls and instructions in the mockup itself, or label that mockup visibly as outdated as well as updating its index; a README-only caveat is invisible when a screenshot or HTML is opened directly. Regenerate any saved screenshot of the changed mockup and re-exercise its transitions so an old image or a stale event handler does not contradict the current design. Respect project stage gates and keep a design proposal separate from production implementation.

### 2. Variants

Produce the requested number of variants; default to **2–3** for an open-ended comparison. Build distinct design directions as separate standalone files. For alternative labels, affordances or eligibility rules on the same screen, give this user a side-by-side mobile PNG and one self-contained HTML with a live switch, both from the same renderer. Keep the proposed option letters and order. Hold the underlying records and progress constant; recalculate each rule’s status, counter and next action instead of switching to a different example. Preserve selection, scroll and audio when the destination remains valid. Keep reset separate. When the difference only becomes clear after an action, add a second PNG showing the transition, labelled as a proposed path rather than a chosen rule. For a request to see a pending visual choice, show that one proposal in context rather than inventing competing redesigns. Different text scales of the same proposal belong in one comparison, not separate design directions.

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

### 3. Make them real HTML

Make the delivered comparison **one offline HTML file** when the options share a screen; export separate files only for independent design directions.

- Inline styles, scripts and required media. Use system fonts or embed permitted local fonts. Avoid runtime CDN, font and sibling-file requests: the user may open the attachment without the project folder or a network connection.
- Use the user's actual authorized material when available; use clearly marked illustrative content only for gaps. Keep technical and simulation labels outside the learner's conversation.
- For this user's spoken exercises, show the decision point in a readable comparison PNG and attach the standalone HTML. Use the same render function for board and interactive states; persist any browser-only visual changes in the HTML and reload it before capturing, or the approved screenshot may be impossible to reproduce. In role comparisons, switch roles on narrow screens and check each role's visible text and replay controls before submission, after cancellation and after sending: a model for imitation must stay available, but a recall task must not reveal the learner's answer early.
- For imitation feedback, compare the same utterance across outcomes: a correct phrase with pronunciation advice still allows advancing; mark an omitted or substituted word with a red underline, explain it and offer retry; use a neutral information cue for unrecognized speech, not a learner-error marker. Keep model replay available after each outcome. When feedback has already been given per phrase, use a motivating illustration of the familiar characters, a short completion heading and the agreed next actions instead of an acceptance count or repeated phrase list. Do not replace a separately approved reading or dialogue ending.
- **Interactive**: links clickable, hovers real, at least one state transition (open/close, filter, toggle). A frozen static image is a worse spike than a sloppy animated one. Bind controls explicitly with `document.getElementById` or selectors instead of relying on element IDs as globals: an ID such as `open` can resolve to a browser function and silently break the prototype.
- Label invented content, simulated actions and any missing API or persistence clearly; do not imply a prototype exercises real application data. For authentication sketches, leave code format, expiry, retry limits and resend timing visibly unspecified until agreed; even a fixed-length masked example, decorative slots or countdown can imply an unapproved requirement. Once input rules are agreed, update all displayed states, including retry and expired-code states, so their examples and action availability remain consistent.
- For an agreed code-entry interaction, exercise empty, incomplete and complete example input, including a whole-code insertion; verify the helper text and action state change correctly and that checking starts only at the agreed trigger. Show the incomplete state at mobile width and label verification and message delivery as simulated; visual approval does not verify a real keyboard, authentication or backend.
- For stateful controls, show instructions appropriate to the visible state and place relevant settings close to the control; an instruction for a later state can mislead before the action begins. Check the approved flow before naming a mode or offering a sketch: descriptions such as “second mode” can change with context. For thumb-operated mobile controls, compare placement for both hands and treat reach as unverified until tested on a device.
- For typography decisions, render the same screen, language, glyphs, data and selection at the proposed base size and an illustrative enlarged text size. Change text metrics, not screenshot zoom. Show equal-width panels side by side on wide screens and a working scale switch on narrow ones. Label the base proposal and the simulated enlargement separately; ask about the base, not which zoom level wins. Deliver a readable comparison PNG plus the standalone HTML when attachments are supported. Use [Responsive comparisons](references/responsive-comparisons.md) to verify computed sizes and controls.
- For a media browser, keep the player stationary above an independently scrollable list. Change the recording in place without scrolling either the page or the list on selection. Exercise a selection well below the first screen using the [no-jump check](references/responsive-comparisons.md); a short list can hide an unwanted page jump. Verify the selected item remains identifiable beside the player after its row scrolls out of view.
- When showing mutually exclusive states together for comparison, label the composition as a comparison and avoid a shared action that would be invalid in one state; otherwise a visual sample can accidentally suggest an incorrect user flow. After reviewing separate interaction states, offer a coherent end-to-end sketch that reuses the agreed states and labels any simulated or skipped steps; exercise transitions against the separately shown destination so an apparently complete journey does not conceal inconsistent controls or content. Make pictured controls perform their shown transitions when feasible; if a separate demo alone is interactive, explicitly label the comparison controls as illustrative and do not claim their placement or taps were tested. Exercise the action and compare its actual resulting screen with the adjacent proposed after-state, including messages, feedback, controls and retained content; update the changed panel's caption and state-specific instructions too so they do not mislabel the new state. Verify computed visibility after toggling `hidden`: author `display` rules can override the browser's default hidden styling, leaving an obsolete control visible. Check that feedback and available controls agree in every example, reuse the agreed primary control rather than inventing a duplicate retry action, and mark unsettled handling as illustrative rather than silently defining deletion or retention. For per-utterance quality indicators, put each indicator and its details control beside the corresponding utterance, supplement color with a text or symbol, and exercise every example's details to verify the right phrase and feedback are shown; label illustrative shades and scoring criteria as provisional. When the requested design puts only the color stripe inside a message bubble and its assessment text and details control outside, preserve that boundary in the markup and verify it visually and by DOM containment at wide and mobile widths; moving the entire feedback control into the bubble changes the requested layout. If the stripe must be the bubble's bottom edge, compare its bounding rectangle with the bubble's bottom, left and right edges at both widths, then inspect the rounded corners visually; an inset stripe is not a border. For speech replay sketches, show a control next to each eligible utterance, label simulated playback explicitly, and exercise it after the retry transition; acceptance of button placement does not verify audio availability or retention. When a play/pause button changes its visible icon, update and verify its accessible name for the next action as well, because a static playback label misleads screen-reader users. If asked to show this otherwise invisible behavior, compare the two states with clearly labelled accessible names outside the mock interface, explicitly explain that those labels are not visible in the app, and exercise the live button through play and pause; distinguish browser attribute checks from actual screen-reader or device testing. Before sketching a completed conversation, check the agreed recording-retention boundary and render replay controls only while recordings remain available; omit and label unrelated history rather than implying audio survives deletion. When playback and time are simulated, test the state transitions separately and do not imply the demo verified actual sound, resumption position or completion.
- For reminder-settings sketches, show editable time windows and a daily maximum without implying sample values are defaults or settling limits, overlaps, overnight windows, and permission behavior. If both common and weekday-specific schedules are proposed, retain each day's illustrative edits while switching in the mock, exercise switching days and modes, and label that temporary demo state separately from unapproved production persistence; show whether the sample quota is shared without assuming that scope is agreed. For denied notification permission, reuse the schedule context, state that the underlying activity remains available when required, and label navigation to device settings and editing as proposals until accepted. When presenting an in-app permission request and a device-settings fallback, label them as conditional alternatives, not consecutive steps; use a visibly illustrative system dialog, exercise simulated grant and denial with retained settings, and leave dismissal without a choice open unless separately shown. Verify current platform guidance but do not claim that the mock detects a real permission state, opens system settings, or reproduces a particular OS dialog. If editing is agreed to be disabled while saved settings survive, show the stored values, disable every editing control and save action, and provide a clearly external simulated permission-restoration control; exercise before/after disabled states, retained values and still-available navigation. Update the demo caption and instruction on transition, and visually inspect both states at wide and mobile widths so the restored screen is not mislabeled or stretched. Exercise adding and removing windows, renumbered labels, editing the limit, navigation affordances and save when enabled; disclose that external transitions, persistence and delivery are simulated and that browser-native time formatting is not an approved Android format.
- Sketch first-use empty states separately from returning-user empty states; if a nonessential dashboard block has nothing to show, offer to omit it until relevant rather than pointing to another empty destination. For a returning user's failed data restoration, distinguish the error from an empty account and compare retry, loading, repeated failure, and successful recovery without asserting that data was lost; label any controls that simulate outcomes as outside the app and exercise both branches. On a dedicated empty screen, explain what will appear and offer a useful next action. Keep each change local until the user accepts a broader rule.
- For a navigable dependency map, draw only intended edges and make the visible nodes themselves actionable when the proposed UX says they are; a separate demo button does not validate tapping a node. When illustrating insertion into an existing sequence, compare the same nodes before and after, label any assumed dependencies, and verify both the preserved node states and recalculated progress; vertical position alone must not imply a prerequisite. Exercise an affected node and its prerequisite in both states so a correct-looking line does not hide an incorrect detail. For locked nodes, derive the condition list, status and any dependency arrows from the same required IDs. Show both met and unmet conditions, link directly to the missing step, and test the [unlock and return path](references/responsive-comparisons.md#compare-prerequisite-rules). Keep access, starting the activity and earning credit distinct. Treat a request to draw options as exploration, not approval of the recommended dependency or its extension to other activities. If node interaction is not implemented, label that limitation before seeking feedback.

Open it in a browser. If it looks broken, fix it before showing the user.

**Verify variants visually — use Hermes' browser tools.** Don't just write HTML and hope it renders; load each variant and look at it:

Use the available browser tool to open each local HTML file, capture and visually inspect screenshots at both wide and narrow viewport sizes, check document scroll width against viewport width, and exercise the mockup's primary interaction. Set the mobile viewport, scroll to the target screen and capture it in the same browser run; do not assume emulation settings persist across separate browser connections. For role or state switchers, follow the [responsive comparison checks](references/responsive-comparisons.md) before capturing the clean board, which hides the demo controls. Recheck the affected viewport after each user-requested layout change; a correct scroll width alone cannot detect overlapping controls or misplaced labels. Align adjacent input and action controls to equal rendered height and baseline; verify their bounding rectangles at desktop and narrow widths because native input styling may differ from button styling. A desktop browser's system-font rendering is not a real Android font or device-legibility test. Verify keyboard focus order matches visual order after responsive CSS reordering: `order` or `display: contents` changes presentation but not DOM tab order. For a leave-confirmation dialog, exercise stay, confirmed exit, and normal completion separately; verify the unfinished item remains available without a completion message and that completion returns without an unnecessary warning.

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
- Keep exploratory variants disposable. When a design is accepted for a documentation-stage workflow, promote the agreed mockup into that workflow's durable design artifacts; never treat acceptance of a sketch as authorization to implement application code.

Write the standalone HTML and README, then open it in the available browser and inspect screenshots at desktop and mobile widths. Report what was exercised, limitations, and how to open the artifact; attach a screenshot or file when the delivery channel supports it. Compare variants only when more than one was requested or produced.

## Attribution

Adapted from the GSD (Get Shit Done) project's `/gsd-sketch` workflow — MIT © 2025 Lex Christopherson ([gsd-build/get-shit-done](https://github.com/gsd-build/get-shit-done)). The upstream GSD repo is now **archived/unmaintained** on GitHub; the `get-shit-done-cc` npm package still installs (`npx get-shit-done-cc --hermes --global`) and ships persistent sketch state, theme/variant pattern references, and consistency-audit workflows, but treat it as an archived community project.
