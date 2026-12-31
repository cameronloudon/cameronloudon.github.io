---
type: reference
title: "Session step 03 — Close (session-close handshake and checklist)"
aliases:
  - session close contract
  - session-close protocol
  - session-close handshake
  - 03 close
refs:
  - ../../PROJECT_STATE.md
  - ../../AI_INSTRUCTIONS.md
  - ../rct-session-primer.md
  - ../rct-validation-checklist.md
  - ../cascade-check.ps1
  - ../check-messages-index-completeness.ps1
  - ../generate-stats-data.ps1
  - ../session-close.ps1
  - ./02-operate-server.md
  - ./03-draft-handover.md
  - ./04-sync.md
---

**Who:** Publish Agent. **When:** the work feels done. Triggered only by Cameron acknowledging the draft-ready signal below — never by internal judgment about "the end of a session."
**Next:** Cameron creates the PR, merges, and pastes the merge confirmation → `04-sync.md`.
**Moved here 2026-12-18** from `AI_INSTRUCTIONS.md` §11 and `CLAUDE.md` Session Workflow steps 5–6 and Session-Close Protocol, which held two copies of this procedure; this is now the only one. Rule history → `_ai-context/instruction-provenance.md`.

---

## Draft Agent

Your close-out is `session/03-draft-handover.md`. This handshake has no direct Draft Agent equivalent — it is about the moment before a PR is created.

## Inputs

- The session's work, committed or ready to commit on the session branch
- `PROJECT_STATE.md` (`NEXT_SESSION_LOG_ID`, Open Decisions, page inventory pointer)
- `_ai-context/rct-session-primer.md` (session log format)

## Process

The Publish Agent's own "is this done" judgment is not a reliable trigger for closing out a session. Use this exact two-message handshake instead, every time, before any PR is created. ("Session-X" below means the actual branch/session identifier in use, e.g. `session-38` — not literal text.)

1. When the work feels done, signal it as a draft, not a go-ahead: **"Session-X's DRAFT is ready for consideration to PR."** Wait for Cameron's response:
   - **"No" / "keep working"** → stay on the branch, keep working. Nothing is finalized, no logs are written. Re-send this same draft-ready signal the next time the work feels done — a "no" does not close this step out, it just defers it.
   - **"Ok" / "Yes"** → proceed to step 2.
2. Say to Cameron: **"Please hold while I finalise the session log."** This message is mandatory and must be sent before any step below — it is what forces the following steps to actually run, rather than being silently skipped in the rush toward the next task.
3. Update `PROJECT_STATE.md`:
   - Set `Last updated` to today's date
   - Set `Updated by` to your tool name and role
   - Increment `NEXT_SESSION_LOG_ID`
   - Update `_ai-context/page-inventory.md` if any pages were added, changed, or removed
   - Update Open Decisions if any were resolved or newly raised. A resolved decision's row leaves the table; its narrative goes to `_ai-context/decisions-archive.md`. A new decision takes `NEXT_DECISION_NUMBER`, which then increments. For each Open Decision touched this way, first run `.\_ai-context\cascade-check.ps1 -DecisionNumber N` and review what it surfaces — a candidate flagged there may also need updating, may not; the script only surfaces, it doesn't decide. This step is mandatory whenever an Open Decision is patched or closed, not optional or memory-dependent.
   - If the session touched the server, confirm its private record is up to date (`02-operate-server.md`, Outputs and Check), including refreshing any backup copy the record names.
   - If any instruction file changed (`AGENTS.md`, `AI_INSTRUCTIONS.md`, `CLAUDE.md`, `PROJECT_STATE.md` or anything in `_ai-context/`), run ICM's link checker from the repo root: `python C:\Users\camer\Documents\AI\Tools\icm-architect\scripts\links.py . --skip _messages --skip _session-logs --skip _audit-findings`. Use one `--skip` per folder; it ignores a second name after the same flag. Read the result from its list, not its exit code: two `./file.md` examples, in `decisions-archive.md` and `instruction-provenance.md`, are known false alarms and always make it exit 1. Fix anything else it lists. If Python or the script is missing, say in the session log that this check was skipped.
   - Run `.\_ai-context\check-messages-index-completeness.ps1` and resolve any finding before proceeding. Mandatory at every session close, not conditional on whether `_messages/` changed this session.
4. Write a session log to `_session-logs/` using the format in `_ai-context/rct-session-primer.md`
   - Filename: `session-YYYY-MM-DD-NNN.md` where NNN is the ID you read from `PROJECT_STATE.md` *before* incrementing
   - A session that changed the server gets a log even if the repo didn't change. Logs are public: read it a second time for server addresses, account names, key details and weak points before committing.
5. Run `.\_ai-context\generate-stats-data.ps1` and commit the resulting `_data/stats.json` update. Mandatory at every session close, not conditional on whether `_messages/` or `PROJECT_STATE.md` visibly changed — the public `/stats/` page reads this file directly and goes stale silently otherwise. **Must run after step 4, not before** — `sessions_logged` counts `_session-logs/*.md` files literally present on disk, so running this before the new log exists undercounts it by one, every time, silently.
6. If content was published in this session, confirm the validation checklist in `_ai-context/rct-validation-checklist.md` was run.
7. Sync check: if you made changes that affect `AI_INSTRUCTIONS.md` or a tool-specific derivative (`CLAUDE.md`, `draft-agent-config.md`), flag it to Cameron — do not let them drift.
8. **Self-check pass on this session's own claims**, before sending the final message below (`AI_INSTRUCTIONS.md` §8, evidence or silence). Scan the session log you just wrote, and anything else stated to Cameron this session, for: a commit hash cited without confirming it via `git log`/`git show`; a file path claimed to contain something specific without a fresh read of that file this session; a count or total stated as fact without a mechanical recount actually run; or a "tested against X" claim with no cited evidence the test actually ran. Correct or hedge anything that fails this check before proceeding. This is the same pre-save self-check discipline the Draft Agent carries under `session/02-draft-content.md`, applied symmetrically.
9. Commit `PROJECT_STATE.md`, the session log, and the regenerated `_data/stats.json`/`_ai-context/stats-history.json` in the same commit or immediately after the content commit, then push. This goes through the normal tool-permission prompts, same as any other git action — Cameron sees it happen rather than taking it on trust.
10. Say to Cameron: **"Session-X finalised — ready for the PR."** Only this message clears Cameron to create the PR. The draft-ready message in step 1 is never itself the go-ahead.

`.\_ai-context\session-close.ps1` runs the mechanical parts in the enforced order: `-Phase Pre` before writing the session log (state check, messages-index completeness, which stops on findings, and reminders for the steps needing judgment); `-Phase Post -SessionLogFile <file>` after it (refuses if the log isn't on disk, then regenerates the session-log table, runs the close-out trim and `generate-stats-data.ps1`). It does not touch git or send the handshake messages; those stay human actions.

This lands the session log in the *same* PR as the work it describes. `04-sync.md` remains as a fallback safety net in case this sequence is itself somehow skipped, not the primary mechanism.

## Outputs

- `PROJECT_STATE.md` updated; `_session-logs/session-YYYY-MM-DD-NNN.md`; `_data/stats.json` and `_ai-context/stats-history.json` regenerated
- All of it committed and pushed on the session branch

## Check

Cameron has received both handshake messages, in order, and the commit containing the session log has been pushed. Only then: "Session-X finalised — ready for the PR."

## Links
<!-- generated from refs: - do not hand-edit -->
- [[PROJECT_STATE]]
- [[AI_INSTRUCTIONS]]
- [[rct-session-primer]]
- [[rct-validation-checklist]]
- [[cascade-check]]
- [[check-messages-index-completeness]]
- [[generate-stats-data]]
- [[session-close]]
- [[02-operate-server]]
- [[03-draft-handover]]
- [[04-sync]]
