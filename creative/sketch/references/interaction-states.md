# Interaction-state checks

Use these checks only for the interaction being reviewed. Drive the actual controls on the exported file; do not substitute test-only switches for user actions.

## Entry and recovery

- For code entry leave format, expiry, retry limits and resend timing open until agreed. Masked slots and countdowns imply decisions too. Once agreed, show consistent examples in entry, retry and expired states. Test empty, incomplete, complete and whole-code insertion; check helper text, enabled actions and the exact trigger for checking. Capture incomplete input at mobile width. Label verification and delivery simulated; browser checks do not prove keyboard or backend behavior.
- Separate first use from returning empty states. Omit a nonessential empty dashboard block rather than pointing to another empty destination. On a dedicated screen explain what will appear and offer a useful next action. Keep the change local until accepted.
- Distinguish failed restoration from an empty account. From retry, exercise loading → repeated failure and loading → recovery without implying loss of data. Keep simulated outcomes outside the app.
- For leave confirmation, exercise stay, confirmed exit and normal completion separately. Check unfinished work remains available without a completion message; completion must return without an unnecessary warning.

## Playback

Switch the accessible name with the play/pause icon to describe the next action. To demonstrate invisible labels, show them outside the pictured UI, explain they are not visible in the app and exercise both states. Attribute checks are not screen-reader tests. Simulated play, pause and timing do not verify audio, availability, resume position or completion.

Where the design calls for a stationary pane, select a distant row using the [no-jump check](responsive-comparisons.md); scroll that row out of view and confirm the current item remains identifiable.

## Dependency maps

Draw intended edges only. Make visible nodes actionable or label the limitation; a separate demo switch cannot prove a node is tappable. Compare insertion on the same nodes before and after. Label assumed dependencies, verify retained states and recomputed progress, then open the affected node and its prerequisite in each state. Vertical order alone must not imply a prerequisite.

1. **Model the rules once.** Derive directed edges, rule counts, highlighting, the selected-node fragment and full text from the same stable IDs. For a joint condition, render both inputs into a junction and one output; independent arrows would suggest each input suffices. Highlight the entire rule when either input is selected, using weight as well as color. Scope proposed edits to their target and provide a direct way back to it.
2. **Route from measured ports.** After layout, measure nodes relative to their SVG. For horizontal flow, connect the right edge to the left edge; for upward flow, connect the top edge to the bottom edge. For endpoints `(x,y)` and `(u,v)`, use SVG `M x y C mx y mx v u v` with `mx=(x+u)/2` horizontally, or `M x y C x my u my u v` with `my=(y+v)/2` vertically. Offset ports at shared targets so arrowheads remain distinct. Use `marker-end` with `orient="auto"`. Recompute after font loading, rotation and container resize; reconnect `ResizeObserver` if rendering replaces the graph element.
3. **Drive the round trip.** Change orientation in each view and compare the exact set of `(from,to)` pairs, not just the count. Apply, replay before/after, undo and reject an edit: a removed link must disappear from both graph and text without removing an independently observed effect or alternate rule.
4. **Check geometry in the exported HTML.** After two animation frames, compare each node and junction rectangle against the canvas and each other. For every edge use `getTotalLength()` and `getPointAtLength()` to sample the interior every few pixels; map samples through `getScreenCTM()` before comparing to viewport rectangles. Flag paths entering node interiors. Compare the final point to a point just before it: the tangent should point right or up as selected. Inspect screenshots too; sampling can miss close passes and marker collisions. Repeat with the inspector collapsed and expanded, on both sides of layout breakpoints, and with the host resized inside a fixed viewport.

5. **Verify per-model view preferences only when agreed.** Use two copies of the same example with distinct stable IDs in a clean browser context. Change one view, revisit the other, reload, and reverse which copy has the nondefault value. Compare the exact model text and edges across the view change, not just the selected radio button. Block browser storage on a fresh load and exercise the visible fallback; do not promise persistence when only in-memory state works. Keep the demo storage mechanism separate from the product contract.

For prerequisite maps, derive met/unmet status from those same IDs. Link directly to missing work. Exercise the [unlock and return path](responsive-comparisons.md#compare-prerequisite-rules); keep access, starting and credit distinct. A request for options does not approve the proposed dependency or extend it elsewhere.

For flow-aligned routes, express geometry along the direction of travel and a transverse axis. Verify the actual ports at both ends, not just the final tangent. For delayed turns, sample the path up to the far edge of the skipped layer and require zero transverse drift. Mark that edge in comparison diagrams so a user can distinguish a late turn from a shallow curve. Test the same example in both orientations.

For connection galleries, keep routing, rule semantics and permissible source/target pairs separate. Test a side matrix as the exact Cartesian product of exit and entry sides, not a count. Distinguish same-type edges from self-loops, inspect arrowheads at shared ports, and compare each matrix cell with the specific SVG path it highlights. A user image illustrates examples, not an authoritative validation grammar.

## Inherited graph settings

Seed a shared type color and one explicit false override on only one of two identical trees. Derive the source label per property. Preview with higher-priority values still in effect; flag masked project changes. Verify that resetting one property reveals the latest parent value, a level reset leaves other levels intact, and a cancelled draft never reaches storage. Update wrapping captions before measuring SVG ports, then verify after layout settles. Check a full-page capture for sticky action bars obscuring the start of stacked panels.

## Editable type catalogs

In shared catalogs, use the same local node ID in two different models. Compare assignments by model and node together: looking up the node alone can silently leak edits between models. In a two-model sketch, create a type in an existing group, assign it, move it to a newly created group and reload. Verify that the reference and color survive in both models without rewriting labels or logic. Exercise the same path with a default entry, cancelling a move and a same-name collision; never merge types by display name silently. Count group-qualified entries separately from distinct display labels. For product references, separate documented built-ins, example catalogs and groups embedded in examples. Use current release notes to reconcile outdated guide lists. Reuse only factual terminology and independently designed interactions, not proprietary assets or identifiers.

## Metadata layout comparisons

When adding a size container to graph nodes for header variants, verify the computed statement font against the baseline. A new container can silently rebind descendant `cqw` units and anonymous container queries. Resolve graph-relative sizes on the node before inheriting them, and name the outer canvas for graph breakpoints. Capture the same selected node and type in every column, hiding wires only for the contact sheet; also show one full graph.

## Single-line graph cards

For auto-width nodes use the intrinsic maximum of the no-wrap metadata and statement rows. Remove inline-size containment from the measuring card; measure both axes after fonts settle and reroute edges after placement. Isolate horizontal overflow inside the canvas. Check line counts and relative baselines on the actual rendered nodes, including a long custom type and a long statement. When panning is enabled, compare child rectangles to their parent, not viewport zero: left-of-viewport coordinates are legitimate.

## Localized catalogs

Render a single localized label per built-in group and type, keyed by stable identifiers. Keep authored data and custom names intact. Verify a fresh profile, language round trip, reload, storage unavailable, and a switch during an unapplied style preview. Compare model and assignment snapshots rather than translated UI strings. Test independent disclosure, group-local creation, moves and duplicate names in either supported language. Check header wrapping above the statement and rerun edge geometry in both locales and orientations.

## Type palettes

1. **Identify the owner.** Key colors by stable type ID, not by localized name or group. Use the [catalog route and fixture](graph-field-appearance.md) to test type color separately from label appearance.
2. **Preview without rewriting the model.** In the existing inspector, try a draft copy of the applied palette. Offer swatches, a color input and a synchronized HEX field. Strip one optional `#`, validate six hexadecimal digits, and keep the last valid preview on incomplete input. Prevent an invalid entry from silently disappearing on Apply or type switch. Reset only the active type; cancel the whole draft and restore focus to the opener.
3. **Assert the affected set.** Sample the actual marker, not the card background. For a rail drawn by `::after`, use `page.locator('[data-node]').evaluate_all("els => Object.fromEntries(els.map(e => [e.dataset.node, getComputedStyle(e, '::after').backgroundColor]))")`; adapt to the corner pseudo-element, border or SVG used by the renderer. Compare changed IDs with the fixture after Preview, Apply, Cancel and a status change. Edit two types before resetting one to expose accidental global resets.
4. **Check paint boundaries.** Check decorative overflow separately from actual text clipping; inset shadows can draw a chip without increasing scroll width.
5. **Exercise collisions and both themes.** Assign identical colors to different types and check actual labels and visible symbols, not just CSS classes. Try white, black and saturated colors; measure the rendered text against the resulting tint, not the picker value. Capture the same selection and orientation before and after. Label a memory-only palette as temporary.
