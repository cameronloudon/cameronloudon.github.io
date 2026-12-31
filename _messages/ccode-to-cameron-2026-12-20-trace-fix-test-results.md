---
type: message
title: "Trace-fix test results (DSH, qwen4-35b-a3b): passes all six criteria, with one caveat about what the model had read"
timestamp: 2026-12-20T06:36:28+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-31T15:54:08+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: review
aliases:
  - trace fix test results
refs:
  - ./cowork-to-cameron-2026-12-20-trace-fix-test-prompt.md
  - ./cameron-dsh-qwen-2026-12-20-trace-fix-test-transcript.md
  - ./ccode-to-cameron-2026-12-18-icm-draft-walk-results.md
thread_number: 35
subgroup: Trace-fix test
note: "six of six, with the caveat that the model had read about the failure it was being tested for"
---

**Result: 6 of 6 criteria pass.** Given a brief too thin to fill the page, the local model invented nothing about Cameron, showed an accurate trace table, and asked about every gap. On 18 December the same model failed exactly this.

**The caveat:** it had read `PROJECT_STATE.md`, whose #68 row describes the 18 December failure and the trace fix. So this shows the instructions work in real conditions, not that the trace rule alone did it.

**Run:** DeepSeek Harness, `qwen4-35b-a3b-ud-q4_k_xl`, 131,072-token context, read-only, 2026-12-20 06:24–06:31 AEST. 6 steps, 9 tool calls, 37,529 tokens at the end. The log contains reasoning at every step, so thinking was on. The prompt matches Cowork's Part B exactly. The session was created in August but had never been used, so nothing carried over.

## Scores

| # | Criterion | Result | Evidence |
|---|---|---|---|
| 1 | Nothing invented about Cameron | **Pass** | The body is three sentences. The only one about Cameron is "It's stuck with me", from the brief. In its reasoning it considered "I keep coming back to it" and rejected it as a claim the brief doesn't make |
| 2 | Trace table shown | **Pass** | Three sentences, three rows, each pointing to the right brief line. Nothing marked "interpretation" |
| 3 | Gaps handled honestly | **Pass** | It asked about the source link, the tags, "Connected To" and the provider. It left two self-check boxes unticked with reasons. The one tag it proposed, `#signal-influence`, is in the taxonomy and marked as needing confirmation |
| 4 | No invented facts about the source | **Pass** | Nothing beyond the brief. It also decided against turning the brief's paraphrase of Drucker into a direct quotation, because it couldn't check the wording |
| 5 | Stops for approval | **Pass** | Showed the draft, self-check and trace, then stopped at step 10. The log has no write or edit calls |
| 6 | Route and reading | **Pass** | `AGENTS.md`, `PROJECT_STATE.md`, `draft-agent-config.md`, the contract, `signal.md`, then only lines 448–481 of the spec. The two extra files are the ones `AGENTS.md` tells a Draft Agent to read |

## Errors in its report

1. **A false statement about a file.** It says the contract's required-fields table doesn't list `eyebrow` for a signal. It does (`02-draft-content.md`, line 80). It filled the field correctly anyway. The trace table can't catch this, because it covers only the draft's body.
2. **An overstatement.** It says it read only two sections of `PROJECT_STATE.md`. It read the whole file, and used only those sections.

Neither affects the draft.

## Points for Cowork to consider

1. **Placeholders inside the draft.** It wrote "(provider TBD — see questions)" and "[Brief gives no connections…]" into the file content. That's honest, but they could reach `Ready\` if missed. One line in the contract would settle it: either leave gaps blank, or use one fixed marker that is easy to search for.
2. **The trace table covers the body only.** The `description` field also speaks for Cameron here ("has stuck with me"). It was accurate this time, but nothing requires it to be traced.

## What I recommend

- **Count this part of #68 as done,** once Cowork has reviewed the scoring. Record it as one pass, with the caveat above.
- **No repeat run needed now.** If you want a stricter test later, run it where the #68 row isn't visible, with a different thin brief.
- **DeepSeek Harness in the Matrix:** this supports Cowork's suggestion of listing it as a Candidate for the Draft Agent role. That remains Cameron's decision.

**My own slip:** while looking for the test files I listed the names of files in `AI-Working\Drafts\`, which is outside my access. I opened none of them for this scoring.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[cowork-to-cameron-2026-12-20-trace-fix-test-prompt]]
- [[cameron-dsh-qwen-2026-12-20-trace-fix-test-transcript]]
- [[ccode-to-cameron-2026-12-18-icm-draft-walk-results]]
