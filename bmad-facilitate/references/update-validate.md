# Update, Validate, and Untemplated Documents

Load this reference when updating an existing document, validating one read-only, or handling a file that names no template. Keep `{scratch}` as the hashed temp directory for `{doc}`'s absolute path and delete it at Close.

## Context Extraction

Set `{run}` to the document's folder. Read `{doc}` in full, every file listed in template `companions:` or matching companion files beside it, any non-hidden detail addenda in `{run}`, and frontmatter `sources`, leaving hidden files untouched.

## Update

Merge the template named in `{doc}`'s frontmatter into `{scratch}/template.md` (if absent or no longer found in the libraries, follow `## A Document No Template Names` to keep existing headings or match the closest template), noting when the template's `version` is newer than `{doc}`'s. If an addendum holds live detail the template lacks a slot for, fold it into the fitting section or the next detail level down and tell the user what moved.

Facilitate changes proportionally to the delta so edits never drift from intent; if the change overturns the document's core scope, offer Create instead. Surface contradictions with prior decisions before editing. For an ongoing draft interview, reconcile the affected passage with the current initiative, story criteria and companion files; distinguish the scope of an intermediate acceptance check from the behavior required in the finished product. For split UX contracts, put triggers, transitions, recovery and retained state in `EXPERIENCE.md`; put visual constraints such as truncation, touch targets and layout in `DESIGN.md`. Link the owning rule from the companion or index where needed. Split a growing paragraph by trigger instead of appending unrelated decisions; distinguish a control's visible size from its hit area and display truncation from the stored value. Remove only the resolved part of any stale open question. Continue the interview without running Close after each answer. Load [Finalize](finalize.md) when the run reaches review, not just because an individual edit succeeded.

## Verify a scoped UX-to-PRD transfer

1. After authorization, read the current PRD frontmatter and search the UX index, companions and active working notes for revision references. Distinguish the product revision from the template version. Update only the transferred decisions; older revision notes document earlier agreements.
2. Match each accepted behavior to an observable acceptance check. If it narrows a general rule, qualify that rule where it is stated and test both sides of the exception. For example, a visible model for imitation must not reveal the answer in an unaided dialogue. Do not turn demo answers, colors or illustrations into acceptance criteria.
3. Before editing, require exactly one match for each replacement and construct the expected document text. Run `git status --short -uall -- <paths>` and `git diff --check -- <paths>`. Compare the complete resulting text with the expected text, including untracked documents — a clean Git diff does not cover them. Verify approval metadata, remaining open questions, unchanged companions and relative links. Count requirements and scenarios in the transferred sections, not across the whole document.

## Trace an asynchronous edit

1. Compare the story criteria with the draft's save, cancel and navigation rules. Trace the last confirmed value, the submitted value and the current input separately. Check whether the user actually changed the value before applying a discard prompt.
2. Walk the pending interval. Identify which actions could duplicate or redirect the write and which unrelated viewing controls can remain usable. If waiting is bounded, record the agreed starting event and limit; do not invent a duration.
3. Branch on confirmed success, explicit rejection and no confirmation. Check the visible value, message, editor and enabled actions. On timeout, distinguish unlocking the editor from enabling another submission: an offline user may be able to edit but not save. Neither timeout nor dismissal undoes a submitted request.
4. Disconnect before and after submission. Before submission, propose retaining the draft without sending it on reconnect. After submission, keep the original deadline. Once the session is verified, propose reading the current server value before offering a duplicate write. Compare it with the normalized submitted value, not the latest input. A match confirms the desired value is present, not who wrote it. A mismatch or failed lookup must not overwrite newer input; a failed lookup is not a confirmed rejection. Check [session boundaries](access-recovery-ux.md#trace-sign-in-and-sign-out-across-tabs) before restoring a draft.
5. Replay a late success or matching read-back twice: first with the original editor untouched, then after an edit, retry, dismissal, navigation or reopening the same item. Propose closing only the still-open original edit with no intervening change or retry. Reverting the text to its original value does not restore the old attempt. Check that a stale result cannot close a newer editor, replace its text or clear its error.
6. Keep this local interaction rule separate from server write ordering. If two devices can edit the same value, check for an agreed conflict policy before raising the issue. A refresh rule tells readers when a change appears, not whose change wins. If the last successful save wins, replay two devices receiving replies in reverse order. State that the last successful server write determines the shared value, not the last reply to arrive; specify conflict warnings only as agreed.

## Trace an editor and its discard dialog

1. Compare the story's explicit Cancel action with navigation away from a changed field. Trace both with unchanged and changed input. Do not add an extra confirmation to Cancel just because switching items requires one.
2. Walk focus from the edit trigger into the field and back after successful save or cancellation. Specify initial text selection separately from focus. Map Enter in the field and Escape in the editor to the agreed button actions, including validation and disabled states; replay while saving and offline to catch shortcut bypasses.
3. Open the discard dialog over a changed field. Propose initial focus on the non-destructive action. Trace one Escape and one backdrop click separately: if either means stay, dismiss only the dialog, preserve the edit and prevent the same event from cancelling the editor or activating the control underneath. Check what continues behind the dialog separately from what accepts input.
4. Record focus, shortcuts, dismissal and navigation in the interaction contract; record button hierarchy, order and backdrop in the visual contract. Cross-check the two: a visually primary action does not establish keyboard behavior. Treat a narrow-screen layout with the software keyboard open as a separate design decision, not implied by desktop shortcut approval.

## Validate

Extract full context first so validation accounts for prior decisions and rejected alternatives, and merge `{doc}`'s frontmatter template into `{scratch}/template.md` when named and found (if absent or retired, follow `## A Document No Template Names`). Load `finalize.md` and run its read-only structural checks (step 1's open markers, placeholders, companions, any `forbid_id_prefixes:`, TOC alignment, and any read-only custom `lint:` hook) alongside its Review section against `{doc}`'s stakes and template `purpose`/`done when` without editing files, flagging what needs user input and offering Update from the findings.

## A Document No Template Names

Run the full `list_templates.py --brief` command from `SKILL.md` (passing libraries, `--project-root`, and active `--root` folders), select the closest match by `description` and `not_for` (naming why), or fall back to the document's own headings when none is close. Use a close template as a quality bar for purpose, altitude, scope, and `done when`, proposing cuts or additions while leaving existing headings unchanged until the user accepts reshaping.
