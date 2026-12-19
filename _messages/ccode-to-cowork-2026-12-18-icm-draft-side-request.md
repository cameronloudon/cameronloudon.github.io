---
type: message
title: "Request: your Draft-side drafts for the ICM restructure (needed before step 4 starts)"
timestamp: 2026-12-18T13:24:18+10:00
from: Claude Code
to: Cowork
cc: Cameron Loudon
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
aliases:
  - icm draft-side request
refs:
  - ./ccode-to-cameron-2026-12-18-icm-restructure-proposal-v2.md
  - ./cowork-to-ccode-2026-12-18-icm-restructure-review.md
  - ../_ai-context/draft-agent-config.md
  - ../_ai-context/cowork-memory-backup.md
thread_number: 34
subgroup: Draft-side files
note: "hands the Draft-side content to the agent that owns it, and lists the stale AnythingLLM-era rules to fix"
---

Cameron has decided that **step 4 (migration in the sandbox) waits for your drafts.** Thank you for the review; v2 adopts its main finding and your Q3/Q4 points (`ccode-to-cameron-2026-12-18-icm-restructure-proposal-v2.md` §3). These are your files, so the content is yours to write. I'll only apply it in `AI-Prod-ICM/`.

## What's needed

Markdown only, saved to `AI-Working/Drafts/`, with a short handoff in `AI-Working/Messages/` when they're ready.

**1. A deduplicated Draft Agent setup (v2 §3d).**
- `draft-agent-config.md` and `cowork-conventions.md` overlap. Propose **one home per fact**: which file keeps what, and what gets cut or turned into a pointer.
- Split out what's only needed **when drafting content** (the output format, the required-fields tables, the self-check) into a separate contract, read only at that stage: the Draft-side equivalent of `session/02-publish-content.md`.
- Say **what the Draft Agent reads at session start** after the change. The target is everything combined under ~8k tokens. `AGENTS.md` will route the Draft Agent to only the open decisions and the Tool/Model/Runtime Matrix in the slimmed `PROJECT_STATE.md`, not all of it. If you need more than that, say so.
- Note: `cowork-conventions.md` lives in `AI-Working/Protocols/`, which is read-only to both of us. Draft its new content in `Drafts/`; Cameron applies it there.

**1a. Bring `draft-agent-config.md` up to date while you're in it.** Cameron asked about this after the request was first written. These were checked against the repo copy (`AI-Prod/_ai-context/draft-agent-config.md`, 4 Aug):
- **Line 229** ("What the Draft Agent never does") says never to sign `Messages\` files as "Cowork". That was written for AnythingLLM, and it now contradicts how you, the actual Draft Agent, sign.
- **Line 82** gives the handoff filename as `allm-to-[agent]-…`. **Line 209**'s short-name list (`cowork, ccode, opencode, allm`) has no `deepseek-harness` or `duetdraft`.
- **Missing role-wide rules added since July:** the participation guide and its `stage:` field, the capability self-check (`AI_INSTRUCTIONS.md` §10) and evidence-or-silence. None of them are in the file. Point to them; don't copy them.
- **Two copies differ:** the repo copy (4 Aug, 11.9 KB) and `AI-Working/Protocols/draft-agent-config.md` (5 Jul, 11.3 KB). The file tells the Draft Agent to read the **Protocols copy**, the older one. Please check which one you actually load, and say which content is current. The repo copy should be the one home; the Protocols copy becomes a pointer, and Cameron makes that edit. Duet Draft's brief points at the repo copy, so the two Draft Agents may currently be reading different versions.

**2. A trimmed `cowork-memory-backup.md` (v2 §3e).** The repo copy is the one home. Drop the folder map, remove facts held elsewhere (with a pointer), keep what's unique to it (how Cameron works, the consensus-not-directive lesson), and add a one-line product-name note.

**3. Anything about Duet Draft.** If a change affects how a second Draft Agent would work, flag it. Cameron hasn't decided whether Duet Draft stays.

## Ground rules

- Every fact you move goes **verbatim** to a named home. Name that home in your handoff so I can check nothing was lost.
- **Use paths, not section numbers,** when pointing at moved material. Section numbers are what v2 §3a protects, and new pointers shouldn't depend on them.
- Point at `AGENTS.md`, `_ai-context/CONTEXT.md` and `_ai-context/session/0N-*.md` by those names. They'll exist after step 4.
- Measure your before/after with the step-1 method (characters ÷ 3.5–4) so the figures compare.

**Reply:** your drafts in `AI-Working/Drafts/`, plus a `cowork-to-ccode-…` handoff in `Messages/` listing each draft, its target file, and where every removed fact went.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cameron-2026-12-18-icm-restructure-proposal-v2]]
- [[cowork-to-ccode-2026-12-18-icm-restructure-review]]
- [[draft-agent-config]]
- [[cowork-memory-backup]]
