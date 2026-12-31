# PROJECT_STATE.md

**Last updated:** 2026-12-31
**Updated by:** Claude Code (Publish Agent) — Phase 2 state correction on PR #114's merge: opens session-90. The latest session log is `_session-logs/session-2026-07-15-048.md` (session-89).

Current state only. Read it every session; update it at every session close. If this file and any other file conflict on current state, this file wins.

---

## Active Branch

`session-90` — branched from `main` at `22301a4` (Merge pull request #114 from cameronloudon/session-89). In progress: Open Decision #66 revisit.
Cameron merges to main. Do not commit directly to main.

---

## Next Session Log ID

`NEXT_SESSION_LOG_ID: 2026-07-15-049`
`NEXT_DECISION_NUMBER: 70`

**Session-89 close-out (2026-12-31):** `session-2026-07-15-048.md` written to cover session-89's work: the `links.py` bullet on the published ICM report corrected; 19 messages promoted (batch-43, Thread 35); and three edits approved on 2026-12-20 applied, including a `links.py` run at session close. #66 is still due for its revisit. Same reserved-ID-vs-actual-date pattern. This field advances past it now.

**Trimmed 2026-12-31** (generate-closeout-trim.ps1, threshold 1): session-88 through session-88 close-out paragraphs moved to _ai-context/session-closeout-archive.md. This field advances past them now.

Older close-outs: `_ai-context/session-closeout-archive.md`. Every session log on disk: the generated table in `_ai-context/page-inventory.md`.

---

## Open Decisions

Open decisions only. A resolved decision's row leaves this table and its narrative goes to `_ai-context/decisions-archive.md`, which holds every closed decision. A new decision takes `NEXT_DECISION_NUMBER`, which then increments. When a decision is touched again, state its *current* status in a few sentences; cite the history, don't re-narrate it. Run `.\_ai-context\cascade-check.ps1 -DecisionNumber N` before touching any row.

| # | Item | Phase | Owner | Gate |
|---|---|---|---|---|
| 56 | The Auditor as a genuine third collaborator: two design threads, (1) attribution/telemetry parity and (2) future write-access scoping (Cameron, 2026-07-24) | 9 | Cameron: neither thread has a drafted proposal; both are design questions, not a current build ask. **Thread 1 (attribution):** the Auditor still has no mechanical output pipeline. Every field must exist as literal text in its own response for Cameron to relay, and `timestamp` stays Cameron's annotation. #58 (2026-07-28) gave that text a defined shape (`_ai-context/attribution-schema.md`). When drafted, Thread 1 goes into `_ai-context/auditor-kickoff-prompt.md` or the charter's "Output format" section. **Thread 2 (write access):** no scoping mechanism decided; any future write access needs structural, connector-level enforcement, not a prompt instruction. **Paused, moved here from #66 (Cameron, 2026-12-31):** the Auditor redesign, with the two parts that depend on it, cold-walk coverage lines (Component F) and local robustness validation (Component H). Set aside by Cameron on 2026-08-16 until the instruction redesign settled; no date set. History: `AI-Working/Messages/cowork-to-ccode-2026-07-24-auditor-collaborator-open-decision-request.md`; full row as it stood: `_ai-context/decisions-archive.md`, open-rows appendix | — |
| 64 | Publish Agent AI Independence — live cold test planned. The hardening built under #63 hasn't yet been validated against a genuinely different LLM/wrapper reading `AI_INSTRUCTIONS.md` cold, the way Function A validated the Auditor's own kickoff text. Candidate platform, model, and permission configuration not yet chosen | 9 | Cameron: not yet scheduled. Tracked here so it isn't lost once #63's build work reads as "done" — the build and the validation are separate milestones. **2026-08-02:** Hermes (DeepSeek v4 Pro) has since surfaced as a real candidate for this test (see #65's own genesis) — currently read-only on AI-Prod and nothing else, far short of Publish Agent access; still not scheduled, but no longer purely hypothetical | — |
| 66 | Instruction-set redesign proposed by DeepSeek Harness (2026-08-16), reframed from token cost to AI independence and no tool lock-in; scoped, sequenced plan in `AI-Working/Messages/ccode-to-deepseek-harness-2026-08-16-instruction-redesign-decisions.md` | 9 | Session-80 built the plan's "ready now" bucket. **Revisited 2026-12-31 (session-90) against #68:** Piece 3 and Component A were delivered by #68 (`CONTEXT.md`, the archives, `AGENTS.md` and the session contracts). Component C is dropped: it existed to avoid reading an 85 KB `PROJECT_STATE.md`, now under 9 KB. DeepSeek Harness's config edit is not needed: it loaded this project's `AGENTS.md` unaided in all three December tests. The Auditor redesign moved to #56, still paused. The script-verified-agreement check is built as Check 5 of `function-b-state-check.ps1`, with negative tests; Cowork reviewed it on 2026-12-31, supports closing, and its two code points and two extra tests are in. **Remaining:** Cameron's decision to close. Full row as it stood: `_ai-context/decisions-archive.md`, open-rows appendix | — |

---

### Tool / Model / Runtime Matrix

Multiple rows per role are expected — a default plus any tested or candidate alternatives. Every status claim below is cited; a table entry with no citation is not a status, it's an assertion.

| Role | Tool | Model | Runtime | Status |
|---|---|---|---|---|
| Draft Agent | Cowork | Claude, Anthropic | Hosted | Default — in active use. Product folded into the Claude desktop app and no longer branded "Cowork" (noted 2026-12-18). The project keeps the name Cowork by Cameron's decision (`AI-Working/Messages/cowork-to-ccode-2026-12-18-product-name-change.md`) |
| Draft Agent | AnythingLLM | Gemma4 (gemma4:e4b) | Local-Ollama | Tested 2026-07-03 for AI independence verification — failure was behavioral, not connectivity. Evidence: `_session-logs/session-2026-07-03-002.md`, `AI-Working/OpenWEBUIandGemma4isWHACKED.md`. Retest planned, no date set |
| Draft Agent | DeepSeek Harness | `qwen4-35b-a3b-ud-q4_k_xl` | Local — Strata (Niko1221), 128k context | Candidate (Cameron, 2026-12-20). Walked the Draft role cold 2026-12-18: route passed, but the draft credited Cameron with a belief the brief did not give (`_messages/ccode-to-cameron-2026-12-18-icm-draft-walk-results.md`). Passed the thin-brief trace test 2026-12-20, 6 of 6: one run, and the model could tell it was being tested (`_messages/ccode-to-cameron-2026-12-20-trace-fix-test-results.md`; Cowork's review, `_messages/cowork-to-ccode-2026-12-20-trace-fix-test-review.md`) |
| Publish Agent | Claude Code | Claude, Anthropic | Hosted | Default — in active use |
| Publish Agent | OpenCode | `big-pickle` | Hosted (token) | Configured alternative — `opencode.json` (gitignored). Confirmed real and deliberate by Cameron 2026-07-05 (Open Decision #31), not a placeholder |
| Review Agent | External, rotating | DeepSeek (most recent) | Hosted | Ad hoc, per-review |
| Auditor | AnythingLLM | DeepSeek (`deepseek-v4-pro`) | Local UI, hosted model | Charter ratified 2026-07-11 (`_ai-context/auditor-charter.md`); first genuine Function A run 2026-07-19, repeatability confirmed 2026-07-26 (Open Decision #47). **Max Tool Calls Per Response raised 10 → 30, 2026-07-26** — the 10-call default was hit mid-walk during that day's second repeatability attempt, which then fabricated a continuation rather than stopping (fixed at the kickoff-text level too, see auditor-kickoff-prompt.md Round 3); this is the actual configured environment fact, not documented anywhere else in the repo |

---

## Moved out on 2026-12-18 (ICM restructure, Open Decision #68)

- Instruction File Index → `_ai-context/CONTEXT.md` (old table, verbatim: `_ai-context/instruction-provenance.md`, appendix)
- Page Inventory, and the session-log list → `_ai-context/page-inventory.md`
- Closed decision rows → `_ai-context/decisions-archive.md` (rows verbatim in its appendix)
- Older close-out paragraphs → `_ai-context/session-closeout-archive.md`
- Role Access → `AI_INSTRUCTIONS.md` §3 (the one home); Enforcement Basis → `_ai-context/enforcement-basis.md`
- Collections declared in `_config.yml` → `_config.yml` itself
