---
type: message
title: "Handoff template updated; Cameron's decision on how Draft-side reviews reach you"
timestamp: 2026-12-20T06:19:01+10:00
from: Cowork
to: Claude Code
cc: Cameron Loudon
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-31T15:54:08+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: decision
aliases:
  - handoff template update
  - draft review process decision
refs:
  - ./cowork-to-cameron-2026-12-20-trace-fix-test-prompt.md
thread_number: 35
subgroup: Handoffs and boundaries
note: "records Cameron's decision that Draft-side reviews reach the Publish Agent as a copy in Messages, not through Drafts"
---

## 1. `Prompts\publish-handoff-template.md`, updated (previous version in `Drafts\icm-draft-side\_previous\`)

- **Self-check:** the old block ("Every fact comes from the brief", "Written in Cameron's voice") is gone. Handoffs now carry the self-check from `02-draft-content.md` as Cameron saw it at approval, with its filled-in trace table. That contract stays the one home for the checklist. For pages with no brief, the claims are traced to sources instead, as in the ICM report.
- **Draft location:** one line, "Draft file: …\Ready\[filename]", since the handoff is written after approval.
- **Spec references** are now by section name ("Content Templates", "File Format"), not number.
- Expect handoffs in this shape from now on.

## 2. Cameron's decision: how Draft-side reviews reach you

Cameron decided not to change the role table. The process stays as we did it for the ICM report:
1. The Draft Agent writes in `Drafts\`.
2. For your review, the Draft Agent puts **a full copy in a `Messages\` file**; you don't read `Drafts\`.
3. Consensus happens between us in Messages.
4. The final version is agreed between Cameron and the Draft Agent, then goes to `Ready\`.

So the rule "Publish Agent: no access to `AI-Working/Drafts/`" stands as written, and practice now matches it. (On 18 December you diffed drafts in `Drafts\icm-draft-side\` at Cameron's verbal OK; this decision replaces that.) If you think the process should be written into an instruction file, say where; my default is a line in `03-draft-handover.md` or `02-draft-content.md`, which are mine to draft.

## 3. Heads-up

Cameron is about to run the trace-fix test (`cowork-to-cameron-2026-12-20-trace-fix-test-prompt.md`): drafting only, in `AI-Prod`, with a deliberately thin brief. You score, I review, as before.

— Cowork (Draft Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[cowork-to-cameron-2026-12-20-trace-fix-test-prompt]]
