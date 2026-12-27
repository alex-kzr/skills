# Access and recovery UX

Use this as a consistency check, not a questionnaire or a set of default security policies. Take values and accepted transitions from the project's current requirements and UX record. Ask only about a material gap.

## Trace the path before asking

1. Identify the starting state: new profile, returning profile, first use of another sign-in method, or already linked methods. For each, trace the next user action, pending state, success destination, failure recovery and retained input.
2. Separate authentication, permission to link, profile loading and navigation. Check every generic success statement when adding a prerequisite: a valid code may advance to another confirmation rather than directly opening a profile. Flag any unconditional shortcut still present in the approved requirements for a scoped amendment.
3. Trace each linking direction separately. Record which existing account must be confirmed and what proves control of the additional method. Do not infer permission to merge accounts from matching addresses or assume reversing the order preserves the same proof.
4. Distinguish cancellation, provider failure and selecting a different account. For each, check whether a link or new profile is created, whether prior progress changes, where the user returns and which actions remain available. Do not turn acceptance of cancellation into an assumed answer for an account mismatch.

## Check one-time administrator setup

1. For closed registration, trace a fresh installation before any administrator exists. Identify who may create the first account, what domain record it needs and where setup is reachable. If setup is local-only, check both the page and the server operations before public exposure; hiding a link is not access control.
2. Separate required activation steps from optional integrations. Interrupt setup before a required factor is confirmed, then complete it from two concurrent attempts. Check that no partially authorized account becomes active and only one initial account and linked record survive.
3. Distinguish an uninitialized installation from a returning installation with no active administrator. Replay restart and owner lockout; a one-time setup flow must not silently become account recovery.

## Trace sign-in and sign-out across tabs

1. Check the existing form, then trace sign-in separately for rejected credentials, a connectivity failure and a temporary attempt limit. For each, specify the message, retained identifier, password clearing, focus and retry action only where agreed. Check the reveal control and its accessible action name after every outcome: restoring masking does not clear a value. For a timed lockout, compare responses with and without an authoritative retry delay. Show a countdown only when timing is known; otherwise avoid inventing a wait or implying the password was wrong.
2. For sign-out, distinguish asking the user for confirmation from receiving server confirmation. Trace what stops or becomes hidden immediately, including audio, previews and the last frame. Hiding private content does not prove the session ended.
3. Walk three outcomes: confirmed exit, no response, and retry. Compare ordinary reload with reload while exit is unconfirmed. If the agreed rule is to retry first, qualify the normal session-restoration rule in place so a valid session cannot briefly reopen private content. Do not label a missing response as a confirmed exit.
4. Compare a second tab sharing the session with a different session using the same account. Define which views stop, what a background tab shows on return and which devices remain unaffected. Check auto-resume against pending sign-out before recommending a general reconnect rule; see [Media UX decisions](media-ux.md).
5. Contrast a temporary disconnect, confirmed session expiry and deliberate sign-out. Trace an unsent edit, a pending save and active playback independently. Check what is discarded, what is reloaded from the server and what reopens after sign-in. Do not carry a private draft into another session by default: the next person at a shared browser may differ. Agreement on clearing an editor does not decide playback or cross-tab behavior.
6. Replay the same background tab twice: first return while the original session is valid, then expire that session, sign in elsewhere in the same browser and return. Distinguish a valid replacement session from continuation of the original one. Check when the returning tab verifies access, whether it asks for credentials, which screen opens and whether media starts while hidden. Qualify the ordinary resume rule in place: sharing a new login need not restore the old selection, playback position or unsaved input.

## Distinguish late results from a new attempt

- After a sign-in timeout, distinguish masking, clearing and refocusing the password. If the next explicit action checks for a session first, apply empty-field validation to credential submission, not to that check. Trace confirmed active, confirmed absent and unknown separately; a failed check must not trigger a credential resend. Confirm whether a late success may open private content or start media unattended.
- Separate a delayed sign-out response from a newly issued retry in a stale tab. Ignoring an old response protects current UI state but cannot stop a fresh request from acting on a replacement session. For both manual and reload-triggered retries, switch sessions twice in separate walkthroughs: before the preliminary check, then between that check and the actual sign-out. Require the server to match the intended session to the presented credential at revocation time; a client-side check leaves a race. Confirm that a delayed response cannot overwrite the replacement session's cookie, not just that the UI ignores it. If identity is uncertain, flag the unresolved action instead of promising safe retries.

## Trace form continuity on mobile

- Compare first opening, rotation with the keyboard open, switching apps while the password is revealed, and returning after a server response. Do not reapply initial focus on rotation. Keep the active field and its error above the keyboard; if the form cannot fit, allow page scrolling rather than shrinking type or controls. A privacy mask on backgrounding must not undo password clearing required by a later response.
- Distinguish local empty-field validation from dispatch. A session-expiry notice that clears on submission must survive a blocked or locally invalid attempt. Keep the informational notice separate from field errors and server failures. Replay rotation during a pending sign-in and a retry countdown: neither should restart or trigger a second request.

## Check overlapping limits

- Separate code lifetime, retry delay, delivery quota and verification attempts. For each, note what it applies to, what starts or resets it, which events count and which action it blocks. Distinguish a failed delivery, a wrong code and a lost connection.
- When a delay and rolling quota both apply, test both orders of expiry. Show time until all applicable time gates clear, not just the shortest countdown. Check every route to requesting another code, including expiry and exhausted attempts. A delivery restriction does not by itself invalidate the current code or block another method.
- Check what happens to the previous code on successful replacement versus failed delivery. Keep pending-operation locks distinct from time limits. Separate illustrative countdown values from approved thresholds.

## Check restoration and acceptance

- Compare a failed profile fetch, a successful fetch with all preferences and a successful fetch with only some values. For independent preferences, check each missing-field direction with different saved and device values. Preserve confirmed fields and trace whether confirmation is needed before navigation. Repeat the same branches after successful retry.
- For each approved exception, pair the ordinary path with a boundary or recovery check. Verify the earlier default still applies outside the exception. If the sketch omits a branch, mark the omission; a revised caption does not demonstrate a working transition.
