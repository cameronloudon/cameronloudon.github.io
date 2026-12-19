# PROJECT_STATE.md

**Last updated:** 2026-12-20
**Updated by:** Claude Code (Publish Agent) — session-86 close-out. The latest session log is `_session-logs/session-2026-07-15-045.md` (session-86).

Current state only. Read it every session; update it at every session close. If this file and any other file conflict on current state, this file wins.

---

## Active Branch

`session-86` — branched from `main` at `82af15e` (Merge pull request #110 from cameronloudon/session-85). Work finished and closed out 2026-12-20; awaiting Cameron's PR and merge.
Cameron merges to main. Do not commit directly to main.

---

## Next Session Log ID

`NEXT_SESSION_LOG_ID: 2026-07-15-046`
`NEXT_DECISION_NUMBER: 69`

**Session-86 close-out (2026-12-20):** `session-2026-07-15-045.md` written to cover session-86's work: `system-architecture.md` brought into line with the ICM restructure, and the Auditor charter, its kickoff prompt and the content spec moved to the `AGENTS.md` entry path. Same reserved-ID-vs-actual-date pattern. This field advances past it now.

**Trimmed 2026-12-20** (generate-closeout-trim.ps1, threshold 1): session-85 through session-85 close-out paragraphs moved to _ai-context/session-closeout-archive.md. This field advances past them now.

Older close-outs: `_ai-context/session-closeout-archive.md`. Every session log on disk: the generated table in `_ai-context/page-inventory.md`.

---

## Open Decisions

Open decisions only. A resolved decision's row leaves this table and its narrative goes to `_ai-context/decisions-archive.md`, which holds every closed decision. A new decision takes `NEXT_DECISION_NUMBER`, which then increments. When a decision is touched again, state its *current* status in a few sentences; cite the history, don't re-narrate it. Run `.\_ai-context\cascade-check.ps1 -DecisionNumber N` before touching any row.

| # | Item | Phase | Owner | Gate |
|---|---|---|---|---|
| 56 | The Auditor as a genuine third collaborator: two design threads, (1) attribution/telemetry parity and (2) future write-access scoping (Cameron, 2026-07-24) | 9 | Cameron: neither thread has a drafted proposal; both are design questions, not a current build ask. **Thread 1 (attribution):** the Auditor still has no mechanical output pipeline. Every field must exist as literal text in its own response for Cameron to relay, and `timestamp` stays Cameron's annotation. #58 (2026-07-28) gave that text a defined shape (`_ai-context/attribution-schema.md`). When drafted, Thread 1 goes into `_ai-context/auditor-kickoff-prompt.md` or the charter's "Output format" section. **Thread 2 (write access):** no scoping mechanism decided; any future write access needs structural, connector-level enforcement, not a prompt instruction. History: `AI-Working/Messages/cowork-to-ccode-2026-07-24-auditor-collaborator-open-decision-request.md`; full row as it stood: `_ai-context/decisions-archive.md`, open-rows appendix | — |
| 64 | Publish Agent AI Independence — live cold test planned. The hardening built under #63 hasn't yet been validated against a genuinely different LLM/wrapper reading `AI_INSTRUCTIONS.md` cold, the way Function A validated the Auditor's own kickoff text. Candidate platform, model, and permission configuration not yet chosen | 9 | Cameron: not yet scheduled. Tracked here so it isn't lost once #63's build work reads as "done" — the build and the validation are separate milestones. **2026-08-02:** Hermes (DeepSeek v4 Pro) has since surfaced as a real candidate for this test (see #65's own genesis) — currently read-only on AI-Prod and nothing else, far short of Publish Agent access; still not scheduled, but no longer purely hypothetical | — |
| 66 | Instruction-set redesign proposed by DeepSeek Harness (2026-08-16), reframed from token cost to AI independence and no tool lock-in; scoped, sequenced plan in `AI-Working/Messages/ccode-to-deepseek-harness-2026-08-16-instruction-redesign-decisions.md` | 9 | Session-80 built and tested the plan's "ready now" bucket. **Still open:** Component C (session-start pack); Piece 3 (Instruction File Index / decision-narrative destination); Component A; the script-verified-agreement extension to `function-b-state-check.ps1` (gated on Piece 3, carries Cowork's negative-test requirement); the Auditor redesign (set aside, not abandoned); two config edits that are Cameron's (DeepSeek Harness's `cordis.patch.yml`; Cowork's `project_instructions`). Several overlap #68; revisit when #68 closes (Cameron's decision). Full row as it stood: `_ai-context/decisions-archive.md`, open-rows appendix | — |
| 68 | Cameron brought **icm-architect** to the project and asked what applying it would look like; Cowork laid out the steps (corrected 2026-12-19, session-85: this row said "Cowork proposed using icm-architect"; confirmed by Cameron). The decision: use **icm-architect** (RinDig, MIT, arXiv:2603.16021 — Interpretable Context Methodology) to restructure the agent-facing files (the root `.md` files, `_ai-context/`, `PROJECT_STATE.md`'s own organization — not the Jekyll website) into an ICM workspace: a small `AGENTS.md` entry file under ~60 lines, a contract per working step, and a "walk test" (a memory-less agent must orient from the entry file plus at most two more reads) | 9 | Session-84, 2026-12-18: icm-architect pinned in `Tools\` (reference only, scripts not run); sandbox `AI-Prod-ICM` created; baseline, audit, proposal v2 with Cowork's review, and Cowork's Draft-side drafts done (`AI-Working/Messages/`, 2026-12-18). Cameron approved v2; step 4 (migration in the sandbox) done. Step 5 done: cold walks by a local model (qwen4-35b-a3b in DeepSeek Harness) passed the Publish route 7/7 and the Draft route 6 of 9, with 1 mostly and 2 partial (route and template sound; the draft added framing not in the brief, and its self-check passed it); `links.py` and the §N citation check were run, and their fixes applied. Results in `AI-Working/Messages/ccode-to-cameron-2026-12-18-icm-*walk-results.md`. Cowork's drafting fixes from the Draft walk (a sentence-to-brief trace table, brief eyebrow fields, a shorter spec reading) were applied 2026-12-18. **Applied to the repo on session-84** (Cameron's go-live decision, 2026-12-18; 25 items, listed in `AI-Working/Messages/ccode-to-cameron-2026-12-18-icm-go-live-change-summary.md`), merged as PR #109. The messages are promoted (`_messages/` Thread 34) and the report is published at `/ideas/honey-i-shrunk-the-context/` (session-85, 2026-12-19). Session-86 (2026-12-20) updated the documents the restructure had missed: `system-architecture.md`, the Auditor charter and kickoff prompt, and the content spec. The charter (§8) calls for an Auditor run after major structural change; not yet scheduled. **Still open before this closes:** Cameron applies Cowork's pointer updates outside the repo (`cowork-conventions.md`, `Protocols\`, Cowork's project instructions); a short test of the trace fix with a deliberately thin brief; whether DeepSeek Harness enters the Matrix (Cowork suggests Candidate). Then revisit #66. Tracked separately from #66 by Cameron's decision; revisit #66 once this closes | — |

---

### Tool / Model / Runtime Matrix

Multiple rows per role are expected — a default plus any tested or candidate alternatives. Every status claim below is cited; a table entry with no citation is not a status, it's an assertion.

| Role | Tool | Model | Runtime | Status |
|---|---|---|---|---|
| Draft Agent | Cowork | Claude, Anthropic | Hosted | Default — in active use. Product folded into the Claude desktop app and no longer branded "Cowork" (noted 2026-12-18). The project keeps the name Cowork by Cameron's decision (`AI-Working/Messages/cowork-to-ccode-2026-12-18-product-name-change.md`) |
| Draft Agent | AnythingLLM | Gemma4 (gemma4:e4b) | Local-Ollama | Tested 2026-07-03 for AI independence verification — failure was behavioral, not connectivity. Evidence: `_session-logs/session-2026-07-03-002.md`, `AI-Working/OpenWEBUIandGemma4isWHACKED.md`. Retest planned, no date set |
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
