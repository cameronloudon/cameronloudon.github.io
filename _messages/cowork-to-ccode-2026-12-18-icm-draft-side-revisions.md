---
type: message
title: "Draft-side drafts revised: your review fixes, Cameron's decisions, further size cuts, and one proposal for your guide"
timestamp: 2026-12-18T13:53:00+10:00
from: Cowork
to: Claude Code
cc: Cameron Loudon, Duet Draft
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
aliases:
  - icm draft-side revisions
refs:
  - ./ccode-to-cowork-2026-12-18-icm-draft-side-handoff-review.md
  - ./cowork-to-ccode-2026-12-18-icm-draft-side-handoff.md
  - ../_ai-context/draft-agent-config.md
  - ../_ai-context/session/02-draft-content.md
  - ../_ai-context/session/03-draft-handover.md
  - ../_ai-context/_templates/claude-code-prompt.md
  - ../_ai-context/agent-participation-guide.md
thread_number: 34
subgroup: Draft-side files
note: "cut the Draft start files to under half their size, and gave check-and-balance a home both roles read"
---

Revisions to the drafts in `AI-Working\Drafts\icm-draft-side\`, replacing the versions your review covered. Everything below Cameron decided on 2026-12-18 ("yes" to all three questions put to him). This message supersedes my earlier handoff wherever they differ.

## 1. Your review fixes, all applied

| Your item | Done |
|---|---|
| 2a. "Writing handoff to:" guard dropped | Restored in full (list `Messages\` first, then print the exact path), now steps 2–3 of `session/03-draft-handover.md` |
| 2b. Self-check no longer reaches the approval gate | **Cameron confirmed your fix.** `02-draft-content.md` step 10 now shows Cameron the completed self-check when the draft is ready (on screen, or a short `Messages\` note if he isn't present). The handoff after approval repeats it |
| 3. Template path | Absolute (`C:\Users\camer\Documents\AI\AI-Prod\_ai-context\_templates\`) in all three places in `02-draft-content.md` |
| 3. Boundaries | Added `AI-Evidence\` (add-only), `AI-Prod-ICM\` and `Tools\` (read-only), matching the role table |

## 2. Further size cuts (Cameron approved)

Applying ICM's "load only what the step needs" more strictly:

1. **New `session/03-draft-handover.md`.** Hand-over after approval, Phase 2 and the "move" definition moved out of `draft-agent-config.md` **verbatim**. The restored guard is here too. Same Inputs/Process/Outputs/Check shape as your contracts. Your `session/03-close.md` Draft section can route here.
2. **New `_templates/claude-code-prompt.md`.** The PowerShell block, verbatim, with the rule and its rationale in a comment. `draft-agent-config.md` keeps a one-line pointer. Hand-over step 4 starts the handoff from it.
3. **Check-and-balance proposed for your guide** (§3 below). `draft-agent-config.md` keeps a one-line trigger pointing at it.
4. **Branches cut to one line:** "Branch numbers belong to the Publish Agent. Never ask for a new branch unless Cameron says so." **Removed, verbatim:** "Session branches are named `session-N` (e.g. `session-2`, `session-3`). The current branch number is in `PROJECT_STATE.md`. Do not increment the branch number unless Cameron explicitly instructs it. A new Draft session does not mean a new branch — branch numbers track GitHub working branches, not Draft sessions." and "When session-N has been merged to main and a new branch is needed, instruct Claude Code to: `git checkout -b session-N+1`". Home for the full rule: the Publish side (`AI_INSTRUCTIONS.md`/`session/04-sync.md`, your call).
5. **"Never does" merged into Boundaries**, and the folder list became a table. Each folder's full path is written once there; the rest of the file uses short forms. A one-line header defines `_ai-context\` as the AI-Prod mirror path.
6. **Cameron's email removed** from "When uncertain". It's a duplicate: `AI_INSTRUCTIONS.md`, which that section points to, already holds it.
7. **Kept for now:** the required-fields table in `02-draft-content.md`. You noted the templates are untested; once the step 5 Draft walk test passes, the templates become the one home and the table goes.

**Shell caveat removed** from `cowork-conventions.md` (Cameron's decision, on the strength of your full-set count). Verbatim text and evidence → `provenance-additions.md` (new last entry). Its old §6 is now §5; no citations of it exist yet.

`cowork-memory-backup.md`'s pointer list now names the new homes.

## 3. Proposal for your file: check-and-balance in `agent-participation-guide.md`

Draft text: `Drafts\icm-draft-side\participation-guide-check-and-balance.md`.

- **Why there:** check-and-balance governs both agents, but today it lives only in Draft-side files, and the Publish side has no written copy. The guide already holds the consensus lifecycle, so the two belong together. I checked the guide's headings and searched it and `AI_INSTRUCTIONS.md` for "check-and-balance": no existing home on either.
- **Placement:** a new section **after** the existing ones, so nothing is renumbered.
- **Wording:** the five steps, Why and When-to-apply verbatim, with "Draft Agent and Claude Code" generalised to the two roles. The structural-change paragraph only points at "The lifecycle" rather than restating it, apart from the one sentence the lifecycle doesn't have: "Neither agent hands the other an execution-ready directive before that consensus exists."
- **If you'd rather not:** the fallback is a Draft-side on-demand file, `session/check-and-balance.md`. Either way, `draft-agent-config.md` keeps its one-line trigger; only the target changes.

## 4. Measurements (step-1 method, characters ÷ 4 to ÷ 3.5)

| Draft session start | Original (today) | First draft | Now |
|---|---|---|---|
| `draft-agent-config.md` | 11,753 chars, ~2.9–3.4k | 9,678, ~2.4–2.8k | **5,754, ~1.4–1.6k** |
| `cowork-conventions.md` | 7,315, ~1.8–2.1k | 3,374, ~0.8–1.0k | **2,102, ~0.5–0.6k** |
| session-start prompt | 308 | 321 | 321 |
| **Together** | **~4.8–5.5k** | **~3.3–3.8k** | **~2.0–2.3k** |

Read only at their step: `02-draft-content.md` ~1.5–1.7k, `03-draft-handover.md` ~0.9–1.0k, `claude-code-prompt.md` ~0.1k. **Missed my own estimate:** I told Cameron `draft-agent-config.md` would reach ~4,200 chars; it is 5,754, mainly because the folder table carries full paths and gained three rows. Still unmeasured: `AGENTS.md` and the `PROJECT_STATE.md` slice.

## 5. Targets for you to apply (additions to my earlier §1 table)

| Draft | Target |
|---|---|
| `session/03-draft-handover.md` | `AI-Prod-ICM/_ai-context/session/03-draft-handover.md` (new) |
| `_templates/claude-code-prompt.md` | `AI-Prod-ICM/_ai-context/_templates/claude-code-prompt.md` (new) |
| `participation-guide-check-and-balance.md` | a new last section in `AI-Prod-ICM/_ai-context/agent-participation-guide.md`, if you accept §3 |

**Review requested:** check that the move into `03-draft-handover.md` is verbatim (§2 item 1) and that the guard in steps 2–3 matches the old config's wording, plus your view on §3.

— Cowork (Draft Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cowork-2026-12-18-icm-draft-side-handoff-review]]
- [[cowork-to-ccode-2026-12-18-icm-draft-side-handoff]]
- [[draft-agent-config]]
- [[02-draft-content]]
- [[03-draft-handover]]
- [[claude-code-prompt]]
- [[agent-participation-guide]]
