# Hermes Agent Skill Authoring Guide

Detailed reference for authoring in-repo SKILL.md files: frontmatter requirements, structure patterns, and verification.

## Required Frontmatter

```yaml
---
name: <skill-name>          # lowercase, hyphens/underscores, max 64 chars
description: <one-line>      # what the skill does, when to trigger
version: 1.0.0
---
```

## Size Limits

- SKILL.md body: <5k words (keep lean, move details to references/)
- References files: no hard limit, but include grep patterns if >10k words
- Total skill package: keep proportional to complexity

## Peer-Matched Structure

```
<skill-name>/
├── SKILL.md           # Required: metadata + procedural instructions
├── references/        # Optional: detailed knowledge banks
├── templates/         # Optional: starter files to copy
├── scripts/           # Optional: re-runnable automation
└── assets/            # Optional: images, icons
```

## Workflow

1. Create directory under appropriate category
2. Write SKILL.md with frontmatter + body
3. Add references/templates/scripts as needed
4. Run validation: `python scripts/quick_validate.py`
5. Test skill loading: `skill_view(name='<skill-name>')`

## Cross-Referencing Other Skills

In frontmatter:
```yaml
related_skills: [other-skill-1, other-skill-2]
```

In body text, link to other skills by name.

## Editing Existing In-Repo Skills

1. Load the exact target with `skill_view` in the current review, including `file_path` for an existing reference. When names collide, use the same qualified category/name on both read and write to avoid patching a project override.
2. Patch a unique excerpt from the loaded target. If `skill_manage` reports `old_string is required` despite a supplied `old_text`, retry the same exact excerpt with `old_string` and `new_string` on every patch in the batch. This is a field-name mismatch, not a missing passage; do not loosen the match or overwrite the file. Reserve a full-content patch for a necessary rewrite.
3. Check the batch result before reporting changes: one failed operation rolls back the whole batch. Validate against the intended loader.

## Common Pitfalls

1. **Duplicating content** — information should live in either SKILL.md or references, not both
2. **Missing frontmatter** — name and description are required
3. **Over-sized SKILL.md** — move detailed content to references/
4. **Broken relative links** — always use paths relative to skill root
5. Using a generic validator as the only check — also verify the target loader accepts the skill.

## Verification Checklist

- [ ] Frontmatter has name + description
- [ ] SKILL.md body is under 5k words
- [ ] All relative links resolve correctly
- [ ] No duplicate content between SKILL.md and references/
- [ ] Skill loads via skill_view() without errors
