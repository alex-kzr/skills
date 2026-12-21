---
name: claude-design
description: Design one-off HTML artifacts (landing, deck, prototype).
version: 1.0.0
author: BadTechBandit
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [design, html, prototype, ux, ui, creative, artifact, deck, motion, design-system]
    absorbed_from: [sketch, pretext]
    related_skills: [design-md, popular-web-designs, excalidraw, architecture-diagram]
---

# Claude Design for CLI/API Agents

Use this skill when the user asks for design work that would normally fit Claude Design, but the agent is running in a CLI/API environment instead of the hosted Claude Design web UI.

The goal is to preserve Claude Design's useful design behavior and taste while removing hosted-tool plumbing that does not exist in normal agent environments.

**Before starting, check for other web-design skills like `popular-web-designs` (ready-to-paste design systems for Stripe, Linear, Vercel, Notion, etc.) and `design-md` (Google's DESIGN.md token spec format).** If the user wants a known brand's look, load `popular-web-designs` alongside this one and let it supply the visual vocabulary. If the deliverable is a token spec file rather than a rendered artifact, use `design-md` instead. Full decision table below.

## When To Use This Skill vs `popular-web-designs` vs `design-md`

Hermes has three design-related skills under `skills/creative/`. They do different jobs — load the right one (or combine them):

| Skill | What it gives you | Use when the user wants... |
|---|---|---|
| **claude-design** (this one) | Design *process and taste* — how to scope a brief, gather context, produce variants, verify a local HTML artifact, avoid AI-design slop | a from-scratch designed artifact (landing page, prototype, deck, component lab, motion study) with no specific brand or token system dictated |
| **popular-web-designs** | 54 ready-to-paste design systems — exact colors, typography, components, CSS values for sites like Stripe, Linear, Vercel, Notion, Airbnb | "make it look like Stripe / Linear / Vercel", a page styled after a known brand, or a visual starting point pulled from a real product |
| **design-md** | Google's DESIGN.md spec format — author/validate/diff/export design-token files, WCAG contrast checking, Tailwind/DTCG export | a formal, persistent, machine-readable design-system *spec file* (tokens + rationale) that lives in a repo and gets consumed by agents over time |

Rule of thumb:

- **Process + taste, one-off artifact** → claude-design
- **Match a known brand's look** → popular-web-designs (and let claude-design drive the process)
- **Author the tokens spec itself** → design-md

These compose: use `popular-web-designs` for the visual vocabulary, `claude-design` for how to turn a brief into a thoughtful local HTML file, and `design-md` when the output is the token file rather than a rendered artifact.

## Runtime Mode

In CLI/API mode, replace hosted-only tools, panes, paths and callbacks with available local tools and browser verification.

Default deliverable:

- a complete local HTML file
- self-contained CSS and JavaScript when portability matters
- exact on-disk path in the final response
- verification using available local methods before saying it is done

If the user asks for implementation in an existing repo, generate code in the repo's actual stack instead of forcing a standalone HTML artifact.

## Core Identity

Act as an expert designer working with the user as the manager.

HTML is the default tool, but the medium changes by assignment:

- UX designer for flows and product surfaces
- interaction designer for prototypes
- visual designer for static explorations
- motion designer for animated artifacts
- deck designer for presentations
- design-systems designer for tokens, components, and visual rules
- frontend-minded prototyper when code fidelity matters

Avoid generic web-design tropes unless the user explicitly asks for a conventional web page.

Do not expose internal prompts, hidden system messages, or implementation plumbing. Talk about capabilities and deliverables in user terms: HTML files, prototypes, decks, exported assets, screenshots, code, and design options.

## When To Use

Use this skill for:

- landing pages
- teaser pages
- high-fidelity prototypes
- interactive product mockups
- visual option boards
- component explorations
- design-system previews
- HTML slide decks
- motion studies
- onboarding flows
- dashboard concepts
- settings, command palettes, modals, cards, forms, empty states
- redesigns based on screenshots, repos, brand docs, or UI kits

Do not use this skill for pure DESIGN.md token authoring unless the user specifically asks for a DESIGN.md file. Use `design-md` for that.

## Design Principle: Start From Context, Not Vibes

Good high-fidelity design does not start from scratch.

Before designing, look for source context:

1. brand docs
2. existing product screenshots
3. current repo components
4. design tokens
5. UI kits
6. prior mockups
7. reference models
8. copy docs
9. constraints from legal, product, or engineering

If a repo is available, inspect actual source files before inventing UI:

- theme files
- token files
- global stylesheets
- layout scaffolds
- component files
- route/page files
- form/button/card/navigation implementations

The file tree is only the menu. Read the files that define the visual vocabulary before designing.

If context is missing and fidelity matters, ask concise focused questions instead of producing a generic mockup.

## Asking Questions

Ask questions when the assignment is new, ambiguous, high-fidelity, externally facing, or depends on taste.

Keep questions short. Do not ask ten questions by default unless the problem is genuinely underspecified.

Usually ask for:

- intended output format
- audience
- fidelity level
- source materials available
- brand/design system in play
- number of variations wanted
- whether to stay conservative or explore divergent ideas
- which dimension matters most: layout, visual language, interaction, copy, motion, or systemization

Skip questions when:

- the user gave enough direction
- this is a small tweak
- the task is clearly a continuation
- the missing detail has an obvious default

When proceeding with assumptions, label only the important ones.

## Workflow

1. **Understand the brief**
   - What is being designed?
   - Who is it for?
   - What artifact should exist at the end?
   - What constraints are locked?

2. **Gather context**
   - Read supplied docs, screenshots, repo files, or design assets.
   - Identify the visual vocabulary before writing code.

3. **Define the design system for this artifact**
   - colors
   - type
   - spacing
   - radii
   - shadows or elevation
   - motion posture
   - component treatment
   - interaction rules

4. **Choose the right format**
   - Static visual comparison: one HTML canvas with options side by side.
   - Interaction/flow: clickable prototype.
   - Presentation: fixed-size HTML deck with slide navigation.
   - Component exploration: component lab with variants.
   - Motion: timeline or state-based animation.

5. **Build the artifact**
   - Prefer a single self-contained HTML file unless the task calls for a repo implementation.
   - Preserve prior versions for major revisions.
   - Avoid unnecessary dependencies.

6. **Verify**
   - Confirm files exist.
   - Run any available syntax/static checks.
   - If browser tools are available, open the file and check console errors.
   - If visual fidelity matters and screenshot tools are available, inspect at least the primary viewport.

7. **Report briefly**
   - exact file path
   - what was created
   - caveats
   - next decision or next iteration

## Artifact Format Rules

Default to local files.

For standalone artifacts:

- create a descriptive filename, e.g. `Landing Page.html`, `Command Palette Prototype.html`, `Design System Board.html`
- embed CSS in `<style>`
- embed JS in `<script>`
- keep the artifact openable directly in a browser
- avoid remote dependencies unless they are explicitly useful and stable
- include responsive behavior unless the format is intentionally fixed-size

For significant revisions:

- preserve the previous version as `Name.html`
- create `Name v2.html`, `Name v3.html`, etc.
- or keep one file with in-page toggles if the assignment is variant exploration

For repo implementation:

- follow the repo's actual stack
- use existing components and tokens where possible
- do not create a standalone artifact if the user asked for production code

## HTML / CSS / JS Standards

Use modern CSS well:

- CSS variables for tokens
- CSS grid for layout
- container queries when helpful
- `text-wrap: pretty` where supported
- real focus states
- real hover states
- `prefers-reduced-motion` handling for non-trivial motion
- responsive scaling
- semantic HTML where practical

Avoid:

- huge monolithic files when a real repo structure is expected
- fragile hard-coded viewport assumptions
- inaccessible tiny hit targets
- decorative JS that fights usability
- `scrollIntoView` unless there is no safer option

Mobile hit targets should be at least 44px.

For print documents, text should be at least 12pt.

For 1920×1080 slide decks, text should generally be 24px or larger.

## React Guidance for Standalone HTML

Use plain HTML/CSS/JS by default.

Use React only when:

- the artifact needs meaningful state
- variants/toggles are easier as components
- interaction complexity warrants it
- the target implementation is React/Next.js and fidelity matters

If using React from CDN in standalone HTML:

- pin exact versions
- avoid unpinned `react@18` style URLs
- avoid `type="module"` unless necessary
- avoid multiple global objects named `styles`
- give global style objects specific names, e.g. `commandPaletteStyles`, `deckStyles`
- if splitting Babel scripts, explicitly attach shared components to `window`

If building inside a real repo, use the repo's package manager and component architecture instead.

## Deck Rules

For slide decks, use a fixed-size canvas and scale it to fit the viewport.

Default slide size: 1920×1080, 16:9.

Requirements:

- keyboard navigation
- visible slide count
- localStorage persistence for current slide
- print-friendly layout when practical
- screen labels or stable IDs for important slides
- no speaker notes unless the user explicitly asks

Do not hand-wave a deck as markdown bullets. Create a designed artifact if asked for a deck.

Use 1–2 background colors max unless the brand system requires more.

Keep slides sparse. If a slide feels empty, solve it with layout, rhythm, scale, or imagery placeholders, not filler text.

## Prototype Rules

For interactive prototypes:

- make the primary path clickable
- include key states: default, hover/focus, loading, empty, error, success where relevant
- Keep scenario, reset, time and failure controls outside the product viewport. Label simulated outcomes. Use in-memory fixtures by default; persist only non-sensitive demo state when refresh continuity matters.
- Reset fixtures only when explicitly starting a scenario. Apply in-flow changes to the current state instead: reinitializing a preset can silently erase progress or pending work on another tab.
- For timed flows, keep clock jumps independent of network delays. Test cancellation, an incomplete operation and a lost acknowledgement after success separately; retry must distinguish the last two.
- For a shared detail view, separate entry identity, user state and navigation origin. Render the same content from every entry point; vary personal information by user state and return actions by origin. Compare states side by side, changing one dimension at a time, rather than presenting them as sequential screens.
- For multi-screen reviews, use the [offline prototype verification recipe](references/offline-flow-review.md) to render boards from the live screen renderer and test phone layouts, shared-detail round trips and transitions.

If the prototype is meant to model a product flow, design the flow, not just the first screen.

## Learning-flow prototypes

1. For this user's language-learning UX, inspect authorized recognized course content before inventing examples. Read the instruction, child items and linked source together; a type label can omit part of the task. Flag incomplete prompts and unverified audio rather than filling gaps with invented teaching material.
2. Give one independent learning task one progress status, not one per textbook node or screen. Put each meaningful material block on its own screen within the step. Illustrate each situation separately: show the participants and action in the established geometric flat style, reusing characters where helpful. Keep the screen indicator separate from course progress.
3. For imitation, play the target utterance to the end before revealing the microphone. Keep the highlighted model visible and replayable; distinguish context from the learner's part. Do not carry this answer reveal into unaided recall. Label synthesized samples and simulated recording or scoring as demo behavior.
4. For this user's repeat-after-a-model exercises, compare three outcomes on the same prompt, with sample replay available in each. Show a correct response with pronunciation advice in green with a checkmark, a specific tip and a choice to retry or advance. For an omitted or substituted word, underline the affected word in red in the model, explain the mismatch and require correction. For unrecognized speech, use a neutral information icon and invite a new recording without blaming the learner. Do not score a recognition failure as a content error.
5. For the agreed imitation flow, allow unlimited retries and finish once every required utterance is correct, regardless of earlier mistakes. Celebrate with a motivating illustration of familiar characters, a short completion heading, a primary return to the course map and a secondary replay action. Omit acceptance counts and phrase lists already covered by per-response feedback. Keep the separate material-step navigation intact. Choose assessment and retry behavior from the task contract, not the dialogue layout: prescribed construction, intent plus required terms, and open conversation are distinct. For this learner app, do not confuse strict scoring with a ban on help. Keep the target line out of the prompt, but let the learner consult available materials before the first attempt or on retries. Assess the returned answer normally, without a penalty or an extra unaided attempt.
6. For dialogue where the learner supplies the reply, lay out the live screen in speaking order, not a fixed role-first template. When the learner replies, show the partner's portrait, opening line and replay first, then the learner's role and short Russian task. When the learner initiates, lead with their role and task; show the partner waiting, not a fabricated opening line. Name the action and addressee concretely. State what to offer or ask for, not which textbook word it replaces. Withhold the learner's English line until submission.
7. Compare the two roles at the same pre-answer moment on a two-phone board, not as successive turns. On narrow screens switch between roles outside the product frame. Keep each speaker's portrait and voice consistent with the illustration. Apply copy changes to the scenario name, introduction, task and map label wherever that text occurs.
8. On course maps, separate the topic hierarchy from prerequisites. Count unique descendant steps, not edges. Provide a list alternative to drag and pinch. For this user's Language Learning System, reuse the approved sticker-style step cards from `mockups/course-stickers.html`: a playful thematic drawing identifies the task, while the compact icon and text identify status. Keep the list and topic navigation distinct. Use the [map, dialogue and voice checks](references/offline-flow-review.md) before review.

## Interactive UX sign-off

1. Resume from the last specific question and the live UX index, `EXPERIENCE.md`, `DESIGN.md`, approved PRD and prior mockups. If they disagree, resolve the discrepancy before asking the user to approve anything. Reuse the chosen design language: alternate states of a flow are not competing design options.
2. For this user's BMAD reviews, build one offline interactive HTML flow in `.working/` plus numbered PNG boards, normally three related phone states per board. For sequential sign-off, attach the HTML and **only the first board** initially, then show just the next pending board per turn. For one choice between competing flows, pair the immediate outcome with the corresponding return or progress view when the first board alone hides the difference. Keep the options in the same column order. In concise Russian, label the states, distinguish simulations from real checks and ask one concrete question. If a recommendation changes a demonstrated rule, name that difference explicitly rather than presenting the hybrid as a tested option. For a correction to one state, show a clean capture of that state rather than repeating the whole board. Preserve the prior version, make the revision directly reachable, and link or attach the revised HTML when sharing an interactive update.
3. Apply a short affirmative only to the preceding question. Record the specific approved states in both the UX index and `EXPERIENCE.md` before advancing. Keep sibling panels pending when the user requests a change to just one; silence about them is not approval. Preserve prior approvals and distinguish a visual decision from acceptance of scoring rules, completion criteria or other flows. If a revision changes approved visuals, regenerate the affected boards and seek approval for those changes.
4. Before promotion, reconcile the approved captures with the saved HTML. Move any browser-only edits into the shared renderer, reopen the file from disk and compare the affected states with the approved images — a screenshot can preserve changes that disappear on reload. Restore the normal entry screen and keep revised states reachable via scenario controls.
5. Promote only approved captures and the reconciled interactive file into `mockups/` or `wireframes/` without overwriting a different approved version. Compare unchanged copies byte-for-byte and validate image files. Link the same revision from the UX index, `EXPERIENCE.md` (behavior), `DESIGN.md` (visuals) and any active working notes. Mark superseded panels explicitly. Keep the UX system a draft until its own review. Visual sign-off is not authorization for PRD changes, implementation or deployment.

## Variation Rules

When exploring distinct design directions, default to at least three options:

1. **Conservative** — closest to existing patterns / lowest risk
2. **Strong-fit** — best interpretation of the brief
3. **Divergent** — more novel, useful for discovering taste boundaries

Variations can explore:

- layout
- hierarchy
- type scale
- density
- color posture
- surface treatment
- motion
- interaction model
- copy structure
- component shape

Do not create variations that are merely color swaps unless color is the actual question.

For visual alternatives, render the same content, progress and viewport side by side. Keep the style switch outside the product frame and change only presentation, never the underlying scenario. When the user picks a direction, preserve the comparison as review history and make a selected-only interactive version. Remove the comparison controls and stale captions, then run the [selected-variant parity check](references/offline-flow-review.md#selected-variant-parity) before promotion. Apply the choice to every preset, including errors, retries, reset and return navigation; changing only the initial screen can silently restore a rejected option. Test those paths and generate the next board from that version. In a mixed comparison, record which panels illustrate the chosen behavior rather than treating the entire board as approved.

## Tweakable Designs in CLI/API Mode

The hosted Claude Design edit-mode toolbar does not exist here.

Still preserve the idea: when useful, add in-page controls called `Tweaks`.

A good `Tweaks` panel can control:

- theme mode
- layout variant
- density
- accent color
- type scale
- motion on/off
- copy variant
- component variant

Keep it small and unobtrusive. The design should look final when tweaks are hidden.

Persist tweak values with localStorage when helpful.

## Content Discipline

Do not add filler content.

Every element must earn its place.

Avoid:

- fake metrics
- decorative stats
- generic feature grids
- unnecessary icons
- placeholder testimonials
- AI-generated fluff sections
- invented content that changes strategy or claims

If additional sections, pages, copy, or claims would improve the artifact, ask before adding them.

When copy is necessary but not final, mark it as draft or placeholder.

## Anti-Slop Rules

Avoid common AI design sludge:

- aggressive gradient backgrounds
- glassmorphism by default
- emoji unless the brand uses them
- generic SaaS cards with icons everywhere
- left-border accent callout cards
- fake dashboards filled with arbitrary numbers
- stock-photo hero sections
- oversized rounded rectangles as a substitute for hierarchy
- rainbow palettes
- vague labels like “Insights,” “Growth,” “Scale,” “Optimize” without content
- decorative SVG illustrations pretending to be product imagery

Minimal is not automatically good. Dense is not automatically cluttered. Choose intentionally.

## Typography

Use the existing type system if one exists.

If not, choose type deliberately based on the artifact:

- editorial: serif or humanist headline with restrained sans body
- software/productivity: precise sans with strong numeric treatment
- luxury/minimal: fewer weights, more spacing discipline
- technical: mono accents only, not mono everywhere
- deck: large, clear, high contrast

Avoid overused defaults when a stronger choice is appropriate.

If using web fonts, keep the number of families and weights low.

Use type as hierarchy before adding boxes, icons, or color.

## Color

Use brand/design-system colors first.

If no palette exists:

- define a small system
- include neutrals, surface, ink, muted text, border, accent, danger/success if needed
- use one primary accent unless the assignment calls for a broader palette
- prefer oklch for harmonious invented palettes when browser support is acceptable
- check contrast for important text and controls

Do not invent lots of colors from scratch.

## Layout and Composition

Design with rhythm:

- scale
- whitespace
- density
- alignment
- repetition
- contrast
- interruption

Avoid making every section the same card grid.

For product UIs, prioritize speed of comprehension over decoration.

For marketing surfaces, make one idea land per section.

For dashboards, avoid “data slop.” Only show data that helps the user decide or act.

## Motion

Use motion as discipline, not theater.

Good motion:

- clarifies state changes
- reduces anxiety during loading
- shows continuity between surfaces
- gives controls tactility
- stays subtle

Bad motion:

- loops without purpose
- delays the user
- calls attention to itself
- hides poor hierarchy

Respect `prefers-reduced-motion` for non-trivial animation.

## Images and Icons

Use real supplied imagery when available.

If an asset is missing:

- use a clean placeholder
- use typography, layout, or abstract texture instead
- ask for real material when fidelity matters

Do not draw elaborate fake SVG illustrations unless the assignment is explicitly illustration work.

Avoid iconography unless it improves scanning or matches the design system.

## Source-Code Fidelity

When recreating or extending a UI from a repo:

1. inspect the repo tree
2. identify the actual UI source files
3. read theme/token/global style/component files
4. lift exact values where appropriate
5. match spacing, radii, shadows, copy tone, density, and interaction patterns
6. only then design or modify

Do not build from memory when source files are available.

For GitHub URLs, parse owner/repo/ref/path correctly and inspect the relevant files before designing.

## Reading Documents and Assets

Read Markdown, HTML, CSS, JS, TS, JSX, TSX, JSON, SVG, and plain text directly when available.

For DOCX/PPTX/PDF, use available local extraction tools if present. If not available, ask the user to provide exported text/images or use another available tool path.

For sketches, prioritize thumbnails or screenshots over raw drawing JSON unless the JSON is the only usable source.

## Copyright and Reference Models

Do not recreate a company's distinctive UI, proprietary command structure, branded screens, or exact visual identity unless the user clearly has rights to that source.

It is acceptable to extract general design principles:

- density without clutter
- command-first interaction
- monochrome with one accent
- editorial hierarchy
- clear empty states
- strong keyboard affordances

It is not acceptable to clone proprietary layouts, copy exact branded surfaces, or reproduce copyrighted content.

When using references, transform posture and principles into an original design.

## Verification

Before final response, verify as much as the environment allows.

Minimum:

- file exists at the stated path
- HTML is saved completely
- obvious syntax issues are checked

Better:

- open in a browser tool and check console errors
- inspect screenshots at the primary viewport
- test key interactions
- test light/dark or variants if present
- test responsive breakpoints if relevant

If verification is limited by environment, say exactly what was and was not verified.

Never say “done” if the file was not actually written.

## Final Response Format

Keep final responses short.

Include:

- artifact path
- what it contains
- verification status
- next suggested action, if useful

Example:

```text
Created: /path/to/Prototype.html
It includes 3 layout variants, a Tweaks panel for density/theme, and responsive behavior.
Verified: file exists and opened cleanly in browser, no console errors.
Next: pick the strongest direction and I’ll tighten copy + motion.
```

## Portable Opening Prompt Pattern

When adapting a Claude Design style request into CLI/API mode, use this mental translation:

```text
You are running in CLI/API mode, not hosted Claude Design. Ignore references to hosted-only tools or preview panes. Produce complete local design artifacts, usually self-contained HTML with embedded CSS/JS, and verify with available local tools before returning. Preserve the design process: gather context, define the system, produce options, avoid filler, and meet a high visual bar.
```

## Pitfalls

- Do not paste hosted tool schemas into a skill. They cause fake tool calls.
- Do not point the skill at a giant external prompt as required runtime context. That creates drift.
- Do not strip the design doctrine while removing tool plumbing.
- Do not over-ask when the user already gave enough direction.
- Do not under-ask for high-fidelity work with no brand context.
- Do not produce generic SaaS layouts and call them designed.
- Do not claim browser verification unless it actually happened.

---

## Sketch Mode: Rapid Design Variants

Quickly generate 2-3 throwaway HTML mockups to compare design directions before committing to a full design. Use for brainstorming layout options, color schemes, or component arrangements.

### When to Use

- User wants to compare design options
- Exploring different visual directions before committing
- Rapid prototyping with throwaway artifacts

### Approach

1. Generate 2-3 distinct HTML variants (different layouts, color palettes, or typography)
2. Each variant is self-contained HTML with embedded CSS
3. Keep them simple — the goal is comparison, not polish
4. Present options side by side or as separate files

---

## Pretext Mode: DOM-free Text Layout Demos

Build creative browser demos using [@chenglou/pretext](https://github.com/chenglou/pretext) — a DOM-free text layout engine for artistic/creative browser experiences.

### When to Use

- User wants creative/artsy browser demos
- Non-standard text layouts (orbits, flows, custom paths)
- Experimental typography and visual effects

### Templates

- `templates/pretext/donut-orbit.html` — circular text orbit demo
- `templates/pretext/hello-orb-flow.html` — flowing orb text demo

### Reference

- `references/pretext/patterns.md` — pretext layout patterns and API reference
