# Offline flow review: render and verify

## 1. Give each state a reproducible entry point

- Use a scenario picker, a separate reset action and stable `data-a` actions. Put `data-screen` on the viewport and `aria-current="page"` on the active tab. Scope navigation clicks to `nav [data-a=…]`: a dashboard shortcut may share its action but exercising it does not test the tab.
- Build `?board=1`, `?board=2`, etc. as inert comparisons. Seed each panel independently, render it with the same screen function used by the interactive phone, omit the demo controls and freeze only the board clock. Keep element IDs unique per panel. Label panels as alternatives when they are not a sequence.
- In a phone frame, put the scrolling content and bottom navigation in separate flex children. Use `min-height:0; overflow-y:auto` on the content and `flex:none` on the navigation. Let board frames expand to show the full screen rather than capturing clipped inner scrollers.

## 2. Test the interactive file, not just the boards

1. Check embedded JavaScript syntax with `node --check <scratch-script.js>` and open the actual standalone HTML in a browser. Use synthetic account, progress and failure states. When the brief calls for real content, use only the authorized examples, keep the source data local and exclude unrelated records and review metadata from the shareable artifact. Check an unmodified run before accelerating any demo delays.
2. Exercise meaningful transitions by clicking rendered controls. If a return action appears in both a collapsed disclosure and a footer, scope the selector to the active phone's footer or filter matches with `el.checkVisibility()` and assert exactly one intended target. Width alone can select a hidden duplicate, and a scripted click can bypass normal hit testing. Assert the destination **and retained data**: resume a selected branch, complete the last pending item and revisit the dashboard, reopen completed work, then add work without resetting other tabs. Distinguish a completed collection from unfinished work with no eligible next item.
3. For timers, test just before and at release, crossing a rolling-window limit, expiry and retry. Confirm an unsuccessful request does not consume a success-only quota and that the controlling countdown reflects all applicable gates. Check busy controls, input retention and retry results as well as the terminal screen.
4. Check each scenario × tab at normal and enlarged text (e.g. `document.documentElement.style.fontSize = '130%'`). Include narrow portrait, landscape and tablet widths. Verify the active label, reachable bottom content, control sizes and no overlap. Inspect screenshots too: page width alone misses wrapped labels and clipped flex children. Return the browser to normal scale and clear emulation afterward.

### Written exercise review

For a multi-prompt written exercise, actually type an answer, submit a meaning reversal, visit help and return, edit the retained input and finish without jumping between presets. Verify duplicate submits are blocked and later prompts are not exposed. If the course keeps only completion flags, review earlier prompts without user answers, and check that a replay starts blank without losing credit. Never assume a read-only answer history. Test the opposite reversal independently. Keep a limited offline answer list clearly distinct from a validated answer key, and verify the item order and count against the source. When reusing audio code, run a syntax check on the combined script to catch duplicate timers or browser global names before screenshotting.

### Shared detail views and return paths

1. Use one renderer such as `card(entry, progress, origin)`. For vocabulary, compare the same entry in three reachable states: new from an exercise, studied from that exercise, studied from the personal list. Check that the word, forms, audio, translation and links match across panels; compare the two studied panels' personal blocks independently of their navigation. Never derive membership from the route.
2. Start from the actual source, not a preset that opens the destination. In an exercise, submit an incomplete response before following a linked term. Snapshot the situation, turn, accepted replies, feedback and scroll position. In a list, enter a query, apply a filter and scroll to a non-first matching row. Seed enough rows to overflow: restoring a zero offset proves nothing.
3. Follow a second link from the detail. Keep the source snapshot separate from the nested back stack. Save the triggering control and inner `scrollTop` on each push. After rendering, restore the offset and use `focus({preventScroll:true})` so focus does not undo restoration. Test Back one level and direct return to the original task separately, without reseeding. Stop obsolete audio on exit.
4. Compare membership, review count and next due time before and after a view-only round trip. Verify the task still has its pending correction and no extra turn, or the list still has the same query, filter, visible row and offset. Test practice as a separate explicit action. If the prototype only provides fixtures, report which UI transitions were exercised, not persistence or assessment.

When isolating a reusable detail panel in Shadow DOM, exclude its host from backdrop dismissal. Outside listeners see internal clicks retargeted to the host; test a real audio click and a nested link with the panel still open, then explicitly return and compare the source snapshot.

### Embedded audio

1. For offline speech demos, generate one clip per utterance. On Windows enumerate `System.Speech.Synthesis.SpeechSynthesizer.GetInstalledVoices()`, select a suitable voice, then call `SetOutputToWaveFile`, `Speak` and `SetOutputToNull` per clip. Encode with `ffmpeg -nostdin -v error -i input.wav -ar 22050 -ac 1 -b:a 48k output.mp3`. Embed as `data:audio/mpeg;base64,…`; permit `media-src data:` when using a restrictive CSP. Split long base64 literals into concatenated chunks and compare decoded bytes to the source before testing.
2. In `browser_exec`, open the interactive view, call `cdp('Page.bringToFront')`, check `document.visibilityState === 'visible'`, then use `click_at_xy` on the rendered play control. Background tabs may defer loading; scripted clicks before user activation can hit autoplay policy.
3. Check finite `duration` and advancing `currentTime`, not just a pause icon or `paused === false`. If time stays at zero, inspect `readyState`, `networkState`, `error` and the `loadedmetadata`, `canplay` and `playing` events. Foreground the tab and retry with a real click before diagnosing the file.
4. Verify time holds on pause, resumes from the same position, switches to just one active clip and restarts after `ended`. Test simulated failure separately: retry must clear the inline error and actually advance playback.

When synthesizing demo audio in PowerShell, use an explicit fresh scratch `workdir` and `${dir}prefix$i.wav` or `Join-Path`. `$dirprefix$i.wav` expands a different variable and can overwrite files in a previous working directory. Preflight all output paths and avoid overwriting earlier WAVs. When adding clips beyond index 9, parse the entire numeric action suffix and verify that the singular and plural controls play different matching sources.

### Course maps

Draw connectors from measured node rectangles in unscaled map coordinates; recalculate after fonts load, resize, style or text-size changes. Compute each endpoint relative to the graph rectangle and divide by the active zoom. Allow for art overhanging the tile so arrows do not land inside stickers. Set `data-from` and `data-to` on the connector path, not its arrowhead. Compare the exact set of pairs with the prerequisites whose endpoints appear in that view: a correct edge count can conceal a wrong parent. Compare the locked card's condition links with its list row, including prerequisites outside the visible topic. Follow a prerequisite into another topic, complete it, return to the original step and verify the updated conditions. Replay the completed prerequisite and check that the parent count does not increase twice.

When material unlocks practice, verify that finishing the material makes practice available without marking it complete. For a shared prerequisite, check both branches before and after completing it in the same session. Verify both unlock together. In separate runs, start with each branch, finish it and replay it. The sibling must retain its own status, and replay must not increase the count. Do not claim this was exercised from a role preview that starts with both tasks available.

### Selected-variant parity

1. In the comparison HTML select the approved style, then open its standalone version at the same viewport, device scale, text scale, scroll position, zoom and progress. Wait for fonts and layout. Compare the interactive views, not a scaled board against a live phone.
2. In each view take a nonempty snapshot of the same elements. For a course graph, adapt this expression to the actual selectors. Subtract the frame origin because removing external review controls can move the whole phone.

```js
(() => {
  const frame = document.querySelector('#phone');
  const origin = frame.getBoundingClientRect();
  return [...frame.querySelectorAll('.tile,.name,.decal,.flag,.wire path')].map(el => {
    const r = el.getBoundingClientRect(), css = getComputedStyle(el);
    return [el.closest('[data-id]')?.dataset.id, el.textContent, el.getAttribute('d'),
      r.left-origin.left, r.top-origin.top, r.width, r.height,
      css.backgroundColor, css.color, css.boxShadow];
  });
})()
```

3. Check identities, captions, connector paths and computed styles, then inspect the rendered artwork: matching boxes alone cannot prove the SVG contents match. Switch styles after making progress and verify the same unlocked steps and count. In the standalone file replay the prerequisite and independent branches, then compare the resulting state with the board's after-panel.

### Dialogue roles

1. Drive each role from its own start button. Check the opening audio belongs to the partner in the response task and no prompt audio starts in the learner-initiated task. Reuse the embedded audio checks above.
2. Inspect each active panel independently, not the entire HTML: embedded demo data legitimately contains the answers. In the reply panel assert `partner.getBoundingClientRect().bottom <= learnerRole.getBoundingClientRect().top`. Check the learner's line is absent from visible text, accessible control names and playable clips before submission. Check the initiator sees a direct task, not a reference to a source substitution.
3. Cancel one recording, confirm the same prompt remains without a revealed answer, then submit. Verify speaker order, ownership of the feedback and replay of the right clip. Switch roles at mobile width, then inspect both at desktop width. Capture the two pre-answer panels together, for example `?board=ready` at 900 CSS px wide and device scale 1.5, resizing to the measured board height.
4. On a scripted multi-turn exercise, fail the first turn and assert no next cue. Correct it, then fail the second turn twice and correct it without resetting. Assert the accepted first pair and feedback survive, the second slot has only the latest text and matching audio, no extra partner turn appears and completion fires only once. Include a grammatical but off-target paraphrase for construction drills; do not use that expected failure for meaning-based tasks.

### Voice response and completion

1. For imitation only, play the context alone, then the target. Pause or interrupt the target before `ended` and verify the response control stays hidden. Replay to completion and verify it appears. Switch prompts and check that a previous clip cannot unlock the new prompt.
2. Exercise hold-to-talk with actual pointer events: measure the button center, dispatch `mousePressed`, `mouseMoved` with `buttons=1`, then `mouseReleased` via `Input.dispatchMouseEvent`. Check release inside, drag out and release, and drag out then back before release. Assert the visible hint and submission count, not just the button color. A cancelled gesture must not send or change progress. Check sample playback is disabled during capture.
3. In explicit-send mode, stop, listen back, compare with the sample, re-record and send. Confirm stopping alone does not submit. Test a service failure separately from unrecognized speech: retry checking the retained response where agreed, rather than requiring a fresh recording. Treat these as interaction tests, not evidence of microphone performance or scoring quality.
4. For imitation, submit successive demo outcomes on one prompt **without reseeding**: unrecognized speech → missing word → correct with pronunciation advice. After each settled result, assert the current prompt, accepted count, enabled replay, status text/icon, word emphasis and available actions. The first two retain the count and offer recording instead of advance; the last increments once, clears stale error markers and allows advance. Advance and confirm the next prompt starts with its own listening gate. Independent presets cannot catch stale state or double credit.
5. Reach the revised completion view from the final answer as well as its scenario shortcut. Check both render the same heading, illustration and actions. Follow each exit and verify the destination and progress; a seeded success screen can hide a broken final transition.

## 3. Capture reproducible evidence

### Single revised phone screen

Use the live product frame, not the surrounding scenario picker. After opening the revised file, verify its URL and state, wait for fonts and layout, and check the body and footer for clipping. In `browser_exec`, adapt the selector and supply a fresh `destination_png`. Measure **after** setting the viewport. CDP takes page coordinates in CSS pixels; add scroll offsets but do not multiply the clip by the device scale factor.

```python
import base64
from pathlib import Path
cdp('Emulation.setDeviceMetricsOverride', width=405, height=780, deviceScaleFactor=2, mobile=False)
try:
    clip = js('''(() => {
      const r = document.querySelector('#mobile').getBoundingClientRect();
      return {x:r.left+scrollX, y:r.top+scrollY, width:r.width, height:r.height, scale:1};
    })()''')
    assert clip['width'] > 0 and clip['height'] > 0
    data = cdp('Page.captureScreenshot', format='png', clip=clip, captureBeyondViewport=True)['data']
    with Path(destination_png).open('xb') as out:
        out.write(base64.b64decode(data, validate=True))
    print(destination_png)
finally:
    cdp('Emulation.clearDeviceMetricsOverride')
```

Inspect the saved image for the full illustration, heading and actions with no demo chrome. Before promoting a revision, update any stale board captions and regenerate affected panels from the same renderer.

### Multi-screen board

For a three-phone board, start around 1250 CSS px wide and resize vertically to the measured content. In `browser_exec`, after opening the local file, use this pattern for each board (adapt selectors to the artifact):

```python
cdp('Emulation.setDeviceMetricsOverride', width=1250, height=880, deviceScaleFactor=1, mobile=False)
goto_url(f'{file_url}?board={index}')
wait_for_load()
height = js('Math.ceil(document.documentElement.scrollHeight)')
cdp('Emulation.setDeviceMetricsOverride', width=1250, height=height, deviceScaleFactor=1, mobile=False)
assert js('document.documentElement.scrollWidth <= innerWidth')
assert js('document.querySelectorAll(".trio .phone").length') == expected_panels
assert js('''[...document.querySelectorAll('.trio .phone')].every(frame => {
    const body = frame.querySelector('.body, .viewport, .scroll, .sheet');
    if (!body) return false;
    return [body, ...frame.querySelectorAll('footer, nav, .tools')].every(e =>
      e.scrollHeight <= e.clientHeight + 1 && e.scrollWidth <= e.clientWidth + 1);
})''')
shot = capture_screenshot()
shutil.copyfile(shot, destination_png)
print(shot)
```

Import `shutil` and set the file URL, index, expected panel count and destination before use. Match the content selector to each renderer; a map may use `.viewport` while its conditions panel uses `.body`. For deliberately cropped pan/zoom examples, replace the full-fit assertion with checks that the intended nodes and controls are visible. Verify `location.href` and the expected board root before capturing; a blank page can pass an overflow check. Copy each capture immediately because the next capture may reuse its temporary path. Visually inspect each board, check that captions and actual states match, then verify saved PNGs and the interactive file correspond to the same revision. Report browser simulation separately from real device, keyboard, authentication, delivery or persistence tests.