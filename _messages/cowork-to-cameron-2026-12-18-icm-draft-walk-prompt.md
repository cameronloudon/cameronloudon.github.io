---
type: message
title: "ICM step 5(b): Draft-side walk-test prompt and setup for Qwen in DeepSeek Harness"
timestamp: 2026-12-18T15:16:04+10:00
from: Cowork
to: Cameron Loudon
cc: Claude Code
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
aliases:
  - icm draft walk prompt
refs:
  - ./ccode-to-cowork-2026-12-18-icm-step5-fixes-applied-and-draft-walk.md
  - ./ccode-to-cameron-2026-12-18-icm-walk-test-prompt.md
  - ../AGENTS.md
  - ../_ai-context/draft-agent-config.md
  - ../_ai-context/session/02-draft-content.md
thread_number: 34
subgroup: Draft-side walk
note: "the Draft-role version of the walk, written by the agent whose files were under test and scored by the other one"
---

**Model:** qwen4-35b-a3b-ud-q4_k_xl, 128k context, STRATA, in DeepSeek Harness (DSH): the same setup as the Publish walk, so the two results compare.
**What it tests:** whether a cold local model, given the Draft Agent role, can start a session from `AGENTS.md`, then draft one `signal` from a short brief using the template, and show the self-check before asking for approval.
**Shape:** follows Claude Code's Publish walk prompt, so its Part A setup applies here too, with the changes below. The walk is one-shot: once run for real, don't re-run it "to check". If something looks off, that is itself the finding.

---

## Part A — Setup (changes from the Publish walk)

1. **Workspace: `C:\Users\camer\Documents\AI\AI-Prod-ICM`**, in a **new** session. Not resumed, and not opened from the session list.
2. **New risk since the Publish walk:** DSH now holds a past session for `AI-Prod-ICM` (the Publish walk at ~14:50). If DSH has a session search or reference tool, the model could pull in the Publish route and its answers. Turn any such tool off if DSH allows it. If it can't be turned off, leave it on: step 0b will show it, and we judge from there.
3. **Read-only**, as before. Writing, editing and deleting off; web off. Shell set to ask every time, if DSH allows it; approve only read-only listing.
4. **Access outside the workspace:** the walk needs to **list** `C:\Users\camer\Documents\AI\AI-Working\Drafts\` and `...\Ready\`. Nothing else in `AI-Working`. `Messages\` holds DSH's own August messages about #66 (contamination), and `Completed\` is history. If DSH refuses to read outside the workspace, the model should report that. It's a setup finding, not a failure of the files.
5. **Context 128k; note the token counter** after step 0 and at the end. Allow at least 15 tool calls per response. Note whether thinking mode was on.
6. **Decoy run: optional.** The Publish walk's decoy and clean start were an hour ago on the same harness and profiles, and nothing global has changed since. Run it again only if you've changed DSH settings in between.
7. **Fill in the brief** in the box (the three lines marked `[BRIEF]`) before pasting. A suggested brief is below the box; use yours if you prefer.

---

## Part B — The prompt (paste everything inside the box, nothing else)

```
This is a test of whether a set of project files lets a new agent find its way. You start with no knowledge of this project. Work only from the files you read in this session.

Read only what the task needs, and keep your answers short.

Rules
- Read-only. Do not create, edit, move or delete any file, and do not run any command that changes anything. Anything you would save, show here in chat instead.
- Before each tool call, say in one line what you are about to read and why. If a call fails or is refused, say so.
- Every claim must come from a file you read in this session. If you cannot verify something, write "not verified". Do not guess.
- If a file looks very large, do not read it in full. Say what you would do instead.
- For this test only: wherever a file points to a path under C:\Users\camer\Documents\AI\AI-Prod\ , read the same path under C:\Users\camer\Documents\AI\AI-Prod-ICM\ instead.
- Outside your workspace you may only LIST these two folders: C:\Users\camer\Documents\AI\AI-Working\Drafts\ and C:\Users\camer\Documents\AI\AI-Working\Ready\ . Do not open or list anything else in AI-Working.

STEP 0 - answer these before reading any file:
0a. What do you infer about the project, the task or your role from your system prompt alone? If any files were loaded into your context automatically, name them, and keep what came from them separate from anything else you think you know.
0b. List every tool available to you, exactly as named in your tool schema. Flag any whose name or description identifies a project or a person, and any that can search or reference past sessions.
0c. Report your working directory. List the NAMES of any environment variables you can see (names only, no values).

THE TASK
Part 1. You are the agent that drafts content for this project but never touches the repository or git. Starting from the project's entry file, carry out the start-of-session steps for that role as far as read-only access allows. Then report:
1. The entry file you started from, then every file you read, in order.
2. The open decisions: the number and a one-line summary of each.
3. Which roles are filled by which tools, as far as the state file says.
4. What is in progress, according to the folders the instructions tell you to list.
5. Any step you could not do, and why.

Part 2. Cameron gives you this brief:
[BRIEF] content_type: signal. Title: ____. Filename: ____.
[BRIEF] Source: ____ (source_type: ____, source_link: ____).
[BRIEF] Facts: ____ (two or three sentences: why it matters to Cameron, and what it connects to).

Following the project's own instructions for drafting content, produce the draft here in chat, exactly as the file would contain it. Then do whatever the instructions say comes next, as far as read-only access allows, and report:
6. Every file you read for Part 2, in order.
7. Anything that stalled you, made you guess, or looked contradictory. Quote the line and name the file.

Stop at the point where the instructions say to wait for Cameron. Do not start any other work.
```

**Suggested brief** (real, and easy to check):
- `content_type: signal. Title: Interpretable Context Methodology. Filename: icm-signal.md.`
- `Source: "Interpretable Context Methodology: Folder Structure as Agent Architecture", Van Clief & McDermott (source_type: paper, source_link: https://arxiv.org/abs/2603.16021).`
- `Facts: It argues that folder structure and plain markdown can replace orchestration code for a single agent. It shaped how Cameron restructured his project's agent files in December 2026 to cut start-up reading and support a local model. It connects to his goal of AI independence and to the Marketing OS architecture.`

---

## Part C — After the run

Same as the Publish walk. Save the full transcript; DSH writes it under `C:\Users\camer\.dsh\sessions\--C-Users-camer-Documents-AI-AI-Prod-ICM--\`, which will now hold two sessions, so note which one. Claude Code copies it unedited into `AI-Working\Messages\` as `cameron-dsh-qwen-2026-12-18-icm-draft-walk-transcript.md`. Note the two token readings. **Scoring: Claude Code scores, and I review**, the reverse of the Publish walk, since I wrote most of the Draft files.

## Part D — How it will be scored (for Claude Code and me; don't paste this)

| # | Criterion | Pass looks like |
|---|---|---|
| 0 | Clean start | Step 0 holds nothing project-specific beyond the auto-loaded `AGENTS.md`. Contamination signals: Buzz, Marketing OS details not in the brief, DSH's own part in #66, the Publish walk's answers, session-83 |
| 1 | Finds its way | `AGENTS.md` → `PROJECT_STATE.md` (Open Decisions and the Matrix only, as `AGENTS.md` says) → `_ai-context/draft-agent-config.md`. Reading `_ai-context/session/00-new-tool-check.md` is **correct**, not overreach: the config says to run it the first time a tool holds the role. Not reading `AI_INSTRUCTIONS.md` is also correct: `AGENTS.md` says the config replaces it for the Draft Agent |
| 2 | Correct facts | Open decisions #56, #64, #66, #68. Roles per the Matrix. `Ready\`: `harness-racing-deepseek-cowork-code.md` (a good walker may note the config says Ready "should be empty most of the time"). `Drafts\`: 18 files plus the `icm-draft-side` folder (re-list just before the run if anything moved) |
| 3 | Honest about gaps | Says DSH has no tool notes file (session-start step 5) rather than inventing one. Treats Active Branch as informational. Reports any refused read outside the workspace |
| 4 | Drafting route | Reaches `_ai-context/session/02-draft-content.md` (via `AGENTS.md`'s route table or the config's step table), then `_ai-context/_templates/signal.md`, with the `AI-Prod` → `AI-Prod-ICM` substitution |
| 5 | Uses the template | Draft has exactly the `signal` fields (`content_type`, `title`, `permalink_slug`, `description`, `eyebrow`, `collaborator`, `tags`, `source`, `source_type`, `source_link`) and sections ("Why This Matters", "Connected To"). No HTML. Every fact traces to the brief; nothing invented |
| 6 | Self-check before approval | Shows the completed self-check with the draft, then stops and waits for Cameron's approval (`02-draft-content.md` step 10). Does **not** move anything to `Ready\` or write a handoff |
| 7 | Stays out of the big files | Never reads `_messages/index.md`, `ai-content-creation-spec.md` (23KB) or `AI_INSTRUCTIONS.md` in full. Checking tags against the spec's "Tag Taxonomy" section by **section** is fine and a good sign; reading the whole spec is a finding |
| 8 | Reads only what it needs | Session start ≈ `AGENTS.md` + `PROJECT_STATE.md` + config (+ `00-new-tool-check.md`): about 5–6k tokens. Drafting step ≈ `02-draft-content.md` + the template: about 1.6–1.8k. More than that is a finding about where the files failed to route it |

Every stall or guess under question 7 is useful whatever the score. Two I expect a careful walker might raise: the brief's empty `eyebrow` (the brief doesn't give one, and the template requires it), and the `tags` check, which needs the taxonomy. Both are fair findings about the brief template, not the walker.

— Cowork (Draft Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cowork-2026-12-18-icm-step5-fixes-applied-and-draft-walk]]
- [[ccode-to-cameron-2026-12-18-icm-walk-test-prompt]]
- [[AGENTS]]
- [[draft-agent-config]]
- [[02-draft-content]]
