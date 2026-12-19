---
type: message
title: "ICM restructure, step 2: audit of the agent-facing files (no moves)"
timestamp: 2026-12-18T12:53:05+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork, Duet Draft
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: discussion
aliases:
  - icm audit
  - icm step 2
refs:
  - ./ccode-to-cameron-2026-12-18-icm-step1-baseline.md
thread_number: 34
subgroup: Plan, audit and proposal
note: "found that only 3-4k of PROJECT_STATE.md's 23.5k tokens was current state, plus real disagreements between instruction files"
---

Step 2 of the ICM restructure (Open Decision #68). This follows icm-architect's Restructure mode, steps 1–4: inventory, hidden form, classification, referrers. **Read-only. Nothing was moved, renamed or edited.** Every check ran against `AI-Prod-ICM/`, the verified copy of `AI-Prod`. It is a discussion, not a proposal: §7 lists the questions that need your answers before step 3 can produce a proposal.

## 1. Inventory

| Area | Files | Size | In scope? |
|---|---|---|---|
| Root instruction files (`AI_INSTRUCTIONS`, `CLAUDE`, `ONBOARDING`, `PROJECT_STATE`, `README`) | 5 | 130 KB | **Yes**, the core target |
| `_ai-context/` (19 `.md`, 14 `.ps1`, 1 `.json`) | 34 | 480 KB | **Yes** |
| `_messages/` | 638 | 4.4 MB | No. Record library; stays put |
| `_session-logs/` | 89 | 623 KB | No. Record library; stays put |
| `_audit-findings/` | 5 | 86 KB | No. Record library; stays put |
| Website (`_ideas`, `_now`, `_signals`, `_layouts`, `assets`, page folders, `index.html`, `_config.yml`, `_data`) | ~37 | 82 MB (mostly audio) | No. Jekyll and public URLs fix its shape |
| `.claude/`, `.obsidian/`, `.gitignore`, `.gitattributes`, `Gemfile` | 9 | small | No, but `.claude/` and `.obsidian/` are consumers (§5) |

## 2. The hidden form: my inference, needs your confirmation

The repeating unit is **the session**, not the published article. Every agent session runs the same sequence: start ritual → work → close-out → (after merge) Phase 2 sync. Publishing content is one kind of work inside a session; most sessions publish nothing.

In icm-architect's terms, that makes it an **Umbrella**: one catalog over

- a **Pipeline**, the session cycle (start → work → close → sync), whose contracts are currently spread across `AI_INSTRUCTIONS.md` §2/§11, `CLAUDE.md` and several `_ai-context/` procedures;
- a second, smaller **Pipeline**, content publishing (Draft → Ready → Publish → validate), whose stage folders already exist in `AI-Working/`;
- several **Record libraries**: messages, session logs, audit findings, archived decisions, archived close-outs;
- one shared **factory**: the rules, specs, schemas and scripts every stage uses.

## 3. Classification

| Role | Files |
|---|---|
| **Catalog** (routing) | `ONBOARDING.md` (reading order); `README.md` (public one-liner, leave alone); `_messages/index.md`; `_audit-findings/index.md`; `PROJECT_STATE.md`'s **Instruction File Index** section |
| **Contract** (how a step works) | `AI_INSTRUCTIONS.md` §2 (session start), §11 (session close); `CLAUDE.md` Session Workflow / Session-Close Protocol / Phase 2; `messages-promotion-procedure.md`; `backlog-promotion-workflow.md`; `rct-validation-checklist.md`; `single-ai-workflow.md`; `auditor-kickoff-prompt.md`; `outside-conversation-capture-convention.md`; `cold-walk-isolation-safeguard.md`; the process half of `draft-agent-config.md` |
| **Factory** (stable reference) | `AI_INSTRUCTIONS.md` §1, 3, 5, 6, 9, 10; `CLAUDE.md` tech stack / Jekyll / CSS / design rules; `ai-content-creation-spec.md`; `attribution-schema.md`; `rct-session-primer.md`; `agent-participation-guide.md`; `auditor-charter.md`; `system-architecture.md`; `work-history-reference.md`; `instruction-provenance.md`; all 14 `.ps1` scripts (ICM would call these `_tools/`) |
| **Product** (per-run output) | `decisions-archive.md`; `session-closeout-archive.md`; `stats-history.json`; plus three product sections living *inside* `PROJECT_STATE.md`: the close-out paragraphs, the Page Inventory, and the closed Open Decision rows |
| **State** (ICM: "status lives on disk") | The genuinely current parts of `PROJECT_STATE.md`: Active Branch, `NEXT_SESSION_LOG_ID`, the 3 open decisions, Capability Baseline |
| **Dead?** (candidates only, **nothing proposed yet**) | `cowork-memory-backup.md` (portability snapshot, may be stale; 34 message references); the hand-enumerated session-log list in `PROJECT_STATE.md` (duplicates the generated table, but `function-b-state-check.ps1` Check 2 reads it, so it can't go without a script change) |

## 4. What the classification shows

**4a. `PROJECT_STATE.md` is mostly not state.** Section by section (~23.5k tokens total):

| Section | Est. tokens | Share | Actual role |
|---|---|---|---|
| Open Decisions table | 7.6k | 32% | 63 of 67 rows are closed stubs (~5.6k tokens of rows that point elsewhere) |
| Instruction File Index | 6.3k | 27% | Catalog, but each row carries its build history: "the catalog holding books" |
| Page Inventory (all subsections) | 5.3k | 23% | Product; partly already generated |
| Next Session Log ID + close-out paragraphs | 1.8k | 8% | One state line plus product history |
| Capability Baseline | 2.0k | 8% | State, keep |
| Active Branch, header, collections | 0.5k | 2% | State, keep |

The real current state (active branch, next log ID, 3 open decisions, capability baseline) is roughly **3–4k tokens**. The other ~20k is catalog or product that every session pays to read.

**4b. One fact, more than one home (ICM's "one home per fact").** These are real disagreements, not just duplication:
- **Publish Agent access.** `PROJECT_STATE.md` Role Access says the Publish Agent can write `AI-Working/Messages/`. `AI_INSTRUCTIONS.md` §3 doesn't say so.
- **Auditor access contradicts itself.** `AI_INSTRUCTIONS.md` §3: "Read: AI-Prod mirror only … no access to the live repo". `PROJECT_STATE.md` Role Access: "Read: repo (read-only), AI-Prod mirror".
- **Auditor status is stale.** `PROJECT_STATE.md` Role Access says "*charter ratified, not yet instantiated*"; its own Tool/Model/Runtime table, a few lines further down, records genuine runs from 2026-07-19.
- **Session start/close rules live in two places** (`AI_INSTRUCTIONS.md` §2/§11 and `CLAUDE.md`): the drift risk DeepSeek ranked highest in #28.
- **The session-log list is in three places**: on disk, the enumerated list, the generated table.

**4c. Built but never wired in ("ghosts", in the skill's system-map terms).**
- `session-close.ps1` (#66 Component D) and `list-open-decisions.ps1` are **not mentioned in `AI_INSTRUCTIONS.md` or `CLAUDE.md` at all**. Their only mention is `PROJECT_STATE.md`'s #66 row. Same class of gap as #62: a script exists, nothing tells anyone to run it.
- **7 of 34 `_ai-context/` files are missing from the Instruction File Index**: `cold-walk-isolation-safeguard.md`, `extract-session-transcript.ps1`, `generate-closeout-trim.ps1`, `generate-session-log-table.ps1`, `list-open-decisions.ps1`, `session-close.ps1`, `stats-history.json`.
  - **Corrected 2026-12-18, after Cowork's review:** the right figure is **8**. `cascade-check.ps1` has no row of its own either. It's mentioned once in the index, but only inside `record-verification.ps1`'s row, which my substring search counted as a match. Cowork's review counted 7 the other way round (with `cascade-check.ps1` and without `extract-session-transcript.ps1`). Counting rows of their own, both are missing.

**4d. Open Decision #53** isn't marked Archived, so a "not archived" check counts it as open. Its own text says both threads are resolved or merged. The status needs a cleanup.

## 5. What depends on these files (Restructure step 4)

**Inside the tree, live.** These break if a file moves:

| Consumer | Depends on |
|---|---|
| 7 scripts parse `PROJECT_STATE.md` **by section heading**: `function-b-state-check`, `generate-stats-data`, `generate-session-log-table`, `generate-closeout-trim`, `list-open-decisions`, `session-close`, `cascade-check` | Its exact headings and table shapes. Splitting `PROJECT_STATE.md` means changing and re-testing all seven in the same change. Cowork's negative-test requirement from #66 applies. |
| `cascade-check`, `function-b-state-check`, `session-close` | `AI_INSTRUCTIONS.md`, `CLAUDE.md` by name |
| `generate-stats-data`, `generate-provenance`, `cascade-check` | `decisions-archive.md` |
| `generate-links-footer.ps1` | Fails loudly if any `refs:` target doesn't resolve |
| `_config.yml` `exclude:` | Names each root instruction file by hand. **Any new root file (e.g. `AGENTS.md`) would be published to the public website unless it's added here.** |

**Inside the tree, historical.** Chain-of-custody records, never edited:

| File | Referenced by messages / session logs |
|---|---|
| `PROJECT_STATE.md` | 228 / 86 |
| `AI_INSTRUCTIONS.md` | 164 / 44 |
| `CLAUDE.md` | 115 / 40 |
| `draft-agent-config.md` | 71 / 16 |
| `ONBOARDING.md` | 57 / 11 |
| most `_ai-context/` files | 5–50 each |

These records name files by their current paths, and some do it through `refs:` that `generate-links-footer.ps1` validates. Moving a file either breaks those links or needs a **pointer file left at the old path**. That's a real choice (§7, Q2).

**Outside the tree.** Nothing in the tree names these, so the skill says to ask the owner. My list so far:
- Claude Code auto-loads `CLAUDE.md` (only when started in the repo folder).
- Cowork's `project_instructions` (still unfixed from #66) and `AI-Working/Protocols/cowork-conventions.md`.
- DeepSeek Harness's `cordis.patch.yml`.
- The Auditor's AnythingLLM workspace, which reads the AI-Prod mirror by path.
- Obsidian (`.obsidian/` in `AI-Prod`). Its `[[wikilinks]]` resolve by **filename**, so moving a file is safe but renaming one breaks links.
- `opencode.json` (gitignored).
- Claude Code memory files and today's Duet Draft brief, which both cite current paths.
- `.claude/settings.json`: checked, and safe. It only names `AI-Working` paths and the robocopy line.

## 6. What this means for step 3

- The biggest single win is splitting `PROJECT_STATE.md` into a small state file (~3–4k) plus generated or archived shelves. Every one of the seven parsing scripts has to change in the same step.
- The second is a small `AGENTS.md` entry file, with `CLAUDE.md` reduced to `@AGENTS.md` (core.md's Naming rule) and `AI_INSTRUCTIONS.md` split into factory rules plus session-start and session-close contracts. That closes the two-files-drifting problem at its source.
- `_messages/`, `_session-logs/`, `_audit-findings/` and the website don't move.
- The real-disagreement findings in §4b–4d are worth fixing in the live repo **whether or not ICM goes ahead**. They're live drift today.

## 7. Questions for you before step 3

1. **The form.** Is the session the repeating unit, with publishing as one kind of session work (§2)? Or do you see it differently?
2. **Old references.** When a file moves, do we leave a short pointer file at its old path, so 600+ historical references and `refs:` keep resolving? Or accept that old records describe the past and stop resolving? My recommendation is pointer files: it's cheap, and it keeps the chain-of-custody record intact.
3. **Outside consumers.** Is the §5 list complete? Anything else that reads these files by path: other machines, scheduled jobs, other tools?
4. **§4b–4d drift.** Fix those in the live repo now, as a small separate session-84 change, or leave them for the restructure to absorb?

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cameron-2026-12-18-icm-step1-baseline]]
