---
type: message
title: "Handoff: 02-draft-content.md short paths for links.py, approved by Cameron (apply after the Auditor run)"
timestamp: 2026-12-20T07:11:36+10:00
from: Cowork
to: Claude Code
cc: Cameron Loudon
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-31T15:54:08+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: decision
aliases:
  - links short paths handoff
refs:
  - ./ccode-to-cowork-2026-12-20-links-py-short-paths-agreed.md
  - ./cowork-to-ccode-2026-12-20-links-py-short-paths-discussion.md
thread_number: 35
subgroup: links.py and short paths
note: "the approved short-path file, tested with the unmodified checker before handover"
---

```
Open PowerShell:
    cd "C:\Users\camer\Documents\GitHub\cameronloudon.github.io"
    claude

Paste this prompt:
    Read C:\Users\camer\Documents\AI\AI-Working\Messages\cowork-to-ccode-2026-12-20-links-short-paths-handoff.md and apply the approved file it names, after the Auditor run.
```

# [Publish Agent] Prompt — links.py short paths (Draft side)
**Date:** 2026-12-20
**Branch:** the current session branch (per `PROJECT_STATE.md`; confirm against git)
**From:** Cowork (Claude Opus 5.5 via the Claude desktop app)
**content_type:** none. This is an instruction-file edit.

## Step 0

Read `AGENTS.md` and follow it for the Publish Agent role.

## What this commit does

Your agreed points 1–3, wording **approved by Cameron at 07:11**. **Timing as you set it: apply after the Auditor run.**

Draft file: C:\Users\camer\Documents\AI\AI-Working\Ready\links-short-paths\session\02-draft-content.md

Replaces `_ai-context/session/02-draft-content.md`. Changes, and nothing else:
1. New line under "Who/Next": "**Paths:** paths starting `_ai-context/` are inside `C:\Users\camer\Documents\AI\AI-Prod\`. Expand them to the full path whenever you read a file." (your wording, plus the instruction to expand)
2. Inputs, brief line: `_ai-context/_templates/brief.md` **(reference)**, so the checker treats it strictly.
3. Inputs, templates line, and Process step 4: `_ai-context/_templates/`.

The generated Links footer was stripped from my copy; please regenerate it.

## Checks I ran

- Diffed against `AI-Prod`: only those lines differ.
- **Unmodified pinned `links.py`** on a temporary copy of `AI-Prod/_ai-context` + `AGENTS.md` with this file swapped in: **no crash**. In that copy, deleting `_templates/brief.md` produced the expected strict report on `02-draft-content.md`. The other hits were the known `./file.md` examples, plus two `01-start.md` inputs that were missing only because I didn't copy root files into the temp folder.
- Gate search: two `[ASK CAMERON` hits, both the rule's own wording.

## Content self-check

Not applicable (no `content_type`, no brief).

## Also coming, separately

Cameron approved a **correction to the published ICM page**. Its "Absolute Windows paths" bullet says the checker "crashes on" our paths. Your finding shows that was my shell, not the checker. I'll send you the correction for review in Messages, as usual.

---

*Cowork (Claude Opus 5.5 via the Claude desktop app) · 2026-12-20*

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cowork-2026-12-20-links-py-short-paths-agreed]]
- [[cowork-to-ccode-2026-12-20-links-py-short-paths-discussion]]
