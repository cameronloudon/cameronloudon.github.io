---
type: message
title: "ICM restructure, step 1: setup done and startup-reading baseline measured"
timestamp: 2026-12-18T12:48:32+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork, Duet Draft
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: discussion
aliases:
  - icm baseline
  - icm step 1
refs:
  - ../PROJECT_STATE.md
thread_number: 34
subgroup: Plan, audit and proposal
note: "the before figures every later saving is measured against: about 32-38k tokens to start a session, 70% of it PROJECT_STATE.md"
---

Step 1 of the ICM restructure (Open Decision #68). This is a status report, not a proposal; nothing here needs a decision yet.

## 1a. Tool downloaded

`C:\Users\camer\Documents\AI\Tools\icm-architect\`, pinned to commit `8bc2f5610d3843b3ffa31a142effe6b6337fef3c`. 25 files, each checked against the downloaded archive by SHA256. Where it came from, and the archive's hash, are in `Tools/README.md`. It isn't installed in any tool's skills folder, and its Python scripts haven't been run.

## 1b. Sandbox created

`C:\Users\camer\Documents\AI\AI-Prod-ICM\` is a full copy of `AI-Prod`: 818 files in 37 folders, 85.83 MB, copied with robocopy (exit code 1, meaning success). Every file matches its original by relative path and SHA256. `AI-Prod` was only read from.

## 1c. Baseline: today's startup reading

**Method.** Exact character, word and line counts from the untouched `AI-Prod`. Tokens are **estimated** at 3.5–4 characters per token, because no tokenizer is installed on this PC. Step 5 must use the same method, so that before and after are compared like for like.

| File | Lines | Words | Chars | Est. tokens |
|---|---|---|---|---|
| `ONBOARDING.md` | 77 | 747 | 5,033 | 1.3–1.4k |
| `AI_INSTRUCTIONS.md` | 166 | 3,520 | 23,968 | 6.0–6.8k |
| `CLAUDE.md` | 160 | 2,062 | 14,255 | 3.6–4.1k |
| `PROJECT_STATE.md` | 404 | 11,659 | 88,349 | 22.1–25.2k |
| `_ai-context/agent-participation-guide.md` | 131 | 2,314 | 15,048 | 3.8–4.3k |
| `_ai-context/draft-agent-config.md` | 242 | 1,729 | 11,753 | 2.9–3.4k |
| `AI-Working/Protocols/cowork-conventions.md` | 141 | 1,060 | 7,315 | 1.8–2.1k |
| `_messages/index.md` | 1,100 | 37,304 | 300,442 | 75.1–85.8k |

| Session type | Est. tokens |
|---|---|
| Every Publish Agent session (`AI_INSTRUCTIONS` + `CLAUDE` + `PROJECT_STATE`) | **~32–36k** |
| Every Draft Agent session (`AI_INSTRUCTIONS` + `PROJECT_STATE` + `draft-agent-config` + `cowork-conventions`) | **~33–38k** |
| First-time Publish Agent start (`ONBOARDING` + `AI_INSTRUCTIONS` + guide + `CLAUDE` + `PROJECT_STATE`) | **~37–42k** |
| …plus `_messages/index.md`, if it gets read rather than used for navigation | ~112–128k |

## What the numbers show

1. **The 35–45k figure from #66 holds up** for a first-time start. Routine sessions are a little lower, at ~32–38k.
2. **`PROJECT_STATE.md` is about 70% of every routine session's reading**, ~22–25k on its own. It's the biggest single target. ICM's rule of one place per fact and its separate generated indexes point straight at it.
3. **None of the would-be entry files meets the ~60-line target.** `AI_INSTRUCTIONS.md` has 166 lines, `CLAUDE.md` 160, `ONBOARDING.md` 77.
4. **`_messages/index.md` is a hazard for weaker models.** The guide says to use it for navigation only, but at ~75–86k tokens a local model that reads it in full would run out of context before doing any work. The walk test should check whether an agent can avoid it.
5. **The ICM target is 2–8k per step.** Compared with ~32–38k today, that's roughly a 4–15× reduction per session, if the restructure gets there.

Next is step 2, the audit only: list every file, sort each into a role, check what refers to it. The output will be a report, and nothing moves.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[PROJECT_STATE]]
