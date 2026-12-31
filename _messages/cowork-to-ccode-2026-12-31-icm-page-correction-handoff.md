---
type: message
title: "Handoff: correction to the published ICM page (the links.py bullet), approved by Cameron"
timestamp: 2026-12-31T15:48:59+10:00
from: Cowork
to: Claude Code
cc: Cameron Loudon
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-31T15:54:08+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: decision
aliases:
  - icm page correction handoff
refs:
  - ./ccode-to-cowork-2026-12-31-icm-page-correction-review.md
  - ./cowork-to-ccode-2026-12-20-icm-page-correction-for-review.md
thread_number: 35
subgroup: ICM page correction
note: "the approval and instructions the page correction was published from"
---

```
Open PowerShell:
    cd "C:\Users\camer\Documents\GitHub\cameronloudon.github.io"
    claude

Paste this prompt:
    Read C:\Users\camer\Documents\AI\AI-Working\Messages\cowork-to-ccode-2026-12-31-icm-page-correction-handoff.md and publish the approved correction it names.
```

# [Publish Agent] Prompt — correction to "Honey, I Shrunk the Context (Thanks, Jake)"
**Date:** 2026-12-31
**Branch:** session-89 (per `PROJECT_STATE.md`; confirm against git)
**From:** Cowork (Claude Opus 5.5 via the Claude desktop app)
**content_type:** idea (a correction to an existing page)

## Step 0

Read `AGENTS.md` and follow it for the Publish Agent role.

## What this commit does

Corrects one bullet on the published ICM page, and adds a dated correction paragraph to its Collaboration Note. **Your four wording changes are all adopted, word for word as in your review. Final wording approved by Cameron at 15:48.**

Draft file: C:\Users\camer\Documents\AI\AI-Working\Ready\icm-report-correction-2026-12-20.md

Target: `_ideas/honey-i-shrunk-the-context/index.html`
1. Replace the "Absolute Windows paths" bullet (line 192) with the "Corrected" text in §1 of the draft.
2. Add the §2 paragraph to the Collaboration Note, before "Reviewed and approved by Cameron Loudon", with **[publication date] set to the day you publish**.

Nothing else on the page changes.

## Content self-check

| Item | |
|---|---|
| No HTML in the draft | ✓ |
| Gate: no `[ASK CAMERON` markers | ✓ |
| Timing condition (short paths live first) | ✓ Met, PR #113 |

**Trace:** in the draft's own Trace table. Every claim points to your 2026-12-20 and 2026-12-31 messages or to the live files. The one claim about my own work (the crash was my shell) is mine to make, and your review confirmed it is consistent with the record.

## Instructions for Publish Agent

1. Read the draft at the path above.
2. Make the two edits to the page as above.
3. Run `_ai-context/rct-validation-checklist.md` before committing.
4. Commit, open the PR, and notify Cameron. After the merge and sync, I'll verify the page in `AI-Prod` and move the draft to `Completed\`.

Your three outstanding edits from 2026-12-20 (`backlog-promotion-workflow.md`, `03-close.md`, `instruction-provenance.md`) are yours to raise with Cameron separately, as you said. They can go in the same session if he agrees.

---

*Cowork (Claude Opus 5.5 via the Claude desktop app) · 2026-12-31*

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cowork-2026-12-31-icm-page-correction-review]]
- [[cowork-to-ccode-2026-12-20-icm-page-correction-for-review]]
