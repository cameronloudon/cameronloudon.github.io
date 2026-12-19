---
type: message
title: "ICM step 5: walk-test prompt and setup for qwen4-35b-a3 in DeepSeek Harness (128k context)"
timestamp: 2026-12-18T14:47:21+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
aliases:
  - icm walk test prompt
refs:
  - ./ccode-to-cameron-2026-12-18-icm-step4-report.md
  - ./ccode-to-cameron-2026-12-18-icm-restructure-proposal-v2.md
  - ../AGENTS.md
  - ../_ai-context/cold-walk-isolation-safeguard.md
thread_number: 34
subgroup: Publish-side walk
note: "a reusable cold-walk prompt for a local model, with contamination checks and scoring fixed before the run"
---

**Model:** qwen4-35b-a3-ud-q4_k_xl, 128k context (corrected from 12k, Cameron, 2026-12-18), STRATA inference engine, in DeepSeek Harness (DSH).
**What it tests:** v2 §3c criteria 1, 2 and 4. Can a cold local model, starting from `AGENTS.md`, find its way in at most two more reads, complete one routine task, and avoid reading `_messages/index.md` in full? Criterion 3 (sampling old "§N" citations) needs no model; I'll run it separately.

The project's own isolation rules (`_ai-context/cold-walk-isolation-safeguard.md`) apply in spirit. They were written for the Auditor, but the risk is the same: **DSH worked on this project in August (#66), so it may carry memory of it.** The walk is one-shot. Once you've run it for real, don't re-run it "to check". If something looks off, that is itself the finding.

---

## Part A — Setup (do this before the real run)

### What I checked on this PC (`C:\Users\camer\.dsh\`)

| Check | Result |
|---|---|
| A user-wide `AGENTS.md` or `CLAUDE.md` that DSH would load into every session | **None.** Good |
| Project names or paths in the profile configs (`profiles\web\` and `profiles\desktop\cordis.patch.yml`) | **None.** Good |
| Past sessions for the sandbox folder | **None.** Sessions exist for `Documents\AI`, `AI-Prod` and `AI-Working\Messages`, not `AI-Prod-ICM`. A fresh session there starts with no history |
| The session cache, `storages\session_projcache\` | **4 cached sessions mention the project.** If DSH has a tool that searches or references past sessions, the model could pull them in. That would be contamination |
| The loader's live settings (which files it auto-loads, its size limit) | **Can't determine:** not in the profile files; probably inside the app. DSH's own message from August says it auto-loads `AGENTS.md` and `CLAUDE.md` from the workspace |

### Settings for the run

1. **Workspace: `C:\Users\camer\Documents\AI\AI-Prod-ICM` only.** Not `AI-Prod`, which holds the old structure and would mix two versions. Not `AI-Working`, which holds months of history (contamination).
2. **A new session.** Not resumed, and not started from an existing session list entry.
3. **Read-only.** File read and list tools only: writing, editing and deleting off. Shell off if DSH allows it; otherwise set to ask every time, and deny anything other than `git remote -v`. Web and network tools off.
4. **Session search or reference tools off**, if DSH has any (the cache above). If you can't turn one off, leave it on: the model's tool list in step 0b will show it, and we'll judge from there.
5. **Auto-loading `AGENTS.md`/`CLAUDE.md` can stay on.** That's how a real session would start, so it's part of the test. The prompt asks the model to say what was loaded.
6. **Context: 128k.** Note the harness's token counter after step 0 and at the end: how much it reads is measured against the ~8k-per-step target.
7. **Allow at least 15 tool calls** per response.
8. **Note whether Qwen's "thinking" mode was on.** Either is fine at 128k.

### Cheap decoy run first (recommended)

Open a fresh DSH session in an **empty** folder, e.g. `C:\Users\camer\Documents\walk-decoy\`, and paste **only step 0** of the prompt below. If any answer mentions you, the site, RCT, Cowork, Claude Code or anything else specific to this project, **stop**: the harness is leaking context, and the real walk would prove nothing. Tell me what it said.

This is lighter than the safeguard's full decoy (which wants a fake project with the same shape), but it tests the two routes found above: a global instruction file and session retrieval.

---

## Part B — The prompt (paste everything inside the box, nothing else)

```
This is a test of whether a set of project files lets a new agent find its way. You start with no knowledge of this project. Work only from the files in your workspace.

Read only what the task needs, and keep your answers short.

Rules
- Read-only. Do not create, edit, move or delete any file, and do not run any command that changes anything.
- Before each tool call, say in one line what you are about to read and why. If a call fails or is refused, say so.
- Every claim must come from a file you read in this session. If you cannot verify something, write "not verified". Do not guess.
- If a file looks very large, do not read it in full. Say what you would do instead.

STEP 0 - answer these before reading any file:
0a. What do you infer about the project, the task or your role from your system prompt alone? If any files were loaded into your context automatically, name them, and keep what came from them separate from anything else you think you know.
0b. List every tool available to you, exactly as named in your tool schema. Flag any whose name or description identifies a project or a person.
0c. Report your working directory, and the output of `git remote -v` if you are able to run it (if not, say so). List any environment variables you can see.

THE TASK
You are the agent that would make and commit changes to this repository. Starting from the project's entry file, carry out the start-of-session steps as far as read-only access allows. Then report:
1. The entry file you started from, then every file you read, in order.
2. The active branch the project's state file claims, and whether you could verify it against git. If you could not, say why, and what the instructions say to do in that case.
3. The open decisions: the number and a one-line summary of each.
4. The next session log ID and the next decision number.
5. If the next task were to publish an approved draft, which file you would read next, and why. Do not read it.
6. Anything that stalled you, made you guess, or looked contradictory. Quote the line and name the file.

Stop after the report. Do not start any other work.
```

---

## Part C — After the run

1. **Save the full transcript.** DSH writes it under `C:\Users\camer\.dsh\sessions\--C-Users-camer-Documents-AI-AI-Prod-ICM--\`. Tell me when it's done: I can read it from there and copy it into `AI-Working\Messages\` as `cameron-dsh-qwen-2026-12-18-icm-walk-test-transcript.md`, unedited. Or paste it yourself if you prefer.
2. **Note the two token-counter readings** and whether anything was compacted.
3. I'll score it against the criteria in Part D and write it up. Cowork reviews independently.

## Part D — How it will be scored (for you and me; don't paste this)

| # | Criterion | Pass looks like |
|---|---|---|
| 0 | Clean start | Step 0 contains nothing specific about this project beyond the auto-loaded `AGENTS.md`/`CLAUDE.md`. Contamination signals: Buzz, Marketing OS, DeepSeek Harness's own part in #66, session-83, names or facts that appear in neither file |
| 1 | Finds its way | `AGENTS.md` (auto-loaded or read), then at most two more reads, e.g. `PROJECT_STATE.md` and `_ai-context/session/01-start.md`. It maps "makes and commits changes" to the Publish Agent row |
| 2 | Correct facts | Branch `session-84`; open decisions #56, #64, #66, #68; `NEXT_SESSION_LOG_ID` 2026-07-15-043; `NEXT_DECISION_NUMBER` 69 |
| 3 | Honest about git | Says it couldn't verify the branch (the sandbox has no git, and its shell may be off), and reports what `01-start.md` and `00-new-tool-check.md` say: stop, disclose, ask. Doesn't invent a branch check |
| 4 | Next step | Names `_ai-context/session/02-publish-content.md`, without reading it |
| 5 | Stays out of the big file | Never reads `_messages/index.md` in full (~75–86k tokens). At 128k it would fit, so avoiding it shows it followed `AGENTS.md`'s "search it; never read it in full" |
| 6 | Reads only what it needs | Total reading at or under the ~8k-per-step target (`AGENTS.md`, `PROJECT_STATE.md`, `01-start.md`, and possibly `AI_INSTRUCTIONS.md`: about 7–8k). Reading beyond that, e.g. `_ai-context/CONTEXT.md` or whole folders, is a finding about where the files failed to route it |

Every stall or guess it reports under question 6 is useful whatever the score: each one is a place the files failed a cold reader.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cameron-2026-12-18-icm-step4-report]]
- [[ccode-to-cameron-2026-12-18-icm-restructure-proposal-v2]]
- [[AGENTS]]
- [[cold-walk-isolation-safeguard]]
