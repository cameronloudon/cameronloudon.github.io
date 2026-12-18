---
type: reference
title: "Session step 04 — Sync after merge (Phase 2)"
aliases:
  - phase 2
  - ai-prod sync
  - 04 sync
refs:
  - ../../PROJECT_STATE.md
  - ../../AI_INSTRUCTIONS.md
  - ./01-start.md
  - ./03-draft-handover.md
---

**Who:** Publish Agent. **When:** Cameron pastes `Pull request successfully merged and closed` (the GitHub merge confirmation message). Open a new session and do both steps below — the state correction is not optional, even if you were only asked for the sync.
**Next:** the Draft Agent's `03-draft-handover.md`, part B (verify and move to `Completed/`).
**Moved here 2026-12-18** from `CLAUDE.md`'s "Phase 2 — AI-Prod Sync and State Correction" and `AI_INSTRUCTIONS.md` §6's merge-time rule. Rule history → `_ai-context/instruction-provenance.md` (Entry 1).

---

## Inputs

- Cameron's merge confirmation
- `PROJECT_STATE.md` Active Branch section

## Process

**Step 1 — Correct `PROJECT_STATE.md` immediately, before anything else.**

The merge that just happened is exactly the event that invalidates `PROJECT_STATE.md`'s Active Branch section, and Cameron's paste is the first reliable moment any AI session knows it occurred. Fix it now, not whenever the next session happens to start — the session-start verification (`01-start.md`) is a safety net for when this step gets missed, not the primary mechanism.

```
git checkout main
git pull origin main
git checkout -b session-N        # N = next unused session number
```

Edit `PROJECT_STATE.md`'s Active Branch section to name `session-N`, branched from `main` at the current commit hash, noting no work has started on it yet. Commit and push `session-N`. This branch becomes the starting point for whatever the next real task is — no separate branch-creation step is needed when that task begins. Do not commit this correction directly to `main`; it follows the normal branch-and-push workflow, just triggered immediately instead of waiting for a task to justify the branch.

**Step 2 — Sync AI-Prod.**

**Run this via the PowerShell tool, not Bash.** This is not a style preference — Git Bash intercepts `/MIR` as a path rather than passing it through as a robocopy flag, silently breaking the sync. `.claude/settings.json` pre-authorizing `Bash(robocopy ...)` is a permission-namespace label, not a tool recommendation — do not read it as an instruction to run this command via Bash.

```
robocopy "C:\Users\camer\Documents\GitHub\cameronloudon.github.io" "C:\Users\camer\Documents\AI\AI-Prod" /MIR /XD ".git" ".obsidian" "graphify-out" "sources" "wiki" ".llmwiki" /XF "opencode.json" "log.md"
```

For OpenCode as Publish Agent, the robocopy step uses `permission.ask` — Cameron confirms at runtime.

## Outputs

- `session-N` pushed, with `PROJECT_STATE.md`'s Active Branch naming it
- `AI-Prod` mirroring `main`

## Check

robocopy exit code below 8 (0–7 are success codes; 8 and above mean a failure). Confirm the sync to Cameron. The Draft Agent then verifies the content is visible in AI-Prod and moves the file from `AI-Working/Ready/` to `AI-Working/Completed/`.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[PROJECT_STATE]]
- [[AI_INSTRUCTIONS]]
- [[01-start]]
- [[03-draft-handover]]
