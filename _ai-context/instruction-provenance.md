---
type: reference
title: "Instruction Provenance — Rules Traced Back to the Records That Justified Them"
aliases:
  - provenance sidecar
  - instruction provenance
  - record-to-instruction traceability, reverse direction
refs:
  - ../AI_INSTRUCTIONS.md
  - ../PROJECT_STATE.md
---

**Last updated:** 2026-12-18 (ICM restructure, Open Decision #68)
**Status:** First version — two worked examples, not an exhaustive clause-by-clause audit of every instruction file. Mapping the rest is future, incremental work, applied on next-touch, same discipline as the rest of `_ai-context/` (`PROJECT_STATE.md` Open Decision #49).
**Purpose:** The `refs:`-to-instruction demo (`_messages/ccode-to-cowork-2026-07-10-refs-to-instruction-demo.md`) proved a record can point *at* an instruction clause. This file is the other direction: an instruction clause pointing *back* at the record that justified it, so an Auditor — or anyone — can check "is this rule still justified, and by what evidence?" by following a link instead of taking the rule on faith or hunting through session history.

---

## Entry 1 — `AI_INSTRUCTIONS.md` §6, the Phase 2 merge-time state correction rule

**The clause:** "When Cameron confirms a merge... correct `PROJECT_STATE.md`'s Active Branch section immediately, as the first action of a newly-opened branch... do not wait for the next session's start-of-session verification to catch the staleness."

**Justifying record:** Open Decisions #19 and #21 (`PROJECT_STATE.md`) — the branch-staleness bug that recurred three times before the fix moved from "reactive, catches it if a session happens to start" to "anchored to the merge event itself." Full recurrence history: sessions 8–10.

**A distinction worth stating plainly, not leaving implicit:** this clause already carries its own informal citation in its own prose — "relying on it alone is what let the same staleness bug recur (see `PROJECT_STATE.md` Open Decisions #19 and #21)." This entry doesn't originate that traceability; it formalizes something partially already there — turning a prose aside into a structured, `refs:`-checkable pointer an Auditor's Function B can verify mechanically rather than parse from sentence structure. Caught by Cowork's review before this file existed, not something I noticed independently.

## Entry 2 — `AI_INSTRUCTIONS.md` §5, the attribution-is-non-negotiable clause

**The clause:** "**Attribution is non-negotiable.** Do not publish content without a collaboration note. Do not end a session without writing a session log if content was published or the repo was changed."

**Justifying record:** Open Decision #36 — the published `_ideas/four-agent-collaboration-test/` page's diagnosis was found wrong during the 2026-07-10 curated-slice review, using Cowork's full 137-turn transcript as the raw evidence. A published claim that turned out inaccurate is exactly the failure mode this clause exists to prevent — a reader relying on the page's stated diagnosis had no way to know it didn't match what the transcript actually showed, until someone happened to reread the right raw record.

**Unlike Entry 1, a clean zero-to-one case:** §5 carried no inline citation of any kind before this file — the traceability here didn't exist in any form until now, not even informally in prose. Worth keeping this contrast visible rather than letting both entries read as the same kind of gap closed the same way.


---

## Entries added 2026-12-18 — ICM restructure (Open Decision #68)

The restructure moved procedures out of `AI_INSTRUCTIONS.md`, `CLAUDE.md` and `ONBOARDING.md` into `AGENTS.md` and `_ai-context/session/`, and stripped rule history from the rules. Every history sentence removed is kept below, **verbatim**, under the clause it came from. The full pre-restructure files are in git at commit `7f0225a`, plus the uncommitted session-84 edits to `AI_INSTRUCTIONS.md` and `PROJECT_STATE.md` of 2026-12-18.

### Publish side

## Entry — `AI_INSTRUCTIONS.md` §2 (now `session/01-start.md`), Active Branch check

**History removed, verbatim:** "This exact gap — a branch merges, nothing updates the file, the next session inherits stale state — has recurred multiple times on this project; treat the check as mandatory, not optional." (The rule "treat the check as mandatory, not optional" stays in the contract.)

**Also removed, verbatim (the Draft Agent's reason, now stated in its own section):** "(§3's role table gives the Draft Agent "No access: repo, GitHub" — it has no way to run this check; see its alternative below)"

## Entry — `AI_INSTRUCTIONS.md` §3, "Moves" in the Draft Agent row

**History removed, verbatim:** "Added 2026-07-27 after a real incident where reading "move" as "write to destination" only, with no removal step, left a file sitting in both `AI-Working/Ready/` and `AI-Working/Completed/` at once; see `PROJECT_STATE.md` Open Decision #60."

## Entry — `AI_INSTRUCTIONS.md` §3, Publish Agent access to `AI-Working/Messages/`

**History removed, verbatim:** "(inter-agent correspondence; pre-approved in `.claude/settings.json`, and added here 2026-12-18 after an audit found it recorded only in `PROJECT_STATE.md`'s Role Access)"

## Entry — `AI_INSTRUCTIONS.md` §3, "Current tools filling these roles"

**Removed as a duplicate** (the Tool/Model/Runtime Matrix in `PROJECT_STATE.md` is the one home). Verbatim, its four list items joined with " / ": "Draft Agent: Cowork (Claude, Anthropic) / Publish Agent: Claude Code (Claude, Anthropic) / Review Agent: External AI (rotating; most recently DeepSeek) / Auditor: charter ratified, candidate platform AnythingLLM/DeepSeek — first genuine Function A run 2026-07-19, see `PROJECT_STATE.md` Capability Baseline"

## Entry — `AI_INSTRUCTIONS.md` §6 (now `session/04-sync.md`), merge-time state correction

Complements Entry 1. **History removed, verbatim:** "relying on it alone is what let the same staleness bug recur (see `PROJECT_STATE.md` Open Decisions #19 and #21)." From `CLAUDE.md`'s Phase 2, verbatim: "Relying on it alone is what let the Active Branch staleness bug (Open Decision #19) recur."

## Entry — `CLAUDE.md` Phase 2 (now `session/04-sync.md`), PowerShell not Bash for robocopy

**History removed, verbatim:** "This is not hypothetical: the first-ever Phase 2 run hit exactly this failure and had to be redone in PowerShell (`_session-logs/session-2026-06-29-001.md`, Thread 6)."

## Entry — `AI_INSTRUCTIONS.md` §8, citation on correction

**History removed, verbatim:** "Same standard already applied to mechanical transcripts (provenance stamping, `_ai-context/messages-promotion-procedure.md` §4) and to the Auditor's own findings (`_ai-context/auditor-charter.md` §4, "evidence or silence") — extended here to `PROJECT_STATE.md` self-corrections specifically, since this file's own accuracy is exactly what the rest of the project trusts without re-checking. Role-generic: applies to whichever tool holds the Publish Agent role, not tied to any one tool's convention file. Added 2026-07-17, Open Decision #54."

## Entry — `AI_INSTRUCTIONS.md` §8, evidence or silence, generalized

**History removed, verbatim:** "This is the Auditor's own standard (`_ai-context/auditor-kickoff-prompt.md`, the kickoff text's self-check pass), extended to the Publish Agent's every-session output rather than a role that only ever produces a report. Added 2026-07-31, Open Decision #63, following the Stats-page regeneration gap (#62) and a direct comparison of the Auditor's own hardening history against the Publish Agent's own instructions."

## Entry — `AI_INSTRUCTIONS.md` §10 (now `session/00-new-tool-check.md`), capability self-check

**History removed, verbatim (auto-injection):** "This exists because the gap is real, not hypothetical: found live 2026-08-16 on two unrelated platforms in the same session — Cowork's `project_instructions` block was pointed at a bare folder label rather than any actual instruction, and DeepSeek Harness's loader defaulted to candidate filenames (`AGENTS.md`, `CLAUDE.md`) that didn't include `AI_INSTRUCTIONS.md` at all. Both tools had a working injection mechanism; neither had it aimed correctly, and neither could fix it themselves — the config in both cases lives outside the tool's own file access, so execution of the actual fix is Cameron's, with the tool's role limited to documenting the need and verifying the result afterward." (The last clause stays in the contract, as a rule.)

**History removed, verbatim (closing paragraph):** "Added 2026-07-12, Open Decision #53, following the same role-generic reasoning as §2's instruction-sync check (Open Decision #28). Disclosure, failure-narration, and per-tool memory/permission verification added 2026-07-31, Open Decision #63 — a direct comparison of the precision built into the Auditor's kickoff prompt (`_ai-context/auditor-kickoff-prompt.md`) against the Publish Agent's own instructions, prompted by the Stats-page regeneration gap (#62) and Cameron's stated aim of giving a genuinely different Publish Agent tool the best possible chance of succeeding on a first cold attempt, not repeating this project's own multi-month trial-and-error. Session-start auto-injection check added 2026-08-16, instruction-set-redesign discussion with DeepSeek Harness and Cowork (`AI-Working/Messages/`)."

**One deliberate change to the rule, 2026-12-18:** the auto-injection check now accepts `AGENTS.md` as the correct target, as well as `AI_INSTRUCTIONS.md`. That is the point of the restructure: DeepSeek Harness's loader already looks for `AGENTS.md`.

## Entry — `AI_INSTRUCTIONS.md` §11 and `CLAUDE.md` Session-Close Protocol (now `session/03-close.md`)

The two files held two copies of the same procedure; `03-close.md` is now the only one. **History removed, verbatim:**

- `CLAUDE.md`, protocol intro: "This replaces the previous "at the end of every session that changes the repo" trigger, which had no external forcing mechanism and let the checklist below get silently skipped under back-to-back-session pressure (see `PROJECT_STATE.md` Open Decision #52)."
- `CLAUDE.md`, cascade-check step: "the exact reason it's wired into this checklist rather than left as a standalone tool (Open Decision #54)"
- `CLAUDE.md`, messages-index step: "cheap enough (filename-only comparison, no message-file content read) that Cameron's own direction was to run it unconditionally rather than gate it behind whether `_messages/` happened to change this session (Open Decision #61)"
- `CLAUDE.md`, stats step: "This step originally sat under step 2, before the session log was written — the ordering bug this note exists to prevent. The script's own `.NOTES` said "run at session-close" from the day it was built, but nothing outside its own comments enforced that until Open Decision #62 (found 2026-07-31, Cowork's session-70 report); the ordering error itself was caught the same day it was introduced, by applying the same claim-verification discipline step 7 below now requires of every session, not just this one"
- `CLAUDE.md`, self-check step: "This is not a new standard invented for the Publish Agent — it is the same pre-save self-check discipline the Draft Agent already carries under `draft-agent-config.md`, applied symmetrically rather than left asymmetric" (Open Decision #63)
- `AI_INSTRUCTIONS.md` §11, step 4: "(Corrected 2026-07-24: this step previously cited "§5 above" for the checklist — §5 is the RCT framework section, not a session-close checklist, and the cascade-check requirement was missing entirely. Found as Function A's Finding 6, independently confirmed against this file and `CLAUDE.md` directly during the 2026-07-19 run's write-up — Open Decision #28's predicted highest-risk drift, materialized for real. Reordered and extended 2026-07-31, Open Decisions #62/#63.)" — the drift this entry records is the reason the procedure now has one home.
- `AI_INSTRUCTIONS.md` §11, closing paragraphs: "This closes a specific failure mode: the session-close checklist had no external trigger of its own and could be silently dropped under back-to-back-session pressure (`PROJECT_STATE.md` Open Decision #52). Tying it to a message Cameron must acknowledge — rather than to the Publish Agent's own sense of "the session is over" — makes the checklist part of an action that already reliably happens, instead of a separate step that can quietly not happen. It also lands the session log in the *same* PR as the work it describes, closing the "one PR behind" gap of the earlier Phase-2-triggered proposal." and "Scoped to the Publish Agent specifically, not both roles — this handshake is about the moment before a PR is created, which has no direct Draft Agent equivalent. Ratified 2026-07-13 with Cowork's independent review (`AI-Working/Messages/cowork-to-ccode-2026-07-13-session-close-handshake-response.md`); she is separately adding her own read-only, mechanically-triggered check to `cowork-conventions.md`/`draft-agent-config.md` as a genuinely independent second observer, not a copy of this mechanism."

## Entry — `CLAUDE.md` Two-Agent System, content/HTML boundary

**History removed, verbatim:** "Adopted 2026-07-03; see `_session-logs/session-2026-07-03-001.md`."

## Entry — `CLAUDE.md` File Structure and About Page Specification

**History removed, verbatim (File Structure):** "Quick orientation only — corrected 2026-07-26 after a cold walk found this list still described a pre-root-separation layout (missing several directories, and describing `now.html` as living at root when it moved into `_now/` in session-21). `PROJECT_STATE.md`'s Page Inventory is the authoritative, current source; this list is not guaranteed to stay exhaustive as new collections or pages are added." The list itself was dropped: `_ai-context/page-inventory.md` is its home.

**History removed, verbatim (About Page Specification):** "Career chronology and voice-and-tone direction for these pages live in `_ai-context/work-history-reference.md`, not here — moved 2026-08-16 during the instruction-set-redesign portability audit. This is Cameron's own biographical content, not Claude-Code-specific operational scaffolding, so it belongs in the tool-agnostic reference layer any Publish Agent tool can reach, not in this file."

### Draft side (written by Cowork, applied by Claude Code)

## Entry — `draft-agent-config.md`, "Sign Messages\ files as any agent other than your own tool"

**The clause, as it stood before 2026-12-18:** "Sign Messages\ files as "Cowork"" (in "What the Draft Agent never does").

**Why it existed:** written when AnythingLLM held the Draft Agent role, to stop a second tool from posing as Cowork (Claude Code's reading, `AI-Working/Messages/ccode-to-cowork-2026-12-18-draft-side-plan-review.md`, Q4). Read literally, it later contradicted Cowork holding the role itself. Reworded 2026-12-18, at Cameron's decision, to keep the purpose without the stale wording; still relevant now that Duet Draft is under test as a second Draft Agent.

## Entry — AnythingLLM-era conventions removed from the Draft Agent files

Removed 2026-12-18 at Cameron's decision. AnythingLLM no longer holds the Draft role (Tool/Model/Runtime Matrix: "Tested 2026-07-03"). Verbatim text:

- `draft-agent-config.md`, publishing process step 12: "Write a handoff message to `C:\Users\camer\Documents\AI\AI-Working\Messages\` — filename: allm-to-[agent]-[date]-[topic].md"
- `draft-agent-config.md`, file system rules: "Agent short names: cowork, ccode, opencode, allm" (now: `cowork`, `ccode`, `duetdraft`, `deepseek-harness`, `opencode`)
- `cowork-conventions.md`, file workflow: "**Path note:** AnythingLLM's root is `AI-Working\` — when addressing it, use paths relative to that root (e.g. `Messages\filename.md`, not `AI-Working\Messages\filename.md`). All other agents use absolute paths."
- `draft-agent-config.md`, "What "move" means": "If your tools have no native move/rename operation (yours don't — Write and a sandboxed Bash only), perform this as two explicit steps…" The parenthetical described an earlier tool's environment and is no longer true of Cowork, whose shell can rename files. The rule stays, without it.

## Entry — `draft-agent-config.md`, "Session start" (single home)

**History removed from the clause, verbatim:** "This is the one active session-start check; a separate memory-recall checklist (`Protocols/session-start-verify.md`) was retired on 2026-07-05 because its checks were already permanently covered by this file's own content."

**2026-12-18 change:** the check now lives only in `draft-agent-config.md`. `Prompts/prompt-cowork-session-start-check.md` became a trigger that points here, and `session/01-start.md` routes the Draft Agent here, so the procedure has one home (Claude Code's review, `ccode-to-cowork-2026-12-18-draft-side-plan-review.md` §3). The check stopped asking for the active branch and the next session log ID, which the Draft Agent cannot verify (v2 §3d).

## Entry — `draft-agent-config.md`, "Check-and-balance and consensus"

**History removed from the clause, verbatim (from `cowork-conventions.md`):** "Established after the Mermaid lightbox implementation (2026-06-11) where both agents reached identical diagnoses independently — Claude Code's review then identified three additional issues."

## Entry — `cowork-conventions.md`, shell reliability caveat

**History removed from the clause, verbatim:** "This is a standing caveat, not something to re-derive each time it bites. Added 2026-07-17, Open Decision #43, at Claude Code's request (`AI-Working/Messages/ccode-to-cowork-2026-07-17-bash-sandbox-caveat-request.md`) — Claude Code doesn't have write access to `AI-Working/Protocols/`."

## Entry — `cowork-conventions.md`, shell reliability caveat: removed 2026-12-18

Removed at Cameron's decision after two independent counts agreed on the full set: Cowork's shell and a different tool used by Claude Code both found 578 of 638 `_messages/*.md` files carrying a `## Links` footer, and three files copied out by a separate route matched the shell exactly (`AI-Working/Messages/ccode-to-cowork-2026-12-18-icm-draft-side-handoff-review.md`). The caveat described the old Cowork sandbox, before Cowork became part of the Claude desktop app. Verbatim text removed:

"The bash sandbox is unreliable in two specific, confirmed cases — not theoretical, not a one-off:

- **Reading `_messages/` immediately after a merge.** The 36-file link-convention check returned 29 false-missing footers and one false byte-truncation; every one was refuted by a direct `Read` on the same file. Root cause unconfirmed, but the pattern is real and has recurred.
- **Reading your own live session's JSONL, mid-session.** A self-capture attempt found the bash-mounted view lagging real time by roughly two hours, silently missing the session's second half.

Prefer direct `Read` calls over the bash sandbox for `_messages/` right after a merge, and for your own in-progress session JSONL."

Not re-tested: the second case (reading a live session's own JSONL). If a future tool shows lag of that kind, this entry is where the earlier evidence lives.

---

## Entries added 2026-12-31 — server work (Open Decision #69)

## Entry — `AI_INSTRUCTIONS.md` §6, credentials

**The clause:** "Before generating a key, password or token that grants ongoing access to anything, tell Cameron what it grants, where every copy will live, whether Cameron holds a durable copy, and how it is revoked."

**Justifying record:** in August 2026 Claude Code generated an identity key for its own use on the server without a custody decision, while two credentials created the same day had one. The key no longer has any access. Recorded in the private server record's credential inventory.

## Entry — `session/02-operate-server.md`, and the server entries in `AI_INSTRUCTIONS.md` §3

**Justifying record:** Cameron made Claude Code the manager of the whole server on 2026-12-22, but only a private file said so. A review Cameron asked for on 2026-12-31 found no mention of the server in any agent-facing file, so a cold agent could not have found it. Cameron decided the same day that whichever tool fills the Publish role manages the server, with a permission gate for a tool new to the role; the gate answers Cowork's concern that server access should not pass silently to a new tool.

---

## Entries added 2026-12-31 — short paths and the link checker

## Entry — `session/02-draft-content.md`, short `_ai-context/` paths

**The clause:** "**Paths:** paths starting `_ai-context/` are inside `C:\Users\camer\Documents\AI\AI-Prod\`. Expand them to the full path whenever you read a file." Three lines of that file that held full paths now use the short form.

**Why the full paths existed:** Claude Code asked for them on 2026-12-18, after a past model invented a folder name.

**Why they changed:** Cameron asked on 2026-12-20 for ICM's link checker, `links.py`, to work unmodified. Testing showed that a full path always points at `AI-Prod`, whichever copy is being checked, so it hid missing files. The local model had also opened the templates by short path in both Draft tests. The full mirror path is still stated once in the file, for a tool working from another folder. Applied 2026-12-31 (PR #113).

**Records:** `_messages/cowork-to-ccode-2026-12-20-links-py-short-paths-discussion.md`, `_messages/ccode-to-cowork-2026-12-20-links-py-short-paths-agreed.md`.

## Entry — `session/03-close.md`, the `links.py` step

**Justifying record:** agreed by both agents and approved by Cameron on 2026-12-20 (same two messages). It was left out of the 2026-12-31 server batch by mistake, and added later the same day in session-89.

---

## Entry — `enforcement-basis.md`, Role Access table removed 2026-12-31

**Why:** it was a second copy of `AI_INSTRUCTIONS.md` §3 and had drifted: it lacked the server access rules added the same day under Open Decision #69. Found during the #66 revisit; Cameron approved replacing it with a pointer. The table as it stood, verbatim:

| Role | Access |
|---|---|
| Draft Agent | Read/write: `C:\Users\camer\Documents\AI\AI-Working\`; Read-only: AI-Prod, `AI-Prod-ICM\`, `Tools\` (added 2026-12-18, #68); No access: repo, GitHub |
| Publish Agent | Read/write: repo; Read-only: AI-Working/Ready/; Write: AI-Working/Messages/ (per `.claude/settings.json`, previously omitted here); Read/write: `AI-Prod-ICM\`; Read-only: `Tools\` except Cameron-approved pinned updates (both added 2026-12-18, #68); Write: AI-Prod (sync only, post-merge); No access: AI-Working/Drafts/, AI-Working/Completed/ |
| Review Agent | Read: documents provided by Cameron; if given file access, read-only on `AI-Prod-ICM\` and `Tools\` (added 2026-12-18, #68) |
| Auditor *(charter ratified 2026-07-11; first genuine run 2026-07-19, see the Tool / Model / Runtime Matrix below)* | Read: AI-Prod mirror only, any document Cameron provides — **not** the live repo (`auditor-charter.md` §5). **Corrected 2026-12-18 (session-84):** this row still said "Read: repo (read-only)" and "not yet instantiated". The 2026-07-26 correction (Function A Finding 1) fixed `auditor-charter.md` §5 and `AI_INSTRUCTIONS.md` §3 but missed this row. Found by the ICM step-2 audit (`AI-Working/Messages/ccode-to-cameron-2026-12-18-icm-step2-audit.md` §4b). Write: its own `type: audit-finding` files, to its own designated workspace only (e.g. `AI-Auditor`) — never to `AI-Working`; `AI-Working/Audit/` populated only via Cameron's manual relay after his approval, promoted verbatim by the Publish Agent into git-tracked `_audit-findings/` from there; Never: repo writes, all of `AI-Working`, instruction files, GitHub. Write-access model tightened 2026-07-12 (Open Decision #53), superseding the 2026-07-11 path-scoped `AI-Working/Audit/` grant. Full charter: `_ai-context/auditor-charter.md`, ratified 2026-07-11 (session-29) | 

---

## Appendix — Instruction File Index as of 2026-12-18

Moved verbatim from `PROJECT_STATE.md` when `_ai-context/CONTEXT.md` replaced it. The "Notes" column is the history of each file; it is no longer maintained here. Kept for the record.

| File | Role | Notes |
|---|---|---|
| File | Role | Notes |
|---|---|---|
| `ONBOARDING.md` | Entry point for any new AI | Read first, once per onboarding |
| `AI_INSTRUCTIONS.md` | Canonical AI-agnostic rules | Authoritative on intent; read if AI_INSTRUCTIONS.md and CLAUDE.md conflict, this wins |
| `CLAUDE.md` | Claude Code specific | Auto-loads for Claude Code; consistent with AI_INSTRUCTIONS.md as of 2026-08-04 — both files last jointly edited in commit `b95c501` (2026-07-31, Open Decision #63); direct side-by-side comparison during a routine config/startup-file review (2026-08-04) found no rule-level conflict, only this stub's own timestamp had gone stale |
| `_ai-context/rct-session-primer.md` | RCT framework, collab-note and session log formats | Read before any publishing task |
| `_ai-context/rct-validation-checklist.md` | Pre-publish checklist | Run before every commit that adds or changes published content |
| `_ai-context/single-ai-workflow.md` | Single-tool workflow | Read if one AI is handling both Draft and Publish roles |
| `_ai-context/ai-content-creation-spec.md` | Full technical and design specification for content creation | Read before drafting new content; covers frontmatter, CSS, collab-note format, tag taxonomy |
| `_ai-context/draft-agent-config.md` | **Derivative of `AI_INSTRUCTIONS.md` for the Draft Agent** (the role-specific equivalent of `CLAUDE.md` for the Publish Agent — compare this against `AI_INSTRUCTIONS.md` per §2 step 5's sync check, added 2026-07-26 after a cold walk found neither this file nor the row below ever used the word "derivative"). Draft Agent's operational rulebook — output format, required fields, self-check, check-and-balance workflow, session-start check, PowerShell prompt convention | The Draft Agent (currently Cowork) | Before any draft is written | Moved here 2026-07-05 (session-13) from `AI-Working/Protocols/`, an agreed-but-unexecuted intention since 2026-07-03. Two sections added on commit (check-and-balance, PowerShell convention) that were missing from the working copy — Findings #14/#15 from Cowork's 2026-06-29 self-audit. "Session start" section added 2026-07-05 (session-23), mirrored from Cowork's working copy — Open Decision #32. Tool-name corrected from "currently AnythingLLM" to "currently Cowork" 2026-07-12 — stale since Cowork became the live Draft Agent tool; caught during Open Decision #28's revived instruction-sync-check discussion, the same drift class this fix is meant to catch |
| `AI-Working/Protocols/cowork-conventions.md` | **Second derivative of `AI_INSTRUCTIONS.md` for the Draft Agent** — the Draft Agent has two derivative files, not one; compare both against `AI_INSTRUCTIONS.md` per §2 step 5. Draft Agent's companion conventions document — per its own header, "Companion to: `AI_INSTRUCTIONS.md`" and "For: Any AI operating as Draft Agent," not Claude-specific | The Draft Agent (currently Cowork) | Read at Draft Agent session start | Added to this index 2026-07-12 — previously missing entirely, surfaced by Cowork during Open Decision #28's revived instruction-sync-check discussion. Path confirmed by Cowork directly from the file, not assumed — matches the analogy originally guessed from `draft-agent-config.md`'s working copy |
| `_ai-context/cowork-memory-backup.md` | Plain-language export of Cowork's memory context, for portability to a replacement Draft Agent | Any AI taking over the Draft Agent role, cold-start | Once, at onboarding | Committed 2026-07-05 (session-13), refreshed by Cowork first — removed all dated "current state" content (had gone stale twice) in favour of pointers to `PROJECT_STATE.md` and `_session-logs/`. First instance of the Phase-2-triggered maintenance pattern; resolves Open Decision #14 |
| `_ai-context/auditor-charter.md` | The Auditor role's complete standing brief — cold-context, self-contained per its own design principle (§4) | Any instance instantiating the Auditor role | Before its first run | Ratified 2026-07-11 (session-29) from Fable 5's v0.1 discussion draft, following independent review by Cowork and Claude Code. Audit-finding home (staging + durable location) decided same day, addendum in the file's own Ratification Record. §6's write-location text corrected 2026-07-24 — it still said findings get written to `AI-Working/Audit/`, contradicting §5's own 2026-07-12 amendment; caught during the 2026-07-19 Function A run's independent write-up |
| `_ai-context/auditor-kickoff-prompt.md` | The literal kickoff text for instantiating Function A — separate from the charter itself, same reasoning as the isolation safeguard's own file | Whoever instantiates a Function A run | Immediately before pasting the charter to a fresh instance | Built 2026-07-24 from the 2026-07-19 run's own process-integrity gaps: verified step-zero tool-list disclosure, tool-call narration including denials, and evidence-or-silence extended to any claim, not only findings — each addition cited to the exact evidence that motivated it |
| `_ai-context/generate-links-footer.ps1` | Generator for the link/wikilink convention — reads a promoted file's `refs:` frontmatter, emits/refreshes a marked `## Links` footer of `[[wikilinks]]`, validates every ref resolves, fails loudly on broken refs | Publish Agent, at every future `_messages/`/`_audit-findings/` promotion, not just this one-time pass | Whenever a file with `refs:` is promoted into a bundle using this convention | Built and first run 2026-07-11 (session-30), Open Decision #42 |
| `_ai-context/function-b-state-check.ps1` | Function B (drift detection), first script — mechanical, structural-only drift check: `PROJECT_STATE.md`'s Active Branch claim, session-log enumerated list, and Page Inventory tables (six sections) against actual repo state. Report-only, changes nothing; exit codes 0/1/2 (clean / script error / findings present) | Publish Agent, manual invocation, likely folded into the session-start branch-verification step | Whenever a mechanical drift check against `PROJECT_STATE.md` is wanted | Built session-56, ratified and committed session-57 (2026-07-27) after two independent reviews (Cowork) and two cold reads (the Auditor, AnythingLLM/DeepSeek; Fable 5, fresh session) — the first Function B script, setting the review-then-lock precedent every later revision follows. Open Decision #59, full history in `_ai-context/decisions-archive.md` |
| `_ai-context/messages-promotion-procedure.md` | Consolidates the four conventions established across Open Decisions #34/#42/#44/#45 (frontmatter fields, generated Links footer, provenance stamping, action-digest capture) into one canonical procedure — previously scattered across four separate Open Decision entries with nothing written down as a single reference | Publish Agent, at every future `_messages/`/`_audit-findings/` promotion | Before promoting anything | Written 2026-07-11 (session-31), closing a loose end explicitly flagged open in #42/#44/#45 |
| `_ai-context/backlog-promotion-workflow.md` | The session-level companion to `messages-promotion-procedure.md` — how a batch actually gets selected (finding what's left, picking a boundary), scoped (propose before executing), verified (full content read, not just source-frontmatter trust), recorded (`_messages/index.md`, `PROJECT_STATE.md`), and closed out (`function-b-state-check.ps1`), plus Cowork spot-check cadence. The session-by-session cadence question `messages-promotion-procedure.md` §1 names as genuinely open | Publish Agent, before starting any future backlog-promotion batch | Before selecting/scoping a batch, not just before promoting one file | Written 2026-07-29 (session-64) at Cameron's direct request, once the historical backlog (2026-06-26 through 2026-07-28) was fully promoted — the workflow itself had only existed as unwritten session practice until then |
| `_ai-context/outside-conversation-capture-convention.md` | The Class 3 (outside-platform) capture convention — two-channel split, custody fields, retrospective collaboration note, capture prompt v0.2, naming, rescue/promotion decoupling | Cameron, when capturing pre-founding material; Publish Agent, at promotion time | Before capturing or promoting any outside-platform conversation | Ratified 2026-07-11 (session-32), Open Decision #48. Formal proposal and Cowork's independent review in `AI-Working/Messages/`; scope decision (pre-founding material included) is Cameron's, recorded in the file's own §1 |
| `_ai-context/system-architecture.md` | The Auditor's Function B baseline (charter §7) — full rewrite of the 2026-07-05 architecture reference, single-sourced against `PROJECT_STATE.md` rather than duplicating anything that changes often | Auditor, every drift-detection run; any AI onboarding cold | Read alongside `PROJECT_STATE.md`, not instead of it | Written 2026-07-11 (session-32), Open Decision #49. First `_ai-context/` file piloting OKF frontmatter (`type: reference`) |
| `_ai-context/decisions-archive.md` | Full resolution narrative for every resolved `PROJECT_STATE.md` Open Decision, moved out verbatim once resolved — not mandatory session-start reading, only read when a stub or a "#N" citation points here | Anyone tracing the full history behind a resolved decision cited elsewhere | On demand, via the stub/citation that points here — not by default | Built 2026-07-13 (session-39), token-burn fix (Open Decisions #34/#35 territory). File-level OKF frontmatter only, no per-entry frontmatter or fragment-anchored wikilinks — confirmed zero historical demand for individually-addressable decisions (211 plain-text "#N" citations across the Messages corpus, zero wikilinks, ever). Full propose→review→consensus chain in `AI-Working/Messages/` |
| `_ai-context/session-closeout-archive.md` | Full close-out narrative for every entry that used to sit under `PROJECT_STATE.md`'s "Next Session Log ID" heading once it's no longer the current entry, moved out verbatim — not mandatory session-start reading, only read when tracing a specific past session's close-out text. Same pattern as `decisions-archive.md`, applied to a different growing section | Anyone tracing what a specific archived session's close-out actually said | On demand — not by default | Built 2026-07-29, same token-cost reasoning as `decisions-archive.md`, following a general configuration/startup-file review (not tied to a numbered Open Decision). Trimmed session-43 through session-62's close-out paragraphs plus four older handshake-history narrative entries out of `PROJECT_STATE.md`; the mechanically-checked session-log enumerated list stayed in `PROJECT_STATE.md` since `_ai-context/function-b-state-check.ps1`'s Check 2 reads it directly from that file |
| `_ai-context/instruction-provenance.md` | The provenance sidecar (charter §10, mission 3) — maps instruction clauses back to the records that justified them, the reverse direction of the `refs:`-to-instruction demo | Auditor; anyone checking whether a rule is still justified and by what evidence | As entries accumulate — currently two worked examples, not exhaustive | Written 2026-07-11 (session-33), Open Decision #51, full consensus with Cowork |
| `_ai-context/attribution-schema.md` | Canonical definition of `role:`/`wrapper:`/`identity:` (Open Decision #58) and OKF-native `generated.by:`, how each applies across `_messages/`, `_audit-findings/`, `_ai-context/`, and the published Collaboration Note format — consolidating a conversation previously scattered across #58's own prose and a dozen message threads | Publish Agent, at every future promotion or `_ai-context/` edit; Draft Agent, when authoring new `_messages/` content | Before adding `role:`/`wrapper:`/`identity:` to any new or substantively-edited file | Written 2026-07-28 (session-58), forward-only per Cameron's direction — no retroactive sweep of existing content in any surface |
| `_ai-context/generate-provenance.ps1` | Generator for `generated:` — reads a file's `wrapper:`/`identity:` frontmatter, emits/refreshes a marked, nested `generated: { by, at }` field (`by`: `human:<id>` for `wrapper: Person`, `<wrapper>/<identity>` otherwise; `at`: the file's own last-commit author date via `git log`), fails loudly if only one of `wrapper:`/`identity:` is present or if the file has no commit yet | Publish Agent, at every future `_messages/`/`_audit-findings/`/`_ai-context/` file that carries `wrapper:`/`identity:` | Whenever `wrapper:`/`identity:` is added or changed | Built 2026-07-28 (session-58), Open Decision #58. **Corrected 2026-07-28 (session-59):** the original build emitted a flat `generated.by:` string; direct verification against the real spec (raw `curl`, bypassing `WebFetch`'s summarizing model after Cowork's independent check first disagreed, then a cache-buster resolved the disagreement in the original finding's favor) found the real shape is a nested `generated: { by, at }` mapping. Rebuilt accordingly, `at:` git-log-sourced, migrates any file still carrying the old flat key automatically. Commit→run→`git commit --amend --no-edit` workflow verified empirically first (author date untouched by amend, only committer date advances) |
| `_ai-context/record-verification.ps1` | Append-only generator for `verified:` — OKF's real trust-tier list (`_ai-context/attribution-schema.md` §3a). Appends one `{ by, at }` entry per invocation (`-Wrapper`/`-Identity` or `-Process <id>` for the actor, `-At` defaulting to the system clock); never regenerates the whole field, unlike every other script in this family. Exact-duplicate entries skipped; a matching `by` with a different `at` always appended as a genuine re-confirmation; fails loudly and leaves the file untouched if the existing `verified:` shape isn't one the script recognizes | Publish Agent, or any future automated checker (`function-b-state-check.ps1`/`cascade-check.ps1`), whenever a real verification event happens | Whenever someone (or something) independently confirms a file's claim | Built 2026-07-28 (session-59), scoped and reviewed with Cowork first (`AI-Working/Messages/ccode-to-cowork-2026-07-28-record-verification-script-proposal.md` → her review, which caught a real gap — the interface as proposed had no path to OKF's third actor form, `process:<id>` — added as `-Process`). Tested against 12 synthetic scenarios (every append shape, duplicate/re-confirmation handling, fail-loudly cases, parameter-set mutual exclusivity) before being treated as done — one real bug caught and fixed in testing: the list-header detection didn't tolerate the marker comment already being present on that line, found by testing a genuine second append rather than stopping at the first |
| `_ai-context/prescan-backlog.ps1` | Report-only mechanical prescan of `AI-Working/Messages/` files ahead of promotion — cuts token cost on the remaining backlog (`_ai-context/messages-promotion-procedure.md` §1a). Extracts `title:`/`from:`/`to:`/`timestamp:` for free from files with the plain `From:`/`To:`/`Date:` header; offers `refs:` candidates in two confidence tiers from backtick-quoted `.md` mentions (`Re:` line vs. wider body), checked for existence and flagged, not silently dropped, if unresolved. Deliberately does not touch `type:`/`aliases:` — both still require reading content | Publish Agent, right before working through a backlog batch | Per batch, via `-Since <date>`, not once upfront against the whole backlog | Built 2026-07-28 (session-60), scoped and reviewed with Cowork first (`AI-Working/Messages/ccode-to-cowork-2026-07-28-backlog-prescan-script-proposal.md` → her review — independently re-verified the corpus counts herself, closed the `type:`/`aliases:` scope question outright by pulling Open Decision #34's actual resolution text, and resolved the report-shape question in favor of per-batch `-Since` runs over one upfront mega-report). Tested against the real `AI-Working/Messages/` folder (read-only, no risk) — caught one real gap in testing: undated files were silently bypassing the `-Since` filter entirely; fixed to show them regardless but flag it explicitly, rather than fail either silently-hidden or silently-shown |
| `_ai-context/generate-index-entry.ps1` | Open Decision #57. Reads a single promoted `_messages/`/`_audit-findings/` file's frontmatter (`type:`/`title:`/`from:`/`to:` or `participants:`/`refs:`, plus new optional `thread_number:`/`subgroup:`/`note:`) and assembles `index.md`'s established one-line entry format to console only — never writes to `index.md` directly; thread placement, sub-group headers, editorial framing, and the Gaps section stay entirely hand-composed. Fails loudly on a missing `type:`/`title:`/`refs:` or actor field; warns rather than fails on missing `thread_number:`/`note:`. `refs:` targets resolve to their own `title:`, rendered as a plain list — a documented, deliberate limitation, not an attempt to reproduce real entries' more editorial connective prose | Publish Agent, at promotion time, once a file's frontmatter is otherwise complete | Per file, console output only — placement is always a human decision | Built 2026-07-31 (session-67), scoped and reviewed with Cowork first (`AI-Working/Messages/ccode-to-cowork-2026-07-31-decision57-consensus-request.md` → her independent read, which confirmed the build-as-scoped call and recommended the completeness gap become its own Open Decision — see #61). Tested against three real promoted files (each actor-field shape, a no-refs thread-opener) and, separately, synthetic fixtures covering all three fail-loudly conditions and the full happy path |
| `_ai-context/generate-stats-data.ps1` | The one script in this family whose designed job is to write real site output, not just report or assemble a console line. Computes four mechanical counts (sessions logged, articles published — excluding each collection's own index page, messages archived — excluding `index.md`, open decisions — cross-referenced against `decisions-archive.md`'s own headers rather than parsed from `PROJECT_STATE.md`'s inconsistent Gate column) and appends to a forward-only growth-history file, seeded once with four real checkpoints mined from git log on `PROJECT_STATE.md` itself. Writes `_data/stats.json`, read server-side by `/stats/` via Jekyll's own `site.data` mechanism — no client-side JS needed for the numbers. Does not generate "What's Next"/"Caught and Fixed" — real editorial content, Draft Agent territory, out of this script's scope by the same content/HTML boundary as everything else | Publish Agent, at session-close | Every session-close, alongside the other `PROJECT_STATE.md` updates | Built 2026-07-31 (session-67). Three real bugs caught only by actually running it against live data, not assumed working: a read-only-property error mutating a piped result in place (fixed — rebuild the list instead), a PowerShell array-wrapping quirk that nested the seed data inside a spurious wrapper object (fixed — explicit `List[object]`), and an open-decisions undercount (3 real open decisions counted as 1, briefly 61) traced to `PROJECT_STATE.md`'s Gate column not being a reliable single-column signal — `#56` is genuinely open with a Gate of just an em-dash — resolved by cross-referencing `decisions-archive.md`'s headers instead of parsing Gate at all, verified directly (table lists 1-61, archive lists everything except {48, 56, 61}). **Wired into the actual checklist 2026-07-31 (session-70), Open Decision #62:** this row's own "run at session-close" was documentation only until then — neither `CLAUDE.md` nor `AI_INSTRUCTIONS.md` called it, caught when the live page read stale after #61's merge |
| `_ai-context/check-messages-index-completeness.ps1` | Open Decision #61. Report-only: confirms every real `_messages/` file on disk has a corresponding entry link in `index.md`, and separately flags any `index.md` entry pointing at a file that doesn't exist. Filename-only comparison — never reads the content of any individual message file, same cheap cost profile as `function-b-state-check.ps1`'s other checks. Entry links matched only on real list-item lines (`^\s*-\s*\[`), not any `[Title](./file.md)`-shaped text anywhere in the document — `index.md`'s own format-description prose uses that exact literal shape as an illustrative example, which a naive whole-document regex would misreport as a dangling reference to a file literally named "file.md" on every run. Does not verify entry correctness (right type, right refs, right thread) — that's `generate-index-entry.ps1`'s job (#57); this only answers whether an entry exists at all | Publish Agent | **Mandatory at every session close**, not conditional on `_messages/` having changed — cheap enough that Cameron's own direction was to run it unconditionally (`CLAUDE.md`/`AI_INSTRUCTIONS.md` Session-Close Protocol) | Built 2026-07-31 (session-69). A manual check run first (before deciding whether to build): cross-referenced all 514 real files against `index.md` directly, found it currently clean, and caught the "file.md" false-positive trap during that manual pass — before it could get baked permanently into the script's own logic. Tested against real data (matched the manual check exactly) and a synthetic fixture covering both failure modes plus the false-positive trap, all three confirmed correct |
| `_ai-context/agent-participation-guide.md` | Open Decision #65. The inter-agent proposal/review/consensus protocol, formalized — the four-stage lifecycle (discussion/proposal/review/consensus-or-escalation), the `stage:` frontmatter marker distinguishing discussion from proposal, an evidence-gated minimum bar for what counts as a valid independent review, the proposal message format, disagreement resolution (Cameron as the existing standing tiebreaker, not a new mechanism), and a cold-join reading order that explicitly excludes reading the full `_messages/` backlog | Any agent sending or reviewing an inter-agent proposal; any new participant joining the message exchange cold | Read once at cold onboarding (per its own §7); consulted whenever marking or reviewing a proposal | Written 2026-08-02 (session-72), prompted by a cold-read observation from Hermes (DeepSeek v4 Pro) — a Publish Agent candidate under separate evaluation, not itself a participant in this guide's review. Drafted by Claude Code from a converged `AI-Working/Messages/` discussion with Cowork, then independently reviewed by her against the actual built file (`ccode-to-cowork-2026-08-02-agent-participation-guide-draft.md` → her review) — approved as written, one non-blocking caveat noted on §6's citation strength |
| `_ai-context/work-history-reference.md` | Cameron's career chronology and the About-page voice-and-tone direction — moved out of `CLAUDE.md` in the portability audit, Item 1 of the instruction-set-redesign "ready now" bucket. This is Cameron's own biographical/editorial content, not Claude-Code-specific operational scaffolding; it existed nowhere else in any canonical file, so a replacement Publish Agent tool would have had no way to maintain `about/work-history.html`/`about.html` without scraping the already-published page | Publish Agent, when building or updating `about/work-history.html` or `about.html` | Whenever those pages need updating | Built 2026-08-16, the first concrete finding and fix from the instruction-set-redesign discussion with DeepSeek Harness and Cowork (`AI-Working/Messages/`, DeepSeek Harness proposal thread) — the confirmed instance cited throughout that thread as evidence for the AI-independence/no-tool-lock-in principle |

---

## What this file doesn't do

Doesn't map every clause in `AI_INSTRUCTIONS.md`, `CLAUDE.md`, or any `_ai-context/` file — two real, independently-verified worked examples, not a completeness claim. Doesn't argue either clause is *correct*, only that each is traceable to something checkable. Building out the rest is deliberately deferred, same as the rest of `_ai-context/`'s OKF rollout: applied when a clause is next genuinely being worked on, not audited wholesale ahead of need.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AI_INSTRUCTIONS]]
- [[PROJECT_STATE]]
