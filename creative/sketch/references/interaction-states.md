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

Derive arrows, met/unmet conditions and status from the same required IDs. Link directly to missing work. Exercise the [unlock and return path](responsive-comparisons.md#compare-prerequisite-rules); keep access, starting and credit distinct. A request for options does not approve the proposed dependency or extend it elsewhere.
