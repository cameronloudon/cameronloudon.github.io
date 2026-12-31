---
type: reference
title: "_ai-context — what each file is and when to read it"
aliases:
  - instruction file index
  - ai-context router
refs:
  - ../AGENTS.md
  - ./session/CONTEXT.md
  - ./instruction-provenance.md
---

Read the one file your task needs, not the shelf. This router replaced `PROJECT_STATE.md`'s Instruction File Index on 2026-12-18; that table's full history notes are kept verbatim in `instruction-provenance.md`, "Appendix — Instruction File Index as of 2026-12-18".

**Paths:** relative to the repo root. The Draft Agent reads them through `C:\Users\camer\Documents\AI\AI-Prod\`.

## Instruction files — canonical and derivative

The sync check in `session/01-start.md` compares each derivative against `AI_INSTRUCTIONS.md`.

| File | What it is | Read when |
|---|---|---|
| `AGENTS.md` | Entry file for every agent | Every session, first |
| `AI_INSTRUCTIONS.md` | Canonical, tool-agnostic rules. Wins over every derivative | Every session |
| `CLAUDE.md` | Claude Code's auto-load pointer to `AGENTS.md`, plus heading stubs | Auto-loads for Claude Code |
| `ONBOARDING.md` | Pointer to `AGENTS.md` (old entry file) | Never needed; kept so references resolve |
| `_ai-context/draft-agent-config.md` | **Derivative** for the Draft Agent: role, session start, boundaries, check-and-balance trigger | Every Draft session |
| `AI-Working/Protocols/cowork-conventions.md` (outside the repo) | Cowork's tool-specific notes for the Draft role | Every Draft session, Cowork only |
| `_ai-context/cowork-memory-backup.md` | Plain-language export of Cowork's memory, for a replacement Draft Agent. Cowork's other memory files are backed up in `AI-Working/Protocols/`; they are onboarding context, not instruction files | Once, at onboarding |

## Session contracts and templates

| File | What it is | Read when |
|---|---|---|
| `_ai-context/session/` | The session cycle as contracts (00 new tool, 01 start, 02 work, including server work, 03 close, 04 sync). `session/CONTEXT.md` shows it on one screen | Only the contract for your step |
| `_ai-context/_templates/` | Starters: one per `content_type`, a brief, a Messages header, a Claude Code prompt | When the contract says copy one |

## Publishing and content

| File | What it is | Read when |
|---|---|---|
| `_ai-context/ai-content-creation-spec.md` | Technical and design spec: file format, CSS, typography, layout, components, content templates, voice, tag taxonomy | The sections your page needs |
| `_ai-context/rct-session-primer.md` | RCT framework, collaboration note and session log formats | Before publishing; at session close |
| `_ai-context/rct-validation-checklist.md` | Pre-publish checklist | Before every commit that adds or changes published content |
| `_ai-context/page-inventory.md` | Every published page and collection entry, with status | Before publishing; when a page is added, changed or removed |
| `_ai-context/work-history-reference.md` | Cameron's career chronology and About-page voice | When updating `about/about.html` or `about/work-history.html` |
| `_ai-context/single-ai-workflow.md` | How one AI handles both roles | If one AI holds Draft and Publish |
| `_ai-context/attribution-schema.md` | `role:`/`wrapper:`/`identity:` and `generated:` definitions | Before adding them to any file |

## The record — messages, findings, decisions

| File | What it is | Read when |
|---|---|---|
| `_ai-context/agent-participation-guide.md` | Proposal / review / consensus protocol, `stage:` values, the review bar | Before proposing or reviewing; once at cold onboarding |
| `_ai-context/messages-promotion-procedure.md` | What each promoted `_messages/` file must carry | Before promoting anything |
| `_ai-context/backlog-promotion-workflow.md` | Choosing, scoping and verifying a promotion batch | Before any batch |
| `_ai-context/outside-conversation-capture-convention.md` | Capturing outside-platform (pre-founding) conversations | Before capturing or promoting one |
| `_ai-context/decisions-archive.md` | Full narrative of every closed Open Decision | Only when a "#N" citation points here |
| `_ai-context/session-closeout-archive.md` | Past session close-out paragraphs | Only when tracing a past close-out |
| `_ai-context/instruction-provenance.md` | Why each rule exists, and the evidence behind it | When checking whether a rule is still justified |

## Auditor and system reference

| File | What it is | Read when |
|---|---|---|
| `_ai-context/auditor-charter.md` | The Auditor's complete standing brief | Before an Auditor run |
| `_ai-context/auditor-kickoff-prompt.md` | Literal kickoff text for a Function A run | Immediately before starting one |
| `_ai-context/cold-walk-isolation-safeguard.md` | How a cold-walk (Function A) run is verified as genuinely blank going in | When setting up a cold walk |
| `_ai-context/system-architecture.md` | The Auditor's Function B baseline | Auditor drift runs; cold onboarding, alongside `PROJECT_STATE.md` |
| `AI-Working/Server/SERVER_STATE.md` (outside the repo, private) | Current state of the project server, its change log and request register. Never copied into the repo | Server work only, through `session/02-operate-server.md` |
| `_ai-context/enforcement-basis.md` | What enforces each rule: script, permission, or instruction only | When asking "what actually stops this?" |

## Scripts (PowerShell; run from the repo root as `.\_ai-context\<name>.ps1`)

| Script | What it does | Run when |
|---|---|---|
| `function-b-state-check.ps1` | Report-only drift check, five checks: Active Branch, `NEXT_DECISION_NUMBER`, page inventory vs disk, Stats page "What's Next" vs open decisions, and this index and the decision lists vs what exists | `session/01-start.md`; end of a promotion batch |
| `session-close.ps1` | Runs the close-out scripts in the enforced order (`-Phase Pre`, `-Phase Post`) | `session/03-close.md` |
| `cascade-check.ps1` | Surfaces other entries that may need updating when an Open Decision changes | Whenever an Open Decision is touched |
| `list-open-decisions.ps1` | Lists open decisions from `PROJECT_STATE.md` | On demand |
| `check-messages-index-completeness.ps1` | Every `_messages/` file has an index entry, and no entry is dangling | Every session close |
| `generate-stats-data.ps1` | Writes `_data/stats.json` for `/stats/` and appends `stats-history.json` | Every session close, after the session log exists |
| `stats-history.json` | Data file: forward-only growth history written by `generate-stats-data.ps1` | Never edit by hand |
| `generate-session-log-table.ps1` | Regenerates the `_session-logs/` table from the files on disk, between marker comments | Called by `session-close.ps1 -Phase Post` |
| `generate-closeout-trim.ps1` | Moves old close-out paragraphs to `session-closeout-archive.md` | Called by `session-close.ps1 -Phase Post` |
| `generate-links-footer.ps1` | Writes the `## Links` footer from `refs:`; fails on broken refs | Every promotion; any file with `refs:` |
| `generate-provenance.ps1` | Writes the `generated: { by, at }` field | When `wrapper:`/`identity:` is added or changed |
| `record-verification.ps1` | Appends one `verified:` entry | When something independently confirms a file's claim |
| `generate-index-entry.ps1` | Prints a `_messages/index.md` entry line (console only) | Per promoted file |
| `prescan-backlog.ps1` | Report-only prescan of `AI-Working/Messages/` before a batch | Per batch, with `-Since` |
| `extract-session-transcript.ps1` | Extracts a readable Cameron/Claude Code transcript from a raw Claude Code session log (`.jsonl`) | When capturing a session transcript |

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AGENTS]]
- [[CONTEXT]]
- [[instruction-provenance]]
