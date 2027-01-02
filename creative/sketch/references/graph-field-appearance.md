# Catalog-owned graph appearance

## Exercise the route

1. Start with a selected node, an active scope and a catalog filter hiding its type. Snapshot the selected ID, type and status assignments, model text and edges. Include an unassigned type so a picker built only from visible nodes cannot pass.
2. Use the visible catalog link once with a pointer and once with `link.focus(); page.keyboard.press('Enter')`. Reveal the selected type, expanding its group and clearing an obstructing filter. Check `document.activeElement` resolves to that entry's style control, not the action that assigns it. Preserve the model and editing scope.
3. Repeat with an unapplied change. Exercise Stay, Discard and Apply separately. Stay must retain the draft; the other paths must navigate using the correct saved value.
4. Include a full graph before and after the edit; a palette screenshot alone does not show which nodes changed.

## Prove independent effects

Use four nodes: two with the same type and status, a third sharing only the type and a fourth sharing only the status. Derive expected sets from stable IDs before editing; check the graph and list after every change.

- Set an unused type's color, then assign it and reload to confirm the color follows the type.
- Style the type label: only those three type labels should change. Next style the status: only the first two and fourth status labels should change.
- Toggle each icon separately from its color. Check the label remains readable, the chosen color survives hiding and showing, and an explicit off or transparent override survives reload. Reset must reveal the latest inherited value, not a hard-coded default. Exercise [scope inheritance](interaction-states.md#inherited-graph-settings).
- Inspect computed colors on the inner text span, SVG stroke and label background. If the background is transparent, measure against the actual header beneath it. Keep text and rules opaque when changing header transparency. Distinguish the saved seed from any contrast-adjusted rendered shade.

## Check compact headers

Compare the header rectangle against the card rectangle minus its border widths; inspect `borderLeftWidth` on each sibling and `borderBottomWidth` on the header. A more specific reset can erase dividers without causing overlap. Hide first, middle and last fields in turn to catch orphan separators.

After changing icons, backgrounds, visibility or language, wait for fonts and two animation frames. Check [single-line card sizing](interaction-states.md#single-line-graph-cards) and [rerouted edges](interaction-states.md#dependency-maps) in both orientations.
