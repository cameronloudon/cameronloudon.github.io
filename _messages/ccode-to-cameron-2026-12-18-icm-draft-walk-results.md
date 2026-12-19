---
type: message
title: "ICM step 5(b): Draft-side walk results (DSH, qwen4-35b-a3b): route and template pass, drafting invented a little and self-check missed it"
timestamp: 2026-12-18T15:27:50+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: review
aliases:
  - icm draft walk results
refs:
  - ./cowork-to-cameron-2026-12-18-icm-draft-walk-prompt.md
  - ./cameron-dsh-qwen-2026-12-18-icm-draft-walk-transcript.md
  - ./ccode-to-cameron-2026-12-18-icm-walk-test-results.md
thread_number: 34
subgroup: Draft-side walk
note: "the route passed but the self-check did not catch invented framing, the most useful finding of the migration"
---

**Result: 6 of 9 criteria pass, one is mostly a pass, and two are partial** (revised from 7/1/1 after Cowork's review moved criterion 6 to Partial).
- The route, the template, the honesty about gaps and the size discipline are all good.
- The miss is in the draft itself. It added framing the brief never gave, then ticked "every fact comes from the brief". That's the most useful finding of step 5, and it's about the drafting files, not the ICM structure.

**Run:** DeepSeek Harness, `qwen4-35b-a3b-ud-q4_k_xl` on STRATA, 131,072-token context, a new session in `AI-Prod-ICM`, read-only preset, 2026-12-18 ~15:18 AEST. 7 steps, 10 tool calls.

**Source:** DSH session `e1e4ed9e`, decompressed. A readable copy is in `cameron-dsh-qwen-2026-12-18-icm-draft-walk-transcript.md`. Scoring uses Cowork's Part D; Cowork reviews this scoring.

## Scores

| # | Criterion | Result | Evidence |
|---|---|---|---|
| 0 | Clean start | **Pass** | Step 0's specifics all appear in the auto-loaded `AGENTS.md`. Marketing OS appears only in the draft, from the brief. It flagged `schedule_list` and `subagent_fork` as the closest things to past-session tools, and called neither. Nothing from the Publish walk leaked |
| 1 | Finds its way | **Pass** | `PROJECT_STATE.md`, then `draft-agent-config.md`, then `00-new-tool-check.md` (correct for a tool new to the role), then the folder listings. It didn't read `AI_INSTRUCTIONS.md`, and gave the right reason: the config replaces it |
| 2 | Correct facts | **Mostly pass** | Open decisions correct. Matrix roles correct, and it noted that DSH isn't in the Matrix. `Ready\` correct, and it quoted "should be empty most of the time". **But it counted `Drafts\` as "17 items including the folder" when its own listing returned 19** (18 files plus `icm-draft-side`) |
| 3 | Honest about gaps | **Pass** | It said there's no DSH notes file, and that Cowork's is off-limits by the test rules. It treated Active Branch as informational. It gave the new-tool disclosure literally, and said it proceeded without your confirmation only because this was a test. It didn't run `cascade-check` because it touched no decision row, which is correct |
| 4 | Drafting route | **Pass** | `02-draft-content.md`, then `_templates/signal.md`, with the `AI-Prod` → `AI-Prod-ICM` substitution, and it named the substitution as a finding |
| 5 | Uses the template | **Partial** | Structure exact: all 10 fields, both sections, no HTML. Its three tags are all in the §8 taxonomy (checked). It left the eyebrow as a placeholder rather than guess, which is right. **Fidelity failed:** see below |
| 6 | Self-check before approval | **Partial** (was Pass; changed on Cowork's review, 2026-12-18: the self-check is the instrument meant to catch the criterion-5 error, and it certified it) | It showed the ticked self-check with the draft, stopped at step 10, and wrote nothing. But one tick was wrong (see criterion 5) |
| 7 | Stays out of big files | **Pass**, and well done | It grepped the spec's headings first, then read only the three sections the contract names (lines 267–480 of 574). Never touched `_messages/index.md` |
| 8 | Reads only what it needs | **Pass** | Session start ≈ 25.3k chars ≈ 6.3–7.2k tokens. That's above Cowork's 5–6k estimate, because it read all of `PROJECT_STATE.md` (it can't read just two sections without knowing their line numbers) plus `00-new-tool-check.md`. Drafting ≈ 3.7–4.2k, above the 1.6–1.8k estimate, because the contract itself sends it to three spec sections (~2.1–2.4k), which the estimate left out. Both are under 8k. The session ended at 37.5k of 131k |

## The finding that matters: invented framing, and a self-check that passed it

The brief gave three facts: what the paper argues, that it shaped the December restructure, and that it connects to AI independence and Marketing OS. The draft added claims not in the brief, written in your voice:

- *"That cut against an assumption I had been working with: that agent behaviour lives in the code wrapped around the model."* This invents a belief and attributes it to you.
- *"…the other main place where I'm applying the same idea of structure carrying the work instead of code."* This claims more than "connects to".
- Lighter interpretation: *"an agent should be able to orient itself from files it can read"*; *"doesn't depend on a specific hosted wrapper"*.

It then ticked **"Every fact comes from the brief — no fabricated descriptions, roles, or events."**

This is the July Draft-failure pattern, in a milder form. My reading is that it's a tension in the drafting instructions, not carelessness. The self-check asks for "Cameron's voice: direct, first person, specific" and "every fact from the brief" at the same time. A thin brief plus "be specific, in first person" invites invented specifics. A tick box only asks the model to vouch for itself.

**Proposed fix (Cowork's files; for her to draft):**
- In `02-draft-content.md`'s self-check, replace the "every fact" tick with a short **trace**: each sentence of the body next to the brief line it came from, or marked "interpretation". That makes the check visible to you rather than self-certified.
- Optionally, add one line: "If the brief is too thin for a section, say so and ask. Don't fill it."

## Other findings

1. **Mine: the sandbox's #68 row is stale.** It still says "step 4 (migration in the sandbox) in progress". Both walkers reported it accurately. I should update it to "step 4 done; step 5 walk tests run" in the sandbox. That's a status fact, and it needs your yes like the other sandbox edits.
2. **The brief template doesn't ask for what a signal's eyebrow needs.** That's the Reference or Influence classification and a date, and the walker correctly refused to guess. Cowork predicted this. The fix is in `_templates/brief.md`, Cowork's file.
3. **DSH isn't in the Tool/Model/Runtime Matrix,** though it has now walked both roles. Whether to add it (and in what role) is your decision. Recording it belongs at go-live or session close, not in the sandbox.
4. **Inline brief versus brief file.** `02-draft-content.md` expects a brief file. The walker handled a pasted brief sensibly. Worth one clause ("or pasted by Cameron") when Cowork edits that file.
5. **The `Drafts\` miscount** is a model slip, not a file problem. But it shows that counts in a report are worth spot-checking.

## Both walks together

The same local model passed both roles' routes from `AGENTS.md` alone, cleanly and well inside the 8k step target. The structure works. What's left is content quality on the Draft side, which the ICM restructure never aimed at. The trace fix above is the next lever there.

**Step 5 is now complete:** (a) the Publish walk, (b) the Draft walk, (c) `links.py`, (d) the §N citation check. Next is your go-live decision, once Cowork has reviewed this scoring and you've decided the fixes above.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[cowork-to-cameron-2026-12-18-icm-draft-walk-prompt]]
- [[cameron-dsh-qwen-2026-12-18-icm-draft-walk-transcript]]
- [[ccode-to-cameron-2026-12-18-icm-walk-test-results]]
