---
name: git-commit
description: 'Execute git commit with conventional commit message analysis, intelligent staging, and message generation. Use when user asks to commit changes, create a git commit, or mentions "/commit". Supports: (1) Auto-detecting type and scope from changes, (2) Generating conventional commit messages from diff, (3) Interactive commit with optional type/scope/description overrides, (4) Intelligent file staging for logical grouping'
license: MIT
allowed-tools: Bash
---

# Git Commit with Conventional Commits

## Overview

Create standardized, semantic git commits using the Conventional Commits specification. Analyze the actual diff to determine appropriate type, scope, and message.

## Conventional Commit Format

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

## Commit Types

| Type       | Purpose                        |
| ---------- | ------------------------------ |
| `feat`     | New feature                    |
| `fix`      | Bug fix                        |
| `docs`     | Documentation only             |
| `style`    | Formatting/style (no logic)    |
| `refactor` | Code refactor (no feature/fix) |
| `perf`     | Performance improvement        |
| `test`     | Add/update tests               |
| `build`    | Build system/dependencies      |
| `ci`       | CI/config changes              |
| `chore`    | Maintenance/misc               |
| `revert`   | Revert commit                  |

## Breaking Changes

```
# Exclamation mark after type/scope
feat!: remove deprecated endpoint

# BREAKING CHANGE footer
feat: allow config to extend other configs

BREAKING CHANGE: `extends` key behavior changed
```

## Workflow

### 1. Analyze Diff

For each requested root, verify `git rev-parse --show-toplevel`, branch, upstream and destination. Process nested repositories independently; never stage a child's files or an unintended gitlink in its parent. Check `git status -buall`, **both** `git diff --cached` and `git diff`, and new file contents. In automation, parse `git status --porcelain=v1 -z -uall` without trimming leading spaces — both status columns matter.

Review complete blobs, not clipped display lines. Check credentials, personal identifiers, private hostnames, deployment paths and topology; inspect suspected matches in redacted context. Treat whitespace-only `git diff --check` findings as advisory for scheduled sync unless repository policy requires otherwise. Never normalize a signed file to silence whitespace warnings; verify its signature and compare the executable portion instead.

### 2. Stage Files (if needed)

**Never commit secrets.** During scheduled sync, exclude a questionable file, both sides of a rename and dependent changes. Preserve their worktree and index state. Continue with independent safe files in the same repository and with other repositories. Skip partially staged paths in unattended runs: `commit --only` takes the working copy, not just staged hunks.

Use an explicit list of reviewed whole files, never directories or globs. Include new files with `git --literal-pathspecs add -- "${new_paths[@]}"` only when that list is nonempty. Record approved contents and excluded index entries; recheck for concurrent edits immediately before committing. Re-review changed candidates or defer them.

For mixed worktrees, isolate the requested hunks and test the staged snapshot rather than the entire working tree; avoid committing unrelated WIP just because it shares a file. Before using an alternate index, record the normal index and HEAD; a commit through the alternate index advances HEAD but leaves the normal index unchanged, making committed changes appear as staged reversions. Afterward, inspect `git diff --cached` and reconcile only paths whose normal index was confirmed clean before the commit; preserve any pre-existing or concurrently staged changes. Verify the commit tree and final status in each nested repository.

### 3. Generate Commit Message

Analyze the diff to determine:

- **Type**: What kind of change is this?
- **Scope**: What area/module is affected?
- **Description**: One-line summary of what changed (present tense, imperative mood, <72 chars)

### 4. Execute Commit

```bash
# Reviewed whole files only; never fall back to the full index for an empty list.
if (( ${#approved[@]} )); then
  git --literal-pathspecs commit --only -m "$message" -- "${approved[@]}"
fi
```

Alternative, only when the entire index is approved (including any selectively staged hunks):

```bash
git commit -m "$(cat <<'EOF'
<type>[scope]: <description>

<optional body>

<optional footer>
EOF
)"
```

### 5. Verify and, only when authorized, publish

Compare each commit's paths and blobs with the approved snapshot and verify excluded index entries are unchanged. Resolve the live upstream SHA with `git ls-remote --exit-code "$remote" "$ref"` using the full branch ref. Require a known ancestor and inspect **every** outgoing commit, including pre-existing ones and their messages: a later deletion does not remove a secret from history. If that history is unsafe or cannot be verified, withhold the branch without rewriting it.

Push only the reviewed tip with `git push --no-follow-tags "$remote" "$sha:$ref"`. Read the remote ref again and compare it with the reviewed SHA and current HEAD. Separately run `git status -buall`: matching commits do not prove a clean worktree. Report each repository's commit, verified push, skipped files and safe reasons in concise Russian. For scheduled jobs, inspect the run report, not just scheduler success. Test selective sync against a disposable bare remote with one approved file, one excluded staged file and one excluded untracked file; assert only the approved file arrived and the others retained their original states.

## Best Practices

- One logical change per commit
- Present tense: "add" not "added"
- Imperative mood: "fix bug" not "fixes bug"
- Reference issues: `Closes #123`, `Refs #456`
- Keep description under 72 characters
- Never include absolute paths from the computer creating the commit in the commit message.

## Git Safety Protocol

- Never persist Git configuration changes as a side effect of committing or pushing. Use per-command options for authentication.
- NEVER run destructive commands (--force, hard reset) without explicit request
- NEVER skip hooks (--no-verify) unless user asks
- NEVER force push to main/master
- If commit fails due to hooks, fix and create NEW commit (don't amend)
