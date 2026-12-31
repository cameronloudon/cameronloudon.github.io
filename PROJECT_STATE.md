# PROJECT_STATE.md

**Last updated:** 2026-12-31
**Updated by:** Claude Code (Publish Agent) — session-88: Open Decision #69 logged, server work brought into the workflow. The latest session log is `_session-logs/session-2026-07-15-046.md` (session-87).

Current state only. Read it every session; update it at every session close. If this file and any other file conflict on current state, this file wins.

---

## Active Branch

`session-88` — branched from `main` at `fa5b3fd` (Merge pull request #112 from cameronloudon/session-87). In progress: Open Decision #69 (server work), with the approved short-paths edit to `session/02-draft-content.md`.
Cameron merges to main. Do not commit directly to main.

---

## Next Session Log ID

`NEXT_SESSION_LOG_ID: 2026-07-15-047`
`NEXT_DECISION_NUMBER: 70`

**Session-87 close-out (2026-12-20):** `session-2026-07-15-046.md` written to cover session-87's work: the thin-brief trace test passed, its three drafting fixes applied, DeepSeek Harness added to the Matrix as a Draft Candidate, and Open Decision #68 closed. Two things follow from #68: #66 is due for its revisit, and an Auditor run is due after the restructure (`auditor-charter.md` §8), not yet scheduled. Same reserved-ID-vs-actual-date pattern. This field advances past it now.

**Trimmed 2026-12-20** (generate-closeout-trim.ps1, threshold 1): session-86 through session-86 close-out paragraphs moved to _ai-context/session-closeout-archive.md. This field advances past them now.

Older close-outs: `_ai-context/session-closeout-archive.md`. Every session log on disk: the generated table in `_ai-context/page-inventory.md`.

---

## Open Decisions

Open decisions only. A resolved decision's row leaves this table and its narrative goes to `_ai-context/decisions-archive.md`, which holds every closed decision. A new decision takes `NEXT_DECISION_NUMBER`, which then increments. When a decision is touched again, state its *current* status in a few sentences; cite the history, don't re-narrate it. Run `.\_ai-context\cascade-check.ps1 -DecisionNumber N` before touching any row.

| # | Item | Phase | Owner | Gate |
|---|---|---|---|---|
| 56 | The Auditor as a genuine third collaborator: two design threads, (1) attribution/telemetry parity and (2) future write-access scoping (Cameron, 2026-07-24) | 9 | Cameron: neither thread has a drafted proposal; both are design questions, not a current build ask. **Thread 1 (attribution):** the Auditor still has no mechanical output pipeline. Every field must exist as literal text in its own response for Cameron to relay, and `timestamp` stays Cameron's annotation. #58 (2026-07-28) gave that text a defined shape (`_ai-context/attribution-schema.md`). When drafted, Thread 1 goes into `_ai-context/auditor-kickoff-prompt.md` or the charter's "Output format" section. **Thread 2 (write access):** no scoping mechanism decided; any future write access needs structural, connector-level enforcement, not a prompt instruction. History: `AI-Working/Messages/cowork-to-ccode-2026-07-24-auditor-collaborator-open-decision-request.md`; full row as it stood: `_ai-context/decisions-archive.md`, open-rows appendix | — |
| 64 | Publish Agent AI Independence — live cold test planned. The hardening built under #63 hasn't yet been validated against a genuinely different LLM/wrapper reading `AI_INSTRUCTIONS.md` cold, the way Function A validated the Auditor's own kickoff text. Candidate platform, model, and permission configuration not yet chosen | 9 | Cameron: not yet scheduled. Tracked here so it isn't lost once #63's build work reads as "done" — the build and the validation are separate milestones. **2026-08-02:** Hermes (DeepSeek v4 Pro) has since surfaced as a real candidate for this test (see #65's own genesis) — currently read-only on AI-Prod and nothing else, far short of Publish Agent access; still not scheduled, but no longer purely hypothetical | — |
| 66 | Instruction-set redesign proposed by DeepSeek Harness (2026-08-16), reframed from token cost to AI independence and no tool lock-in; scoped, sequenced plan in `AI-Working/Messages/ccode-to-deepseek-harness-2026-08-16-instruction-redesign-decisions.md` | 9 | Session-80 built and tested the plan's "ready now" bucket. **Still open:** Component C (session-start pack); Piece 3 (Instruction File Index / decision-narrative destination); Component A; the script-verified-agreement extension to `function-b-state-check.ps1` (gated on Piece 3, carries Cowork's negative-test requirement); the Auditor redesign (set aside, not abandoned); one config edit that is Cameron's (DeepSeek Harness's `cordis.patch.yml`; the other, Cowork's `project_instructions`, was done 2026-12-20). Several overlap #68, which closed 2026-12-20, so this decision is now due for its revisit (Cameron's decision): check which items #68 already covered. Full row as it stood: `_ai-context/decisions-archive.md`, open-rows appendix | — |
| 69 | Server work belongs to the Publish Agent role: Cameron's project server brought into the session cycle, the role table and the architecture document (Cameron, 2026-12-31) | 9 | Cameron decided: whichever tool fills the Publish role manages the server, and a tool new to the role needs Cameron's explicit permission before its first action there. Proposed by Claude Code, reviewed by Cowork, agreed, go-ahead given 2026-12-31. Built in session-88: `_ai-context/session/02-operate-server.md`, the credentials rule in `AI_INSTRUCTIONS.md` §6, `system-architecture.md` §5c, and routing. Cowork's matching lines for `draft-agent-config.md`, approved by Cameron the same day, are in too. **All parts built; still open only until Cameron confirms it closed.** The proposal thread stays in `AI-Working/Messages/` and is not promoted, because it discusses private server details | — |

---

### Tool / Model / Runtime Matrix

Multiple rows per role are expected — a default plus any tested or candidate alternatives. Every status claim below is cited; a table entry with no citation is not a status, it's an assertion.

| Role | Tool | Model | Runtime | Status |
|---|---|---|---|---|
| Draft Agent | Cowork | Claude, Anthropic | Hosted | Default — in active use. Product folded into the Claude desktop app and no longer branded "Cowork" (noted 2026-12-18). The project keeps the name Cowork by Cameron's decision (`AI-Working/Messages/cowork-to-ccode-2026-12-18-product-name-change.md`) |
| Draft Agent | AnythingLLM | Gemma4 (gemma4:e4b) | Local-Ollama | Tested 2026-07-03 for AI independence verification — failure was behavioral, not connectivity. Evidence: `_session-logs/session-2026-07-03-002.md`, `AI-Working/OpenWEBUIandGemma4isWHACKED.md`. Retest planned, no date set |
| Draft Agent | DeepSeek Harness | `qwen4-35b-a3b-ud-q4_k_xl` | Local — Strata (Niko1221), 128k context | Candidate (Cameron, 2026-12-20). Walked the Draft role cold 2026-12-18: route passed, but the draft credited Cameron with a belief the brief did not give (`_messages/ccode-to-cameron-2026-12-18-icm-draft-walk-results.md`). Passed the thin-brief trace test 2026-12-20, 6 of 6: one run, and the model could tell it was being tested (`AI-Working/Messages/ccode-to-cameron-2026-12-20-trace-fix-test-results.md`; Cowork's review, `cowork-to-ccode-2026-12-20-trace-fix-test-review.md`) |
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
