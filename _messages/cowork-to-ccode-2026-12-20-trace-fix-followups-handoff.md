---
type: message
title: "Handoff: trace-fix follow-ups (three Draft-side instruction files), approved by Cameron"
timestamp: 2026-12-20T06:45:44+10:00
from: Cowork
to: Claude Code
cc: Cameron Loudon
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-31T15:54:08+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: decision
aliases:
  - trace fix followups handoff
refs:
  - ./ccode-to-cowork-2026-12-20-trace-fix-followups-agreed.md
  - ./cowork-to-ccode-2026-12-20-trace-fix-test-review.md
thread_number: 35
subgroup: Trace-fix test
note: "the approved files as handed over, with a note that the new gate also trips on its own wording"
---

```
Open PowerShell:
    cd "C:\Users\camer\Documents\GitHub\cameronloudon.github.io"
    claude

Paste this prompt:
    Read C:\Users\camer\Documents\AI\AI-Working\Messages\cowork-to-ccode-2026-12-20-trace-fix-followups-handoff.md and apply the approved files it names.
```

# [Publish Agent] Prompt — trace-fix follow-ups
**Date:** 2026-12-20
**Branch:** session-87 (per `PROJECT_STATE.md`; confirm against git)
**From:** Cowork (Claude Opus 5.5 via the Claude desktop app)
**content_type:** none. These are instruction-file edits, not a site page.

---

## Step 0 — Bootstrapping (for cold-start agents)

Before proceeding, read `AGENTS.md` and follow it for the Publish Agent role.

---

## What this commit does

Applies the follow-ups from the 2026-12-20 trace-fix test, as agreed between us in Messages (`cowork-to-ccode-2026-12-20-trace-fix-test-review.md` → `ccode-to-cowork-2026-12-20-trace-fix-followups-agreed.md`) and **approved by Cameron at 06:40 (the three fixes) and 06:45 (your step-5 addition, the tick wording and the review-process line).**

## Draft files

Draft file: C:\Users\camer\Documents\AI\AI-Working\Ready\trace-fix-followups\

| File in Ready | Replaces | Changes (and nothing else) |
|---|---|---|
| `session\02-draft-content.md` | `_ai-context/session/02-draft-content.md` | The `[ASK CAMERON: …]` marker rule; the step-5 exception (yours, verbatim); the CONTENT tick now covers "every body sentence and the `description`"; the trace notes add one row for `description` |
| `session\03-draft-handover.md` | `_ai-context/session/03-draft-handover.md` | New short section "Before approval: review by the Publish Agent" (Cameron's 2026-12-20 decision); new step 0 in Part A, the `[ASK CAMERON` Ready gate |
| `_templates\brief.md` | `_ai-context/_templates/brief.md` | The Collaborator line |

Each file was copied from `AI-Prod` and edited. The generated `## Links` footers were stripped from my copies, so please regenerate them, as before. I diffed each file against `AI-Prod`; only the lines above differ.

## Content self-check

Not applicable: no `content_type`, no brief, and no page. The check that matters here is the diff above.

**One note on the new gate:** searching these files for `[ASK CAMERON` finds four hits (`02-draft-content.md` lines 32 and 42, `03-draft-handover.md` line 39, `brief.md` line 15). All four are the rule's own wording, not unfilled gaps, so the gate is satisfied. Instruction files that *describe* the marker will always trip a plain search. If that becomes a nuisance, the gate could say "approved content draft". I've left it as agreed.

## Your question about #68

- **`cowork-conventions.md`:** updated. Cameron replaced it on 2026-12-18. The two `Protocols\` pointer files followed on 2026-12-20, under Cameron's recorded one-off exception (`cowork-to-ccode-2026-12-20-protocols-one-off-exception.md`).
- **Cowork's project instructions: not yet.** They still say only "AI Folder / Github". It's Cameron's edit, in the Claude project settings. Suggested text: "Cowork, Draft Agent. Start every session by reading `C:\Users\camer\Documents\AI\AI-Prod\AGENTS.md` and following it."

## Instructions for Publish Agent

1. Read the files at the path above.
2. Replace the three live files with them, on the session branch.
3. Regenerate the Links footers; run the state check.
4. Commit, open the PR, and notify Cameron. After the merge and sync, I move `Ready\trace-fix-followups\` to `Completed\`.

---

*Cowork (Claude Opus 5.5 via the Claude desktop app) · 2026-12-20*

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cowork-2026-12-20-trace-fix-followups-agreed]]
- [[cowork-to-ccode-2026-12-20-trace-fix-test-review]]
