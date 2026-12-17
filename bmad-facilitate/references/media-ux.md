# Media UX decisions

Compare the active requirements, accepted story criteria, UX companions and any relevant mockups in that order. Use the checks below to find material gaps, not to reopen decisions or turn suggestions into requirements.

## Trace selection and transitions

1. Identify the initial device, the selected source, which source owns the archive and which is shown on return. Separate secondary preview refresh from active playback. When switching, check what replaces the previous picture and when the old audio stops; stale media can be mistaken for the newly selected source.
2. Trace live → archive → live. Check whether the previous stream stops and how playback resumes; returning to the same device alone does not define stream lifetime.
3. For date-filtered results, distinguish time source, default date, unknown date, search on entry, date change and refresh of the same date. Do not reintroduce a rejected manual search button under a new label. A same-date refresh is a separate proposal, not implied by automatic search. Check how date changes affect old results, selection and playback.
4. Test the decision against a long list on a narrow screen. Sketch the fixed and scrolling regions, then consider a selected row that scrolls offscreen. Keep selection distinct from actual playback: preparing, paused and failed items can still be selected.
5. Walk a rapid switch: select one recording, select another before preparation finishes, then let the first finish last. Specify which selection owns the player, audio, status and errors. Do not equate suppressing stale playback with requiring backend cancellation. Keep list ordering, start after preparation, and advance at playback end independent.

## Distinguish failures by what is known

- Separate a failed preview refresh from a confirmed device outage. Avoid showing an old frame as fresh or disabling source selection without evidence.
- Separate a stream interruption from an unavailable source, lost application connectivity and an expired session. Match the message and recovery action to the known problem; an app-wide failure is not evidence that every source failed. A failure message alone does not decide manual retry versus automatic reconnection.
- Distinguish user mute, browser-blocked audio, unavailable audio and blocked playback. Offer an action only when it addresses the cause; a working picture does not establish working audio.
- Separate an empty result from a failed search, and preparation failure from playback failure. Identify what a retry repeats and what context survives it.

Attribute playback checks to the tested browser, device and scope when known. Do not generalize one successful test to all clients or treat a simulated player as evidence of real playback.
