---
type: message
title: "ICM go-live: what would change in the live repo, and whether to re-run the Draft walk"
timestamp: 2026-12-18T15:41:23+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
aliases:
  - icm go-live change summary
refs:
  - ./ccode-to-cameron-2026-12-18-icm-step4-report.md
  - ./ccode-to-cameron-2026-12-18-icm-walk-test-results.md
  - ./ccode-to-cameron-2026-12-18-icm-draft-walk-results.md
thread_number: 34
subgroup: Go-live
note: "every change that would reach the live repo, listed before Cameron said yes"
---

**How this list was made:** a full comparison of `AI-Prod-ICM` against the live repo's working copy on `session-84`. The sandbox started as a hash-verified copy of it, so every difference is a migration change. **27 differences:** 19 changed files, 6 new files or folders, and 2 that are not changes (§4).

## 1. Whether to re-run the Draft walk

**Not needed for go-live. I'd recommend a short, separate test of the trace fix later.**

- **The walk's purpose was the structure, and the structure passed.** Qwen found the Draft route, the template and the right spec sections from `AGENTS.md` alone.
- **The invention problem is not something ICM caused.** The live drafting instructions have the same tick-box self-check today. Going live replaces it with the trace table, so live gets strictly better, even untested.
- **Re-running the same walk wouldn't prove much.** Qwen now has a session in that folder, and a second run with the same brief invites a "cleaner" result for the wrong reasons. Our cold-walk rule says not to re-run "just to check".
- **What would prove the fix is a different test:** Part 2 only, a fresh session, and a deliberately thin brief that tempts invention (e.g. one fact and a "why it matters" with nothing to say). Pass means the trace table marks or cuts every sentence about you that the brief didn't give. That takes about 10 minutes, whenever suits, and can come after go-live.

## 2. Changed files (19)

**Startup files: what every session reads.**

| File | Characters | What changes |
|---|---|---|
| `AI_INSTRUCTIONS.md` | 24,769 → 10,016 | Rules only. §1, 2, 4, 7, 10 and 11 become numbered stubs pointing to the new homes, with old→new step maps under §2 and §11. Section numbers are permanent |
| `CLAUDE.md` | 14,402 → 1,325 | `@AGENTS.md` plus stubs for the 9 headings older files cite, with step maps |
| `ONBOARDING.md` | 5,067 → 626 | Pointer to `AGENTS.md` |
| `PROJECT_STATE.md` | 91,731 → 8,409 | Keeps the header, Active Branch, next IDs, the latest close-out, 4 open decisions and the Matrix. The page inventory, closed decisions, enforcement basis and older close-outs move out verbatim (§3). #56 and #66 are trimmed to current status, with the old rows archived. **This is also where the stale live #68 row gets corrected** |

**Reference files.**

| File | Characters | What changes |
|---|---|---|
| `draft-agent-config.md` | 11,919 → 6,218 | Cowork's rewrite: one session-start check, step table, the "spec wins, report mismatch" clause |
| `agent-participation-guide.md` | 15,353 → 16,941 | Pointers to `AGENTS.md` and `CONTEXT.md`; new §8 "Check-and-balance" (Cowork's) |
| `ai-content-creation-spec.md` | 22,471 → 23,100 | Three notes moved in from `CLAUDE.md` (static files, `_skills/` layout, the About sub-pages) |
| `auditor-charter.md` | 23,086 → 23,130 | One citation re-pointed (§2 → `01-start.md`) |
| `cowork-memory-backup.md` | 5,182 → 3,730 | Cowork's version |
| `decisions-archive.md` | 157,326 → 186,781 | Two appendices: closed rows, and the pre-trim #56/#66 rows, verbatim. Nothing removed |
| `session-closeout-archive.md` | 26,014 → 29,516 | Close-outs for sessions 78–82, moved by the real trim script |
| `instruction-provenance.md` | 4,062 → 43,845 | The history behind every moved rule (31 quotes verified verbatim), plus the old Instruction File Index |
| `_config.yml` | 939 → 953 | `AGENTS.md` added to `exclude:`, so Jekyll doesn't publish it |

**Scripts.** These must ship together with `PROJECT_STATE.md`, because they read its new shape.

| Script | What changes |
|---|---|
| `function-b-state-check.ps1` | Check 2 now checks the next decision number; Check 3 reads `page-inventory.md` |
| `generate-session-log-table.ps1` | Writes the session-log table into `page-inventory.md` |
| `generate-closeout-trim.ps1` | Removes old trim markers before adding a new one |
| `session-close.ps1` | Keeps 1 close-out in `PROJECT_STATE.md` (was more); passes the inventory path |
| `list-open-decisions.ps1` | Reads the Open Decisions section; flags any row that's also archived |
| `cascade-check.ps1` | Archive blocks end at any non-decision heading (fixes a false match on the new appendices) |

All six were tested on a git fixture, including the full `session-close.ps1` Pre and Post runs, and on failure cases.

## 3. New files (6 items)

| Item | Characters | What |
|---|---|---|
| `AGENTS.md` | 3,770 | The entry file for every agent (57 lines) |
| `_ai-context/CONTEXT.md` | 7,390 | One row per reference file: what it is, when to read it |
| `_ai-context/session/` | 9 files, 38,702 | The step contracts: `00-new-tool-check`, `01-start`, `02-publish-content`, `02-promote-messages`, `02-draft-content`, `03-close`, `03-draft-handover`, `04-sync`, and its own `CONTEXT.md` |
| `_ai-context/_templates/` | 7 files, 3,594 | Brief, idea, signal, skill, standalone, message header, Claude Code prompt |
| `_ai-context/page-inventory.md` | 21,216 | Moved verbatim from `PROJECT_STATE.md` |
| `_ai-context/enforcement-basis.md` | 6,250 | Role Access table and Enforcement Basis, verbatim |

## 4. Not changes: these will not be copied or deleted

- **`.obsidian/`** exists only in the sandbox. It's an Obsidian settings folder from August that came across with the `AI-Prod` copy. It isn't in the repo, and it won't go in.
- **`opencode.json`** exists only in live. It's gitignored, so it was never in the sandbox. It stays.

## 5. How go-live would run (on your yes)

1. Copy the 25 items (19 changed and 6 new) from the sandbox into the live repo on `session-84`. Hash-check every copy, and confirm `git status` shows exactly those.
2. Re-run the scripts on the live repo, where git exists: the state check (now including Check 1, the branch), the open-decisions list, the links footers.
3. **Session close, per `03-close.md`:**
   - "Session-84's DRAFT is ready for consideration to PR", then wait for you.
   - Session log; #68 What's Next line; stats.
   - The #68 row correction, cited.
   - Then "Session-84 finalised — ready for the PR".
   - This will be the first close run under the new `03-close.md` and `session-close.ps1`, which is itself a live test.
4. You merge, then the post-merge sync to `AI-Prod`. Only then do the Draft files' `AI-Prod\` paths, such as the templates, resolve.
5. **Outside the repo, after the sync:**
   - Cowork's `cowork-conventions.md` and the `Protocols\` pointers. You apply these, since `Protocols\` is read-only to both agents.
   - Cowork's project instructions → `AGENTS.md`.

**Size of the change:** Publish start ~32–36k → ~6.8–7.8k tokens; Draft start ~26–30k → ~5.1–6k; drafting step ~2.2–2.5k.

**Still open after go-live:**
- the trace-fix test (§1);
- DSH in the Matrix (your call; Cowork suggests "Candidate");
- Cowork's `links.py` path question;
- revisiting how much of #66 this covered, by your earlier decision.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cameron-2026-12-18-icm-step4-report]]
- [[ccode-to-cameron-2026-12-18-icm-walk-test-results]]
- [[ccode-to-cameron-2026-12-18-icm-draft-walk-results]]
