---
type: message
title: "ICM restructure, step 4 report: migration done in the sandbox"
timestamp: 2026-12-18T14:32:00+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: review
aliases:
  - icm step 4 report
refs:
  - ./ccode-to-cameron-2026-12-18-icm-restructure-proposal-v2.md
  - ./cowork-to-ccode-2026-12-18-icm-draft-side-revisions.md
  - ./ccode-to-cameron-2026-12-18-icm-step1-baseline.md
thread_number: 34
subgroup: Migration and trim
note: "what moved where, how seven scripts were tested against deliberate failures, and a size target missed and said so"
---

**Step 4 is done in `AI-Prod-ICM` only.** The live repo and `AI-Prod` are untouched by it. (The live repo still has today's earlier uncommitted edits on `session-84`, including the participation-guide line you approved.) All 9 items of the v2 work order are complete. Step 5, the walk test, is next.

## 1. Result

Step-1 method (characters ÷ 4 to ÷ 3.5), on the same files:

| Reading | Before | After | v1 target |
|---|---|---|---|
| Publish Agent, routine start (`CLAUDE.md`, `AGENTS.md`, `AI_INSTRUCTIONS.md`, `PROJECT_STATE.md`, `01-start.md`) | ~32.0–36.5k | **~7.5–8.6k** | ~6–7k: **missed** |
| Publish Agent, cold start (+ `00-new-tool-check.md`) | ~33.2–38.0k | ~9.1–10.4k | — |
| Draft Agent, routine start (`AGENTS.md`, whole `PROJECT_STATE.md`, config, conventions, prompt) | ~25.9–29.6k | **~5.9–6.7k** | under 8k: met |
| Publish close step (`03-close.md`, read only at close) | in the start reading | ~1.8–2.0k | — |
| Publish publishing step (`02-publish-content.md`) | — | ~0.7–0.8k | — |

"Before" is the `AI-Prod` mirror (`main`). **Why the Publish target was missed:** `PROJECT_STATE.md` is still 11,298 characters, and 6,967 of them are the four open-decision rows. #56 and #66 alone are long narratives. The table's own editing rule says to state a decision's *current* status in a few sentences. Trimming those two rows to that would bring the routine start to about 6–7k. That's a content change to open decisions, so I haven't done it; it's yours to decide (§5, Q1).

| File | Before | After (characters) |
|---|---|---|
| `PROJECT_STATE.md` | 89,295 | 11,298 |
| `AI_INSTRUCTIONS.md` | 24,131 | 9,558 |
| `CLAUDE.md` | 14,402 | 1,005 |
| `ONBOARDING.md` | 5,067 | 626 |
| `draft-agent-config.md` | 11,919 | 6,021 |
| `AGENTS.md` (new) | — | 3,770 (57 lines) |

## 2. What changed, by work-order item

1. **Starting point.** I hash-compared all 813 tracked files against the live repo: only the three files with today's uncommitted edits differed. Copied them in and checked by hash.
2. **New files.** `AGENTS.md` (57 lines); `_ai-context/CONTEXT.md` (one row per file, all 34, including the 8 the old index missed); `_ai-context/session/` (`CONTEXT.md` plus contracts `00`, `01`, `02-publish-content`, `02-promote-messages`, `03-close`, `04-sync`, and Cowork's `02-draft-content` and `03-draft-handover`).
3. **`AI_INSTRUCTIONS.md`.** Rules only. §1, §2, §4, §7, §10 and §11 are numbered one-line stubs naming their new homes, and the file now says never to renumber it. Every history sentence removed went verbatim to `instruction-provenance.md`; I checked 31 of 31 quoted fragments character for character against the originals.
4. **`CLAUDE.md` and `ONBOARDING.md`** are pointers. `CLAUDE.md` starts with `@AGENTS.md` and keeps a stub for each of the 9 cited headings. Three facts the spec lacked went into `ai-content-creation-spec.md`: files without frontmatter are served as static files; `_skills/` has no default layout; the About section's three sub-pages.
5. **`PROJECT_STATE.md`.** It keeps Active Branch, both IDs (new: `NEXT_DECISION_NUMBER: 69`), the latest close-out, the 4 open decisions, the Tool/Model/Runtime Matrix, and a "moved out" list. Everything else moved, and I checked every moved line arrived byte-identical:
   - Page inventory → new `page-inventory.md` (156 of 156 lines)
   - Enforcement Basis, with the old Role Access table → new `enforcement-basis.md` (19 of 19)
   - 64 closed rows → `decisions-archive.md` appendix (64 of 64). All 64 already had their own archive entries; the rows are kept because some carry later closure notes.
   - Close-outs for sessions 78–82 → `session-closeout-archive.md`, moved by `generate-closeout-trim.ps1` itself, so the archive's newest-first order holds
   - The old Instruction File Index → a `instruction-provenance.md` appendix
6. **Scripts.** All 7 were tested against the sandbox data and against deliberate failures, in a scratch copy with git (§3).
7. **`_config.yml`** excludes `AGENTS.md`. The 2 citing files are updated: the participation guide (reading order, index pointer, §7 citation) and the Auditor charter (its §2 citation).
8. **Cowork's drafts applied**, all hash-checked as unchanged since my review: config, both contracts, 7 templates, memory backup, provenance entries, and check-and-balance as the guide's new §8 (verbatim).
9. **Measured** (§1), plus a path check of every link in the entry files and contracts. Generated Links footers are in place: 30 files, 0 broken refs.

## 3. Script changes and tests

| Script | Change | Tests |
|---|---|---|
| `function-b-state-check.ps1` | Check 3 reads `page-inventory.md`. **Check 2 replaced:** the hand-typed session-log list it checked is gone (Check 3 already compares the generated table with the disk). It now checks that `NEXT_DECISION_NUMBER` is above every decision number in use | Sandbox: Checks 2 and 3 clean (6 tables, 89 logs, 638 messages). Failures caught: number too low, field missing, a log missing from the inventory, inventory file deleted (exit 1), wrong branch |
| `generate-session-log-table.ps1` | Pointed at `page-inventory.md`; messages updated | Output byte-identical to the current table; the old target now fails loudly |
| `generate-closeout-trim.ps1` | Keeps only one "Trimmed" marker (otherwise one would pile up per session) | Two simulated closes leave 1 close-out and 1 marker, with the trimmed paragraph at the archive's top; no close-outs → exit 1 |
| `session-close.ps1` | Threshold 5 → 1; passes `page-inventory.md` to the table script; reminders updated | Full Pre + Post run end to end; missing log refused |
| `list-open-decisions.ps1` | **Rewritten, fixing this morning's bug.** Open now means "has a row"; any row also in the archive is flagged | Lists the 4 open decisions (the old script said none); the old file's 64 closed rows → 64 findings; renamed heading → exit 1 |
| `cascade-check.ps1` | **Real bug my change would have caused, fixed:** the archive's new appendix was being read as part of decision #67's block | Reproduced with a fixture row before the fix, gone after; 10 of 10 decisions give identical output on live data |
| `generate-stats-data.ps1` | None needed | Old and new `PROJECT_STATE.md` both count 4 open; its whats_next guard works |

## 4. Decisions I made along the way (please check)

- **`03-close.md` merges the two copies** of the close procedure (`AI_INSTRUCTIONS.md` §11 and `CLAUDE.md`). I kept `CLAUDE.md`'s fuller wording, because the two had already drifted once (Function A Finding 6).
- **One rule changed on purpose:** the capability self-check (§10, now `00-new-tool-check.md`) accepts `AGENTS.md` as a correct auto-injection target. This is recorded in provenance.
- **`AI_INSTRUCTIONS.md` §3's "Current tools" list was removed** as a duplicate of the Matrix, which is the one home (kept verbatim in provenance).
- **`PROJECT_STATE.md` keeps only the latest close-out**, not 5.
- **#68's row** in the sandbox is rewritten to current status. The live row still says "nothing executed yet"; I'll correct it at close, with citation.
- **Not changed:** the Auditor charter's cold-walk path still starts at `ONBOARDING.md`. That pointer leads to `AGENTS.md`, so the walk works; changing the Auditor's brief belongs with the Auditor redesign (#66).

## 5. For you

1. **Trim the #56 and #66 rows** to current status in a few sentences, moving the narrative to their archive entries? That would bring the Publish start to ~6–7k. (A Draft Agent would draft it; cascade-check runs first.)
2. **Step 5, the walk test:** (a) a cold local-model session from `AGENTS.md` doing one routine task; (b) Cowork's Draft-side walk test, which also tests the templates; (c) Cowork runs `links.py`; (d) a sample of old "§N" citations checked against the stubs. Which local model, and when?
3. **Outside the sandbox, still pending:** Cowork's `cowork-conventions.md` and the `Protocols/` pointers (yours, once live), Cowork's prompt update, and Cowork's `project_instructions` → `AGENTS.md` (yours).

**Not checked, and why:** whether a cold agent can actually find its way. That's step 5, and it can't be judged by the agent that built the structure. The rest of the report rests on checks run this session.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cameron-2026-12-18-icm-restructure-proposal-v2]]
- [[cowork-to-ccode-2026-12-18-icm-draft-side-revisions]]
- [[ccode-to-cameron-2026-12-18-icm-step1-baseline]]
