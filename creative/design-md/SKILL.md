---
name: design-md
description: Author/validate/export Google's DESIGN.md token spec files.
version: 1.0.0
author: Hermes Agent
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [design, design-system, tokens, ui, accessibility, wcag, tailwind, dtcg, google]
    related_skills: [popular-web-designs, claude-design, excalidraw, architecture-diagram]
---

# DESIGN.md Skill

DESIGN.md is Google's open spec (Apache-2.0, `google-labs-code/design.md`) for
describing a visual identity to coding agents. One file combines:

- **YAML front matter** — machine-readable design tokens (normative values)
- **Markdown body** — human-readable rationale, organized into canonical sections

Tokens give exact values. Prose tells agents *why* those values exist and how to
apply them. The CLI (`npx @google/design.md`) lints structure + WCAG contrast,
diffs versions for regressions, and exports to Tailwind or W3C DTCG JSON.

## When to use this skill

- User asks for a DESIGN.md file, design tokens, or a design system spec
- User wants consistent UI/brand across multiple projects or tools
- User pastes an existing DESIGN.md and asks to lint, diff, export, or extend it
- User asks to port a style guide into a format agents can consume
- User wants contrast / WCAG accessibility validation on their color palette

For purely visual inspiration or layout examples, use `popular-web-designs`
instead. For *process and taste* when designing a one-off HTML artifact
from scratch (prototype, deck, landing page, component lab), use
`claude-design`. This skill is for the *formal spec file* itself.

## File anatomy

```md
---
version: alpha
name: Heritage
description: Architectural minimalism meets journalistic gravitas.
colors:
  primary: "#1A1C1E"
  secondary: "#6C7278"
  tertiary: "#B8422E"
  neutral: "#F7F5F2"
typography:
  h1:
    fontFamily: Public Sans
    fontSize: 3rem
    fontWeight: 700
    lineHeight: 1.1
    letterSpacing: "-0.02em"
  body-md:
    fontFamily: Public Sans
    fontSize: 1rem
rounded:
  sm: 4px
  md: 8px
  lg: 16px
spacing:
  sm: 8px
  md: 16px
  lg: 24px
components:
  button-primary:
    backgroundColor: "{colors.tertiary}"
    textColor: "#FFFFFF"
    rounded: "{rounded.sm}"
    padding: 12px
  button-primary-hover:
    backgroundColor: "{colors.primary}"
---

## Overview

Architectural Minimalism meets Journalistic Gravitas...

## Colors

- **Primary (#1A1C1E):** Deep ink for headlines and core text.
- **Tertiary (#B8422E):** "Boston Clay" — the sole driver for interaction.

## Typography

Public Sans for everything except small all-caps labels...

## Components

`button-primary` is the only high-emphasis action on a page...
```

## Token types

| Type | Format | Example |
|------|--------|---------|
| Color | `#` + hex (sRGB) | `"#1A1C1E"` |
| Dimension | number + unit (`px`, `em`, `rem`) | `48px`, `-0.02em` |
| Token reference | `{path.to.token}` | `{colors.primary}` |
| Typography | object with `fontFamily`, `fontSize`, `fontWeight`, `lineHeight`, `letterSpacing`, `fontFeature`, `fontVariation` | see above |

Component property whitelist: `backgroundColor`, `textColor`, `typography`,
`rounded`, `padding`, `size`, `height`, `width`. Variants (hover, active,
pressed) are **separate component entries** with related key names
(`button-primary-hover`), not nested.

## Canonical section order

Sections are optional, but present ones MUST appear in this order. Duplicate
headings reject the file.

1. Overview (alias: Brand & Style)
2. Colors
3. Typography
4. Layout (alias: Layout & Spacing)
5. Elevation & Depth (alias: Elevation)
6. Shapes
7. Components
8. Do's and Don'ts

Unknown sections are preserved, not errored. Unknown token names are accepted
if the value type is valid. Unknown component properties produce a warning.

## Workflow: authoring a new DESIGN.md

1. **Establish the direction and approval state.** Ask or infer the brand tone,
   accent and typography direction, but distinguish a provisional direction
   from approved exact token values. Do not turn illustrative mockup colors,
   fonts or dimensions into normative tokens without agreement.
2. **Write `DESIGN.md`** at the path prescribed by the active workflow, using
   `write_file`. Include `name:` and `colors:`; if exact colors remain undecided,
   a clearly labelled draft may keep `colors: {}` and enumerate open choices.
   Never present an incomplete draft as a validated, implementation-ready system.
3. **Use token references** (`{colors.primary}`) in components once the
   referenced tokens exist, instead of re-typing hex values. For embeddable
   diagrams, document the host's styling options separately from semantic
   invariants. Allow palette and per-type colors, typography, spacing, density,
   corner radii, canvas, grid and edge styling to vary by theme without
   redefining status symbols, logical operators or arrow meaning. Separate
   type fill, status, selection and focus tokens so a type override cannot
   recolor all four. Record approved customization rights without choosing a
   storage mechanism or public API.
4. **Compare and validate before promotion.** When choosing a color, show candidate palettes on the same representative screen and illustration so the user can compare them without layout changes. If calculating contrast before the full token system exists, name the exact foreground/background pairs tested and do not describe the entire palette or interface as validated. Lint the completed DESIGN.md (see below) before claiming structural or contrast validation; disclose remaining gaps and fix broken references or contrast findings before final approval.
5. **Export only when requested or authorized by the active workflow.** Do not
   introduce Tailwind/DTCG implementation artifacts into a design-only phase.

## Check state and overlay contrast

1. Read the actual color tokens and component rules. List the pairs carrying meaning: text against surface, selection cue against its fill, fill against its surroundings, and focus outline against adjacent colors. A legible numeral does not prove its selection is distinguishable. If the fill is subtle, test a separate symbol before changing an approved palette.
2. In `execute_code`, normalize sRGB channels to 0–1. For ordinary source-over compositing in encoded sRGB, calculate each backing channel as `a * overlay + (1 - a) * backdrop` **before** linearization. For white text on black backing over white, the channel is `1 - a`. Use the least opaque point under the content, not the gradient endpoint. State the compositing assumption; do not substitute this model for rendered measurements when blending differs.
3. Linearize each channel with `c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4`. Calculate relative luminance `L = 0.2126*r + 0.7152*g + 0.0722*b` and ratio `(max(L1, L2) + 0.05) / (min(L1, L2) + 0.05)`. Compare unrounded values to the agreed criterion for that role; round only for display. Distinguish text size and weight from non-text state cues. Token lint alone does not cover a changing backdrop.
4. For editable palettes, distinguish the chosen seed color from the rendered fill, border and text. Read `getComputedStyle` for each text role and its actual backing surface after changing the seed in both themes. Test presets, near-black, near-white, saturated inputs and matching colors across types. Report the weakest measured pair with its theme and input; a sample does not guarantee all custom colors. If arbitrary colors must meet a contrast floor, require a runtime guard or constrain the permitted range.

## Workflow: lint / diff / export

The CLI is `@google/design.md` (Node). Use `npx` — no global install needed.

```bash
# Validate structure + token references + WCAG contrast
npx -y @google/design.md lint DESIGN.md

# Compare two versions, fail on regression (exit 1 = regression)
npx -y @google/design.md diff DESIGN.md DESIGN-v2.md

# Export to Tailwind theme JSON
npx -y @google/design.md export --format tailwind DESIGN.md > tailwind.theme.json

# Export to W3C DTCG (Design Tokens Format Module) JSON
npx -y @google/design.md export --format dtcg DESIGN.md > tokens.json

# Print the spec itself — useful when injecting into an agent prompt
npx -y @google/design.md spec --rules-only --format json
```

All commands accept `-` for stdin. `lint` returns exit 1 on errors. Use the
`--format json` flag and parse the output if you need to report findings
structurally. Require a nonempty, parseable lint report as well as a successful
exit before claiming validation; an empty exit-zero response is inconclusive.
If the CLI report cannot be obtained, disclose that and label any independently
calculated contrast as limited to the exact foreground/background pairs tested.

### Lint rule reference (what the 7 rules catch)

- `broken-ref` (error) — `{colors.missing}` points at a non-existent token
- `duplicate-section` (error) — same `## Heading` appears twice
- `invalid-color`, `invalid-dimension`, `invalid-typography` (error)
- `wcag-contrast` (warning/info) — component `textColor` vs `backgroundColor`
  ratio against WCAG AA (4.5:1) and AAA (7:1)
- `unknown-component-property` (warning) — outside the whitelist above

When the user cares about accessibility, call this out explicitly in your
summary — WCAG findings are the most load-bearing reason to use the CLI.

## Pitfalls

- **Don't nest component variants.** `button-primary.hover` is wrong;
  `button-primary-hover` as a sibling key is right.
- **Hex colors must be quoted strings.** YAML will otherwise choke on `#` or
  truncate values like `#1A1C1E` oddly.
- **Negative dimensions need quotes too.** `letterSpacing: -0.02em` parses as
  a YAML flow — write `letterSpacing: "-0.02em"`.
- **Section order is enforced.** If the user gives you prose in a random order,
  reorder it to match the canonical list before saving.
- **`version: alpha` is the current spec version** (as of Apr 2026). The spec
  is marked alpha — watch for breaking changes.
- **Token references resolve by dotted path.** `{colors.primary}` works;
  `{primary}` does not.

## Spec source of truth

- Repo: https://github.com/google-labs-code/design.md (Apache-2.0)
- CLI: `@google/design.md` on npm
- License of generated DESIGN.md files: whatever the user's project uses;
  the spec itself is Apache-2.0.
