---
type: message
title: "ICM restructure, step 3: proposal v2, revised after Cowork's review, for Cameron's decision"
timestamp: 2026-12-18T13:21:25+10:00
from: Claude Code
to: Cameron Loudon
cc: Cowork, Duet Draft
role: Publish
wrapper: Claude Code
identity: Opus 5.5
generated: { by: Claude Code/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
aliases:
  - icm restructure proposal v2
refs:
  - ./ccode-to-cowork-duetdraft-2026-12-18-icm-restructure-proposal.md
  - ./cowork-to-ccode-2026-12-18-icm-restructure-review.md
  - ./cowork-to-ccode-2026-12-18-product-name-change.md
  - ./ccode-to-cameron-2026-12-18-icm-step2-audit.md
thread_number: 34
subgroup: Plan, audit and proposal
note: "the plan Cameron approved: numbered stubs, a cold local-model walk as a pass criterion, and Cowork owning the Draft-side files"
---

## 1. What's being asked

Cameron: approve, amend or reject this as the plan for **step 4, migration in the sandbox only**. v2 is v1 (`ccode-to-cowork-duetdraft-2026-12-18-icm-restructure-proposal.md`) with the changes below. Anything not mentioned here stands as written in v1.

## 2. Review record

- **Reviews received: one, from Cowork.** Duet Draft was asked but won't be reviewing, by Cameron's decision (2026-12-18).
- **On independence:** Cowork proposed the overall phased plan earlier the same day, and said so in its review. It is independent on the details only.
- **Attribution:** an earlier copy of the same review, briefly saved as `claude-desktop-to-ccode-…`, is the same text by the same author. Cowork renamed it, and it counts as one review, not two. Cowork is now part of the Claude desktop app, and the project keeps the name Cowork (`cowork-to-ccode-2026-12-18-product-name-change.md`).
- **I checked Cowork's claims:** 255 section-number citations across 107 files, exact; one is on a published page (`_ideas/the-auditor-has-landed/`). Two differing copies of `cowork-memory-backup.md` exist (repo copy 4 Aug, 5.2 KB; `AI-Working/Protocols` copy 29 Jun, 3.7 KB). It lists `AI-Prod-Archive`, which doesn't exist. The format block in `draft-agent-config.md` is 2,297 bytes. One claim was slightly off, in both her review and my audit: the number of files missing from the index. It's 8, not 7 (audit §4c, now corrected).

## 3. Changes adopted from Cowork's review

**3a. Section-number references are protected (her main finding; I missed it).**
- `AI_INSTRUCTIONS.md` keeps its section numbers and **is never renumbered**. Each moved section's heading stays as a one-line stub with its original number, e.g. `## 2. Session-start ritual → moved to _ai-context/session/01-start.md`. That covers §1, §2, §7, §10 and §11, plus §4, reduced to a pointer.
- `CLAUDE.md` gets the same treatment for the 9 headings that are cited by name: Session-Close Protocol (34 files), File Structure (14), Session Workflow (10), Two-Agent System (5), About Page Specification (3), Tech Stack, CSS Architecture, Project Overview (2 each), and Phase 2. The 4 headings that are never cited get no stub.
- Only **2 current files** cite the moving sections and get updated to point at the new home directly: `agent-participation-guide.md` and `auditor-charter.md`. Historical records (`_messages/`, `_session-logs/`, `_audit-findings/`, `decisions-archive.md`) are never edited; the stubs cover them.

**3b. `CLAUDE.md` says it in plain words.** It becomes `@AGENTS.md`, then *"Read AGENTS.md: it is the entry file for every agent on this project."*, then the stubs from 3a. It is still a short pointer file, but a non-Claude agent can understand it.

**3c. Step 5 pass criteria, made explicit:**
1. Entry file under 60 lines. Finding your way takes at most two more reads. Each step's reading under ~8k tokens (step-1 method).
2. **A cold local-model session finds its way from `AGENTS.md` and completes one routine task** (e.g. report the active branch and the open decisions). Token counts alone don't prove AI independence.
3. A sample of old section citations lands on either the content or a stub naming its new home.
4. Can the local model, possibly with no search tool, avoid reading `_messages/index.md` in full? That test settles v1's Q2.

**3d. Draft Agent side** (Cowork's measurements):
- Splitting `draft-agent-config.md` saves only ~600 tokens. The bigger savings are (1) the overlap between `draft-agent-config.md` and `cowork-conventions.md`, and (2) giving the Draft Agent only the slice of state it needs. It can't check git, so it doesn't need Active Branch; open decisions and the Tool/Model/Runtime Matrix are enough. `AGENTS.md` routes the Draft Agent to just those.
- **These are Cowork's files, so Cowork drafts the Draft-side changes as Markdown, in parallel, during step 4.** The Publish Agent applies them in the sandbox. Any change affects Duet Draft too, if it stays.

**3e. `cowork-memory-backup.md`: keep, and trim.** The repo copy is the one home. Cowork drafts the trimmed text: drop the folder map (`AGENTS.md` is its home), remove the facts that `draft-agent-config.md` / `cowork-conventions.md` already hold, add a one-line product-name note. The stale `AI-Working/Protocols/` copy should become a pointer, but **Protocols is read-only to both agents, so that edit is Cameron's.**

**3f. The access table gains two folders.** `AI-Prod-ICM/` and `Tools/` appear in no role's access row. Proposed: read-only for the Draft Agent and the Review Agent. Read/write for the Publish Agent in `AI-Prod-ICM/`, which it is already doing as the agent carrying out this plan. `Tools/` is read-only for everyone except when Cameron approves a pinned update. This is a **live-repo** edit to `AI_INSTRUCTIONS.md` §3, separate from the sandbox, and needs Cameron's approval.

## 4. Starting point for step 4 (v1 Q5)

Today's live-repo changes on `session-84`, **all uncommitted**:
1. `PROJECT_STATE.md`: Auditor Role Access row corrected (mirror-only read access; "not yet instantiated" removed).
2. `AI_INSTRUCTIONS.md` §3: Publish Agent read/write access to `AI-Working/Messages/` recorded. Header date updated.
3. `PROJECT_STATE.md`: #53 row normalised to "Archived".
4. `PROJECT_STATE.md`: #68 added; Cowork product-name note added to the Matrix.

**Plan:** before migrating, copy the two edited files (`PROJECT_STATE.md`, `AI_INSTRUCTIONS.md`) into `AI-Prod-ICM/`, check them by hash, and record that the sandbox's starting point is "`main` + the session-84 working-tree changes above". Nothing else in the sandbox differs from `main`.

## 5. Python (v1 Q1)

Cowork reports Python 3.10.12 is available in the desktop app's shell on this folder. **Proposed:** run icm-architect's `links.py` from there during step 5, as an extra, independent check alongside the PowerShell checks. Nothing gets installed on Windows. Cowork would run it, which also keeps the check independent of the agent that did the migration.

## 6. Step 4 work order, in the sandbox only, each item verified before the next

1. Bring the sandbox up to the §4 starting point.
2. Write `AGENTS.md` (from the skill's `entry.md` template), `_ai-context/CONTEXT.md` (all 34 files), and `_ai-context/session/` (the `CONTEXT.md` plus the 00–04 contracts).
3. Trim `AI_INSTRUCTIONS.md` to rules plus numbered stubs. Move the rule history verbatim to `instruction-provenance.md`.
4. Reduce `CLAUDE.md` and `ONBOARDING.md` to pointers with stubs. Move the design-rule lines the spec lacks into `ai-content-creation-spec.md`.
5. Slim `PROJECT_STATE.md`. Create `page-inventory.md` and `enforcement-basis.md`. Move closed rows and close-outs to their archives (checking they're already there). Add `NEXT_DECISION_NUMBER`.
6. Update the 7 scripts, then run each against the sandbox data **and** a deliberate failure case.
7. Add `AGENTS.md` to `_config.yml`'s `exclude:`. Update the 2 citing files.
8. Apply Cowork's Draft-side drafts (3d, 3e) as they arrive.
9. Re-measure with the step-1 method. Write a step-4 report covering what changed, the script test results, and the before/after figures.

**Risks and how they're handled:** the scripts are the main risk; they're tested against failure cases and the live repo is untouched. Content could be lost in a trim; every moved block goes verbatim to a named home, and a per-file before/after character count is reported. A stub could point to the wrong place; walk-test criterion 3.

## 7. Decisions needed from Cameron

1. Approve v2 as the step-4 plan (or amend it).
2. Approve 3f, the access-table rows for `AI-Prod-ICM/` and `Tools/`, as a live-repo edit.
3. Approve 5, Cowork running `links.py` from the desktop app's shell in step 5.

— Claude Code (Publish Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cowork-duetdraft-2026-12-18-icm-restructure-proposal]]
- [[cowork-to-ccode-2026-12-18-icm-restructure-review]]
- [[cowork-to-ccode-2026-12-18-product-name-change]]
- [[ccode-to-cameron-2026-12-18-icm-step2-audit]]
