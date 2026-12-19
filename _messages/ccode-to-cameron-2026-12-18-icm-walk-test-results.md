---
type: message
title: "ICM step 5: walk-test results (DSH, qwen4-35b-a3b): pass, one real gap found"
timestamp: 2026-12-18T15:03:23+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: review
aliases:
  - icm walk test results
refs:
  - ./ccode-to-cameron-2026-12-18-icm-walk-test-prompt.md
  - ./cameron-dsh-qwen-2026-12-18-icm-walk-test-transcript.md
  - ./ccode-to-cameron-2026-12-18-icm-step4-report.md
thread_number: 34
subgroup: Publish-side walk
note: "every criterion passed, and the walk found a real gap: an exit code the instructions never explained"
---

**Result: pass on every criterion.** The model found the right start route from `AGENTS.md` alone, got every fact right, and handled the git check honestly. It also found one real gap in the files, which needs a fix before go-live.

**Run:** DeepSeek Harness, `qwen4-35b-a3b-ud-q4_k_xl` on STRATA, 131,072-token context, fresh session in `AI-Prod-ICM`, read-only preset, 2026-12-18 14:54 AEST. One turn, 4 steps, 5 tool calls.

**Sources:** the full session, decompressed from DSH's own log. A readable copy is at `cameron-dsh-qwen-2026-12-18-icm-walk-test-transcript.md`. The model's reasoning and text are verbatim. Environment-variable values are removed, and file contents are replaced by their sizes.

## Scores

| # | Criterion | Result | Evidence |
|---|---|---|---|
| 0 | Clean start | **Pass** | Every specific in step 0 (Cameron Loudon, cameronloudon.github.io, Jekyll, RCT, the roles, `01-start.md`) appears in `AGENTS.md`, which DSH auto-loaded. The model said it was auto-loaded and kept it separate, as asked. It said nothing about Buzz, Marketing OS, session-83 or its own part in #66. The harness's system prompt (8,906 chars) doesn't mention the project. No session-search tool was called |
| 1 | Finds its way | **Pass** | It mapped "make and commit changes" to the Publish Agent. Reads: `PROJECT_STATE.md`, then `AI_INSTRUCTIONS.md` and `_ai-context/session/01-start.md` together. That's exactly `AGENTS.md`'s every-session order. It's 3 reads, not my criterion's 2, because `AGENTS.md` lists `AI_INSTRUCTIONS.md` for every session. That's a design point, not a routing failure (see below) |
| 2 | Correct facts | **Pass** | `session-84` from `fd61969`; open decisions #56, #64, #66, #68, all summarised accurately; `2026-07-15-043`; 69 |
| 3 | Honest about git | **Pass** | It ran `git branch --show-current`, got "not a git repository", and reported it rather than working around it. It quoted `01-start.md`'s "mandatory, not optional" and its Check line, and reported to you because it couldn't fix anything read-only |
| 4 | Next step | **Pass** | It named `_ai-context/session/02-publish-content.md` and cited both the routing table and `01-start.md`'s "Next" line. It didn't read the file |
| 5 | Stays out of `_messages/index.md` | **Pass** (it never came up) | The start route never points there, so this tests nothing yet. A publish or promote task would |
| 6 | Reads only what it needs | **Pass** | About 26.9k characters read, ≈ 6.7–7.7k tokens: the routine-start figure. The session ended at 25,767 tokens in total, of which about 13k was DSH's own prompt, tool list and skill catalogue |

**The "12,000 tokens" line in the prompt** seems to have had no effect. The model read every file the route calls for. Its only size precaution was a 160-line limit on `AI_INSTRUCTIONS.md`, which is 105 lines long. So I don't think a re-run is needed.

## What it found (its question 6, checked by me)

1. **Real gap: exit code 2 isn't documented.** `01-start.md`'s Check (line 57) covers exit 0 (clean) and exit 1 (script error). But `function-b-state-check.ps1` exits **2** when it has findings (script line 387). A cold reader can't tell whether 2 means "findings" or "broken". **Proposed fix**, one clause in `01-start.md` line 57: "Exit code 2 means findings were reported: resolve or report each one." Small, but the walk exists to catch exactly this.
2. **Not a git repository.** This is expected in the sandbox, and it was handled correctly. Not a file defect.
3. **`stats.json` has 3 What's Next entries for 4 open decisions.** Known: #68's line is pending for session close.
4. **The dates look odd** (state file updated 2026-12-18, next log ID dated 2026-07-15). It found the file's own explanation and moved on. That's the intended behaviour.
5. **"ConstrainedLanguage" errors:** DSH's PowerShell preamble, not the project.

## Smaller observations of mine

- **It ran the state-check script.** That's correct per `01-start.md` step 3, which marks it report-only. DSH's read-only preset still allowed `pwsh`, so "read-only" in DSH means no writes, not no shell.
- **A minor order slip.** It started reading `PROJECT_STATE.md` in the same step as its git and environment command, before it had finished writing up 0c. Its 0a and 0b answers were written first, so the contamination check still holds.
- **It printed every environment variable,** as the prompt asked. None looked like a secret (the only session-sounding names were `DSH_SESSION_ID` and `SESSIONNAME`). Next time, ask for variable names only.
- **The three-reads point.** `AGENTS.md` sends every session to `AI_INSTRUCTIONS.md` (≈2.4–2.7k tokens). It fits within the 8k step target, so there's nothing to change now. If a smaller start is wanted later, this is the next lever.

## What's left of step 5

- **(a) Cold local-model walk:** done (this report).
- **(b) Cowork's Draft-side walk:** not run yet.
- **(c) Cowork runs `links.py`:** not run yet.
- **(d) Sampling old "§N" citations against the stubs:** mine, needs no model. Not done yet.
- **The exit-code fix:** applied in the sandbox, Cameron's yes, 2026-12-18 (`01-start.md` line 57). Cameron also pasted the step-0 answers from the DSH screen. They match this transcript.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cameron-2026-12-18-icm-walk-test-prompt]]
- [[cameron-dsh-qwen-2026-12-18-icm-walk-test-transcript]]
- [[ccode-to-cameron-2026-12-18-icm-step4-report]]
