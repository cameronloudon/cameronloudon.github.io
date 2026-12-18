---
type: reference
title: "Session step 01 — Start"
aliases:
  - session start contract
  - session-start ritual
  - 01 start
refs:
  - ../../AGENTS.md
  - ../../PROJECT_STATE.md
  - ../../AI_INSTRUCTIONS.md
  - ../function-b-state-check.ps1
  - ../draft-agent-config.md
  - ./00-new-tool-check.md
---

**Who:** every agent. **When:** the start of every session, before taking any action.
**Next:** the `02-` contract for the session's task, or straight to `03-close.md` if the work has no contract (discussion, review).
**Moved here 2026-12-18** from `AI_INSTRUCTIONS.md` §2 (session-start ritual) and `CLAUDE.md` Session Workflow steps 1–4 and Branch Workflow. Both old headings remain as stubs pointing here.

---

## Draft Agent

Your session start is the single check in `C:\Users\camer\Documents\AI\AI-Prod\_ai-context\draft-agent-config.md`, "Session start". It is not repeated here. You cannot perform the git check below — treat the Active Branch section as informational only, and confirm current branch/session state with Cameron directly if it matters to your task.

## Inputs

- `AGENTS.md` (first session on this project: also `_ai-context/session/00-new-tool-check.md` if your tool is new to its role)
- `PROJECT_STATE.md` — current branch, next IDs, open decisions
- `AI_INSTRUCTIONS.md` — the project rules
- Your tool's own instruction file, if it auto-loads one (for Claude Code, `CLAUDE.md`)
- `master-synthesis-prompt/master-synthesis-prompt.html` (published page) is the founding document — it describes the original intent of the project. Read it once for historical context when first onboarding. You do not need to read it every session; `PROJECT_STATE.md` is the current-state reference.

## Process (Publish Agent)

1. Read `PROJECT_STATE.md`.
2. Verify `PROJECT_STATE.md`'s Active Branch claim against actual git state (`git status`, `git branch --show-current`, `git log`). The Publish Agent's job ends at push; Cameron merges afterward, in a separate action outside that session. This means the Active Branch section is only ever true for the window before merge — if the named branch has already been merged, or doesn't match the branch you're actually on, correct `PROJECT_STATE.md` before doing anything else. Do not proceed on the assumption that the file is current just because you read it. Treat the check as mandatory, not optional.
3. Run `.\_ai-context\function-b-state-check.ps1` (report-only). Resolve or report any finding before starting work.
4. Compare every canonical instruction file relevant to your role (`AI_INSTRUCTIONS.md`, and any others — see `_ai-context/CONTEXT.md`) against your own tool-specific derivative file(s), also listed there. If your tool has an equivalent auto-loading instruction file, it has likely already been loaded into your context by this point — for Claude Code, this is `CLAUDE.md`. Check for a rule-level disagreement — not wording, phrasing, or formatting — and if you find one, stop and tell Cameron before taking any other action. This applies to whichever tool is filling either role, not only the tools currently doing so.
5. Confirm the task with Cameron before starting; also confirm with Cameron before any structural decision made mid-session.
6. If no session branch exists yet, create one: `git checkout -b session-N`. NEVER commit directly to main. All work happens on the session branch. Cameron reviews the diff on GitHub, then merges to main.
7. Read the files in `_ai-context/` relevant to your task — `_ai-context/CONTEXT.md` says which.

Do not begin work until you have read `PROJECT_STATE.md` and confirmed its Active Branch claim against real git state. Acting on stale state is the most common source of errors on this project.

This check is a safety net, not the primary defence — `session/04-sync.md` step 1 closes the gap at the source (correcting `PROJECT_STATE.md` at merge-confirmation time, not waiting for this check to catch it later).

## Outputs

- A correct Active Branch section in `PROJECT_STATE.md` (corrected on the session branch if it was stale)
- The task, confirmed with Cameron
- A session branch checked out

## Check

`function-b-state-check.ps1` exits 0 (clean), or every finding it reports has been resolved or reported to Cameron. Exit code 2 means findings were reported: resolve or report each one. Exit code 1 is a script error: report it, don't route around it.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AGENTS]]
- [[PROJECT_STATE]]
- [[AI_INSTRUCTIONS]]
- [[function-b-state-check]]
- [[draft-agent-config]]
- [[00-new-tool-check]]
