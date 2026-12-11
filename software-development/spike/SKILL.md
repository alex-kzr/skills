---
name: spike
description: "Throwaway experiments to validate an idea before build."
license: MIT
metadata:
  hermes:
    tags: [spike, prototype, experiment, feasibility, throwaway, exploration, research, planning, mvp, proof-of-concept]
    related_skills: [sketch, subagent-driven-development, plan]
---

# Spike

Use this skill when the user wants to **feel out an idea** before committing to a real build — validating feasibility, comparing approaches, or surfacing unknowns that no amount of research will answer. Spike code is disposable by default, but keep an interactive test available when the user explicitly asks not to stop it; distinguish a running test fixture from the application and preserve the requested lifetime.

Load this when the user says things like "let me try this", "I want to see if X works", "spike this out", "before I commit to Y", "quick prototype of Z", "is this even possible?", or "compare A vs B".

## When NOT to use this

- The answer is knowable from docs or reading code — just do research, don't build
- The work is production path — use the `plan` skill instead
- The idea is already validated — jump straight to implementation

## If the user has the full GSD system installed

If `gsd-spike` shows up as a sibling skill (installed via `npx get-shit-done-cc --hermes`), prefer **`gsd-spike`** when the user wants the full GSD workflow: persistent `.planning/spikes/` state, MANIFEST tracking across sessions, Given/When/Then verdict format, and commit patterns that integrate with the rest of GSD. This skill is the lightweight standalone version for users who don't have (or don't want) the full system.

## Core method

Regardless of scale, every spike follows this loop:

```
decompose  →  research  →  build  →  verdict
   ↑__________________________________________↓
                  iterate on findings
```

### 1. Decompose

Break the user's idea into **2-5 independent feasibility questions**. Each question is one spike. Present them as a table with Given/When/Then framing:

| # | Spike | Validates (Given/When/Then) | Risk |
|---|-------|----------------------------|------|
| 001 | websocket-streaming | Given a WS connection, when LLM streams tokens, then client receives chunks < 100ms | High |
| 002a | pdf-parse-pdfjs | Given a multi-page PDF, when parsed with pdfjs, then structured text is extractable | Medium |
| 002b | pdf-parse-camelot | Given a multi-page PDF, when parsed with camelot, then structured text is extractable | Medium |

**Spike types:**
- **standard** — one approach answering one question
- **comparison** — same question, different approaches (shared number, letter suffix `a`/`b`/`c`)

**Good spike questions:** specific feasibility with observable output.
**Bad spike questions:** too broad, no observable output, or just "read the docs about X".

**Order by risk**, unless the user explicitly prioritizes a particular ready spike; honor that choice even when a board returns another item first. Do not treat priority as a new dependency between otherwise independent work.

**Skip decomposition** only if the user already knows exactly what they want to spike and says so. Then take their idea as a single spike.

### 2. Align (for multi-spike ideas)

Present the spike table. Ask: "Build all in this order, or adjust?" Let the user drop, reorder, or re-frame before you write any code.

### 3. Research (per spike, before building)

Spikes are not research-free — you research enough to pick the right approach, then you build. Before asking the owner for a dependency's origin or prior experiment details, inspect the project's research notes, manifests, local artifacts and relevant session history; distinguish a recorded source and matching local hash from independently verified authenticity or licensing. Per spike:

1. **Brief it.** 2-3 sentences: what this spike is, why it matters, key risk.
2. **Surface competing approaches** if there's real choice:

   | Approach | Tool/Library | Pros | Cons | Status |
   |----------|-------------|------|------|--------|
   | ... | ... | ... | ... | maintained / abandoned / beta |

3. **Pick one.** State why. If 2+ are credible, build quick variants within the spike.
4. **Skip research** for pure logic with no external dependencies.

Use Hermes tools for the research step:

- `web_search("python websocket streaming libraries 2025")` — find candidates
- `web_extract(urls=["https://websockets.readthedocs.io/..."])` — read the actual docs (returns markdown)
- `terminal("pip show websockets | grep Version")` — check what's installed in the project's venv

For libraries without docs pages, clone and read their `README.md` / `examples/` via `read_file`. Context7 MCP (if the user has it configured) is also a good source — `mcp_*_resolve-library-id` then `mcp_*_query-docs`.

### 4. Build

One directory per spike. Keep it standalone.

```
spikes/
├── 001-websocket-streaming/
│   ├── README.md
│   └── main.py
├── 002a-pdf-parse-pdfjs/
│   ├── README.md
│   └── parse.js
└── 002b-pdf-parse-camelot/
    ├── README.md
    └── parse.py
```

**Bias toward something the user can interact with.** Spikes fail when the only output is a log line that says "it works." The user wants to *feel* the spike working. For a page the user must check, do not impose a countdown or automatic shutdown without agreeing on it first: the user may not be available in time. State what is exposed and keep it available until the user finishes or authorizes shutdown; keep public access and sensitive data out of temporary fixtures. For an owner-operated sign-in, provide the verified non-secret username and where to enter the already-established password without asking for the password in chat. Clearly label temporary browser certificate trust or pinning as limited to its test profile; it does not establish normal browser trust or LAN readiness. Default choices, in order of preference:

1. A runnable CLI that takes input and prints observable output
2. A minimal HTML page that demonstrates the behavior
3. A small web server with one endpoint
4. A unit test that exercises the question with recognizable assertions

**Depth over speed.** Never declare "it works" after one happy-path run. Test edge cases. Follow surprising findings. The verdict is only trustworthy when the investigation was honest.

For multi-device or multi-environment spikes, record each required target and each stage of the requested end-to-end path separately; distinguish new observations from prior evidence and direct connectivity from workarounds. A success on one device or a manually bridged path does not validate the rest or establish production security and stability. Record untested stages, prerequisites, limits and evidence provenance explicitly; use read-only probes where possible and keep credentials and private data out of artifacts. For media paths, distinguish TCP reachability, protocol authentication, browser video, audio decoding, audible sound, pause, seek, playback to the end, and exact interval/record completeness: success at one layer does not prove another. Run the complete real-device path again after changes affecting it, and report synthetic tests and skipped checks separately. When the host reaches a LAN device but Docker does not, inspect Docker's actual routing before concluding the device or protocol is at fault; when a published container must identify LAN clients, measure the source address at the container before relying on IP allowlists. Use [Docker LAN routing and client identity](references/docker-lan-routing.md).

When the owner explicitly authorizes implementation for a subset before a blocked spike is complete, record that decision and its scope in the initiative, retain the original acceptance criteria and unresolved spike status, and continue independent implementation work; an unavailable end-to-end environment blocks its validation, not automatically every implementable component. Do not report the subset or provisional workaround as acceptance of the full system. When defensive infrastructure begins dominating a small user-facing deliverable, explain the specific threat and practical alternatives to the owner before turning a proposed defense into a prerequisite; prefer the agreed simple threat model over custom security machinery. Separate essential user-facing acceptance criteria from safeguards introduced by the agent, and do not turn an unapproved safeguard into a new project or demand that the owner discover technical paths. After the owner authorizes a tradeoff or experiment, implement the smallest demonstrably working increment, retain independent controls, and return to the requested deliverable rather than repeatedly expanding defensive scope. When delegated work reports an unfinished step it was asked to implement, such as adapting an occupied-port fixture or wiring an already-tested component, continue the implementation and verification instead of presenting that internal work as a user decision; ask only for a genuine external blocker or authorization. If the owner accepts a tradeoff, record its scope and residual risk, update active gates and documentation, preserve independent controls, and revalidate end to end. Distinguish encryption at rest from transport encryption and access controls rather than dropping or requiring them as one bundle.

When a user explicitly authorizes a limited experiment while dependency license terms remain unresolved, record the scope and uncertainty without treating permission to test as acceptance of unknown terms. If an existing flag claims license acceptance, do not set it falsely: use a separately named, narrowly scoped experimental authorization and preserve the normal deployment gate. Report the experiment as such, not as proof of usage rights or production readiness. Research available vendor terms and their applicability, but do not invent a requirement for a written legal opinion or make the user locate existing local dependency files when a scoped metadata inspection can do so.

For an interactive container-backed demo, adapt an existing one-shot fixture to wait for an explicit stop instead of building a second deployment path; preserve scoped cleanup. When the launcher waits for console input, start it with a persistent interactive stdin/PTY and verify it remains running after reaching readiness: a background process with closed stdin can immediately treat EOF as a stop request. Before presenting it, verify the process survives the worker handoff, the expected loopback listeners and owned containers are actually running, and unauthenticated access is denied. Label transport or worker readiness separately from real camera, SDK and media readiness; have the owner verify the intended interactive path without sharing a password. Record the process handle and exact Compose project for later shutdown; a completed background task or a healthy worker alone does not prove the user can view media. Keep the owner's live demo running during parallel experiments by assigning a separate Compose project and distinct validated loopback ports and matching origin; do not treat a fixture's hard-coded occupied ports as a reason to interrupt the demo.

When turning an interactive experiment into a user-operated restart, provide a simple entry point over the already-tested runtime, not another launch stack. Check required services and stable dependencies before starting, keep credentials out of arguments and logs, reject duplicate starts, retain explicit stop and project-scoped cleanup, and distinguish a private browser pin from system-wide trust. Move only authorized non-secret dependencies out of transient temp or scratch storage; verify the copy without implying a license was accepted. Test start, duplicate, stop, restart and failure cleanup in a separate synthetic project, then obtain permission before interrupting an active owner session for a real cutover. On Windows, validate a `.cmd` entry point with the native command interpreter using a correctly quoted native path; for paths containing spaces or non-ASCII characters, Python `subprocess` with an argument list avoids accidentally passing literal shell-escape quotes to `cmd.exe`. Verify that the actual launcher remains running and opens the intended browser, then distinguish this process-level check from a physical double-click and reboot test. A synthetic pass or dependency preflight is not proof that the owner can launch the real device after reboot; report that check separately.

When the owner asks to group containers, inspect the exact named container and its Compose labels first; group only the requested application's services under an explicit Compose project name. Do not recreate an existing unrelated container or claim it belongs to the application based on its appearance in Docker Desktop.

**Avoid** unless the spike specifically requires it: complex package management, build tools/bundlers, Docker, env files, config systems. Hardcode only non-sensitive disposable values; never hardcode credentials, keys, or private data.

**Building one spike** — a typical tool sequence:

```
terminal("mkdir -p spikes/001-websocket-streaming")
write_file("spikes/001-websocket-streaming/README.md", "# 001: websocket-streaming\n\n...")
write_file("spikes/001-websocket-streaming/main.py", "...")
terminal("cd spikes/001-websocket-streaming && python3 main.py")
# Observe output, iterate.
```

**Parallel comparison spikes (002a / 002b) — delegate.** When two approaches can run in parallel and both need real engineering (not 10-line prototypes), fan out with `delegate_task`:

```
delegate_task(tasks=[
    {"goal": "Build 002a-pdf-parse-pdfjs: ...", "toolsets": ["terminal", "file", "web"]},
    {"goal": "Build 002b-pdf-parse-camelot: ...", "toolsets": ["terminal", "file", "web"]},
])
```

Each subagent returns its own verdict; you write the head-to-head.

### 5. Verdict

Each spike's `README.md` closes with:

```markdown
## Verdict: VALIDATED | PARTIAL | INVALIDATED

### What worked
- ...

### What didn't
- ...

### Surprises
- ...

### Recommendation for the real build
- ...
```

**VALIDATED** = the core question was answered yes, with evidence.
**PARTIAL** = it works under constraints X, Y, Z — document them.
**INVALIDATED** = doesn't work, for this reason. This is a successful spike.

## Comparison spikes

When two approaches answer the same question (002a / 002b), build them **back to back**, then do a head-to-head comparison at the end:

```markdown
## Head-to-head: pdfjs vs camelot

| Dimension | pdfjs (002a) | camelot (002b) |
|-----------|--------------|----------------|
| Extraction quality | 9/10 structured | 7/10 table-only |
| Setup complexity | npm install, 1 line | pip + ghostscript |
| Perf on 100-page PDF | 3s | 18s |
| Handles rotated text | no | yes |

**Winner:** pdfjs for our use case. Camelot if we need table-first extraction later.
```

## Frontier mode (picking what to spike next)

If spikes already exist and the user says "what should I spike next?", walk the existing directories and look for:

- **Integration risks** — two validated spikes that touch the same resource but were tested independently
- **Data handoffs** — spike A's output was assumed compatible with spike B's input; never proven
- **Gaps in the vision** — capabilities assumed but unproven
- **Alternative approaches** — different angles for PARTIAL or INVALIDATED spikes

Propose 2-4 candidates as Given/When/Then. Let the user pick.

## Output

- When an existing initiative or ticket specifies an artifact location or status workflow, use it instead of creating a separate default `spikes/` tree. If blocked, save partial findings, update the ticket through that workflow with the actual blocker, and verify the resulting state; do not mark done without required owner acceptance. Respect an explicit approval gate before implementing downstream stories.
- Otherwise create `spikes/` (or `.planning/spikes/` if the user is using GSD conventions) in the repo root
- One dir per spike: `NNN-descriptive-name/`
- `README.md` per spike captures question, approach, results, verdict
- Keep spike code separate from production; preserve an interactive fixture for the lifetime explicitly requested by the user.

## Attribution

Adapted from the GSD (Get Shit Done) project's `/gsd-spike` workflow — MIT © 2025 Lex Christopherson ([gsd-build/get-shit-done](https://github.com/gsd-build/get-shit-done)). The full GSD system offers persistent spike state, MANIFEST tracking, and integration with a broader spec-driven development pipeline; install with `npx get-shit-done-cc --hermes --global`.
