---
name: codex
description: "Delegate coding to OpenAI Codex CLI (features, PRs)."
version: 1.0.1
author: Hermes Agent
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [Coding-Agent, Codex, OpenAI, Code-Review, Refactoring]
    related_skills: [claude-code, hermes-agent]
---

# Codex CLI

Delegate coding tasks to [Codex](https://github.com/openai/codex) via the Hermes terminal. Codex is OpenAI's autonomous coding agent CLI.

## When to use

- Building features
- Refactoring
- PR reviews
- Batch issue fixing

Requires the Codex CLI. A Git repository is the default safety check; for an explicitly authorized non-Git workspace, use `codex exec --skip-git-repo-check` and independently review the changes and tests.

## Prerequisites

- Codex installed: `npm install -g @openai/codex`
- OpenAI auth configured: either `OPENAI_API_KEY` or Codex OAuth credentials
  from the Codex CLI login flow
- Use a Git repository by default; for an authorized non-Git workspace, pass `--skip-git-repo-check` to `codex exec` and track changes independently.
- Use `pty=true` in terminal calls — Codex is an interactive terminal app

For Hermes itself, `model.provider: openai-codex` uses Hermes-managed Codex
OAuth from `~/.hermes/auth.json` after `hermes auth add openai-codex`. For the
standalone Codex CLI, a valid CLI OAuth session may live under
`~/.codex/auth.json`; do not treat a missing `OPENAI_API_KEY` alone as proof
that Codex auth is missing.

## One-Shot Tasks

```
terminal(command="codex exec 'Add dark mode toggle to settings'", workdir="~/project", pty=true)
```

For scratch work (Codex needs a git repo):
```
terminal(command="cd $(mktemp -d) && git init && codex exec 'Build a snake game in Python'", pty=true)
```

## Background Mode (Long Tasks)

```
# Start in background with PTY
terminal(command="codex exec --sandbox workspace-write 'Refactor the auth module'", workdir="~/project", background=true, pty=true)
# Returns session_id

# Monitor progress
process(action="poll", session_id="<id>")
process(action="log", session_id="<id>")

# Send input if Codex asks a question
process(action="submit", session_id="<id>", data="yes")

# Kill if needed
process(action="kill", session_id="<id>")
```

## Key Flags

| Flag | Effect |
|------|--------|
| `exec "prompt"` | One-shot execution, exits when done |
| `--sandbox workspace-write` (`-s`) | Sandboxed but auto-approves file changes in the workspace (the recommended auto-build mode) |
| `--dangerously-bypass-approvals-and-sandbox` | No sandbox, no approvals (fastest, most dangerous; `--yolo` still works as a hidden alias) |
| `--sandbox danger-full-access` | No Codex sandbox; useful when the host service context breaks bubblewrap |

> **Deprecated:** `--full-auto` still works but the live CLI warns to use `--sandbox workspace-write` instead.

## Windows sandbox and private files

Before invoking a Windows sandbox subcommand, inspect the installed CLI's top-level help or authoritative docs: a positional word can be treated as the command to run, so an apparent help probe can initialize the sandbox and change ACLs. Sandbox setup has been observed to grant its local sandbox group inheritable read/execute access to user-profile directories. Inspect only ACL metadata and setup logs, never secrets, and reproduce permission changes in a disposable Windows account or VM without real credentials. Do not disable or bypass the sandbox as a diagnostic shortcut.

When a grant reaches private files, report the potential exposure without claiming the files were read; remove only the identified unauthorized ACE if authorized, verify each affected file by SID, and investigate new and temporary copies as well. Protect a temporary directory's DACL before writing secrets, then test that a later inheritable parent grant does not reach either existing or newly created child files; separately test replacement files and direct grants. A protected file DACL can prevent inheritance of a later parent ACE, but an ACL-shape test or a successful Docker mount alone does not prove effective denial to the sandbox token. Check the trust boundary of bind mounts independently: a successful read-only mount proves the container can read, not confidentiality from Docker or privileged actors. An outside-profile directory addresses only observed inherited grants, not future direct grants; code or toolchains run as the trusted owner can still read those files, so state that boundary rather than claiming isolation from malicious code. For an explicitly authorized migration, test creation of an exclusive protected destination and all secret-bearing temporary copies on synthetic data first; lock and validate the real sources during copying, keep the original files until separately authorized to remove them, and verify the new runtime and its actual mount paths. The old copies remain a separate exposure until retired. Treat file locks and repeated hashes as consistency checks, not an atomic snapshot; stop if concurrent writers cannot be excluded. Re-check after the actual triggering workflow before claiming a durable fix; do not ship a partially integrated ACL helper that breaks startup or leaves protected creation and replacement paths untested.

## Hermes Gateway Caveat

When `workspace-write` fails in a gateway/service context, investigate the actual sandbox and namespace error first. Do not automatically switch to `danger-full-access` or disable the sandbox: that changes the security boundary and requires explicit user authorization after explaining the risk. Prefer a working sandboxed execution path or an independently authorized runner. If the owner knowingly authorizes an unsandboxed run, narrow the workdir and task, protect credentials, and review the resulting changes and tests.

## PR Reviews

Clone to a temp directory for safe review:

```
terminal(command="REVIEW=$(mktemp -d) && git clone https://github.com/user/repo.git $REVIEW && cd $REVIEW && gh pr checkout 42 && codex review --base origin/main", pty=true)
```

## Parallel Issue Fixing with Worktrees

```
# Create worktrees
terminal(command="git worktree add -b fix/issue-78 ~/.hermes/cache/scratch/issue-78 main", workdir="~/project")
terminal(command="git worktree add -b fix/issue-99 ~/.hermes/cache/scratch/issue-99 main", workdir="~/project")

# Launch Codex in each
terminal(command="codex --sandbox workspace-write exec 'Fix issue #78: <description>. Commit when done.'", workdir="~/.hermes/cache/scratch/issue-78", background=true, pty=true)
terminal(command="codex --sandbox workspace-write exec 'Fix issue #99: <description>. Commit when done.'", workdir="~/.hermes/cache/scratch/issue-99", background=true, pty=true)

# Monitor
process(action="list")

# After completion, push and create PRs
terminal(command="cd ~/.hermes/cache/scratch/issue-78 && git push -u origin fix/issue-78")
terminal(command="gh pr create --repo user/repo --head fix/issue-78 --title 'fix: ...' --body '...'")

# Cleanup
terminal(command="git worktree remove ~/.hermes/cache/scratch/issue-78", workdir="~/project")
```

## Batch PR Reviews

```
# Fetch all PR refs
terminal(command="git fetch origin '+refs/pull/*/head:refs/remotes/origin/pr/*'", workdir="~/project")

# Review multiple PRs in parallel
terminal(command="codex exec 'Review PR #86. git diff origin/main...origin/pr/86'", workdir="~/project", background=true, pty=true)
terminal(command="codex exec 'Review PR #87. git diff origin/main...origin/pr/87'", workdir="~/project", background=true, pty=true)

# Post results
terminal(command="gh pr comment 86 --body '<review>'", workdir="~/project")
```

## Rules

1. **Always use `pty=true`** — Codex is an interactive terminal app and hangs without a PTY
2. **Git check** — use a repository by default; use `codex exec --skip-git-repo-check` only for an authorized non-Git workspace, with independent change tracking.
3. **Use `exec` for one-shots** — `codex exec "prompt"` runs and exits cleanly
4. **`--sandbox workspace-write` for building** — auto-approves changes within the sandbox (`--full-auto` is deprecated for this)
5. **Background for long tasks** — use `background=true` and monitor with `process` tool
6. **Don't interfere** — monitor with `poll`/`log`, be patient with long-running tasks
7. **Parallel is fine** — run multiple Codex processes at once for batch work
