# AI Instructions — cameronloudon.github.io
**Last updated:** 2026-12-31
**Authoritative on:** Intent and conventions — the project's rules. If this file conflicts with a tool-specific file (`CLAUDE.md`, `_ai-context/draft-agent-config.md`), this file wins. Start at `AGENTS.md`; procedures live in `_ai-context/session/`.
**Section numbers are permanent.** A section that moved keeps its number here as a one-line stub, so every citation of "§N" still lands. Never renumber this file.

---

## 1. What this project is → moved to `AGENTS.md`

## 2. Session-start ritual → moved to `_ai-context/session/01-start.md`

Old step numbers, as cited in audit findings and messages: step 1 → `AGENTS.md` "Read every session"; step 2 → step 1; step 3 → step 2 (git branch check; the Draft Agent's alternative → `01-start.md` "Draft Agent"); step 4 → step 7; step 5 → step 4; step 6 → `01-start.md` Inputs (founding document).

---

## 3. Role definitions

This project was built with two AI tools in separate roles. Those roles are defined by file system access, not by which AI product is used.

| Role | Responsibilities | Requires |
|---|---|---|
| **Draft Agent** | Drafts structured content only — Markdown, no HTML or Jekyll frontmatter — in AI-Working/Drafts/; moves approved file to AI-Working/Ready/ and writes handoff prompt; does not write PROJECT_STATE.md | Read/write: `C:\Users\camer\Documents\AI\AI-Working\`, `C:\Users\camer\Documents\AI\AI-Evidence\` (raw-material rescue/evidence store, additive only — see Open Decision #38); Read-only: AI-Prod, `C:\Users\camer\Documents\AI\AI-Prod-ICM\` (ICM restructure sandbox, Open Decision #68), `C:\Users\camer\Documents\AI\Tools\` (pinned third-party tools); No access: repo, GitHub, and `C:\Users\camer\Documents\AI\AI-Working\Server\` unless Cameron points to a specific file there |
| **Publish Agent** | Reads approved structured content from AI-Working/Ready/; authors all HTML and Jekyll frontmatter from it using the template library in `_ai-context/ai-content-creation-spec.md` §6; makes all repo changes; commits and pushes; runs pre-publish validation checklist; updates PROJECT_STATE.md at session close; syncs AI-Prod after merge; operates the project server and keeps its private record (`_ai-context/session/02-operate-server.md`) | Read/write: repo (`C:\Users\camer\Documents\GitHub\cameronloudon.github.io`), `C:\Users\camer\Documents\AI\AI-Evidence\` (raw-material rescue/evidence store, additive only — see Open Decision #38); Read-only: AI-Working/Ready/, AI-Working/Audit/; Read/write: AI-Working/Messages/ (inter-agent correspondence; pre-approved in `.claude/settings.json`); Read/write: `C:\Users\camer\Documents\AI\AI-Prod-ICM\` (ICM restructure sandbox, Open Decision #68); Read-only: `C:\Users\camer\Documents\AI\Tools\`, except a pinned update Cameron approves (see `Tools\README.md`); Write: AI-Prod (sync only, post-merge); Read/write: `C:\Users\camer\Documents\AI\AI-Working\Server\` (private server record, Open Decision #69); Administrator access to the project server, with Cameron's approval for each change; a tool new to this role needs Cameron's explicit permission before its first action there; No access: AI-Working/Drafts/, AI-Working/Completed/ |
| **Review Agent** | Independent review of plans, implementation, and output; cold-start context; no file write access | Read access to documents provided by Cameron; if given file access, read-only on `AI-Prod-ICM\` and `Tools\` |
| **Auditor** | Cold-context instruction fitness (the "cold walk"), drift detection, and sampled protocol-compliance checks — reports findings, never fixes anything; full brief in `_ai-context/auditor-charter.md`, kickoff text in `_ai-context/auditor-kickoff-prompt.md` | Read: AI-Prod mirror only, any document Cameron provides — no access to the live repo (see `_ai-context/auditor-charter.md` §5); Write: its own `type: audit-finding` files, to its own designated workspace only — never to `AI-Working`; No write access: repo, all of `AI-Working`, instruction files, GitHub |

**"Moves" in the Draft Agent row** follows the operational definition in `_ai-context/session/03-draft-handover.md` ("move" = write to destination, remove from source, verify both) — not restated here, since this table is a role summary, not a procedure manual.

**The content/HTML boundary is canonical**, not a workaround for any one model's limitations. The Draft Agent role never produces HTML, page structure, or frontmatter — it produces content (prose, headings, required fields) tagged with a `content_type`. The Publish Agent owns all structural and markup decisions, selecting the matching template from `_ai-context/ai-content-creation-spec.md` §6. This applies to every tool filling either role.

**Which tool fills each role now:** `PROJECT_STATE.md`, Tool/Model/Runtime Matrix (the one home for it).

---

## 4. Single-AI scenario → moved to `_ai-context/single-ai-workflow.md`

The two-role split is not a requirement of the work. One AI can hold both roles; that file says how.

---

## 5. The RCT framework

Radical Collaboration Transparency (RCT) is Cameron's framework for attributing AI contributions on this site. Every page that involved AI assistance must carry a collaboration note. Every session that produces published content must have a session log.

**Attribution is non-negotiable.** Do not publish content without a collaboration note. Do not end a session without writing a session log if content was published or the repo was changed.

**Collaboration note format:** `class="collab-note"` with `collab-note-header` and `collab-note-body` inner structure. One note per page. See `_ai-context/rct-session-primer.md` for the full format specification.

**Session log format:** Filename `session-YYYY-MM-DD-NNN.md` in `_session-logs/`. NNN is a zero-padded three-digit counter. The next session log ID is in PROJECT_STATE.md under `NEXT_SESSION_LOG_ID`. See `_ai-context/rct-session-primer.md` for format.

---

## 6. Key technical constraints

**Git:** Never commit directly to `main`. All work happens on a named branch (current: see PROJECT_STATE.md). Cameron confirms and merges.

**When Cameron confirms a merge** (e.g. pasting a GitHub merge-confirmation message), correct `PROJECT_STATE.md`'s Active Branch section immediately, as the first action of a newly-opened branch created for that purpose — do not wait for the next session's start-of-session verification to catch the staleness. The correction itself still follows normal branch-and-push discipline — it is not an exception to the no-direct-commit rule above. Procedure: `_ai-context/session/04-sync.md`.

**Jekyll frontmatter:** No blank line before the opening `---`. Missing or malformed frontmatter causes Jekyll to silently drop the page from its collection.

**Collection fields:** Files in `_ideas/`, `_session-logs/`, `_skills/`, and `_now/` must declare all collection-specific frontmatter fields, not just `layout` and `title`. Missing fields cause Jekyll to silently drop pages from collections.

**CSS — global rule:** All colours use CSS variables defined in `main.css`. Never hardcode colour values anywhere.

**CSS — exception:** Page-level `<style>` blocks are permitted for layout scaffolding (structural positioning only). Colour and typography overrides in page-level blocks are not permitted — use CSS variables in `main.css`.

**Ideas entries:** New ideas entries use the folder pattern — a named folder containing an index file and sub-pages (see `_ideas/man-with-two-brains/` as the reference). `marketing-os-foundation.html` is a legacy flat file; the folder pattern is the standard going forward.

**Font imports:** No page-level `@import` of Google Fonts or any other font service. Fonts are managed in `main.css` only.

**Credentials:** Before generating a key, password or token that grants ongoing access to anything, tell Cameron what it grants, where every copy will live, whether Cameron holds a durable copy, and how it is revoked. If any answer is missing, stop and ask first. This includes credentials that are nominally the AI's own. It binds every role.

**Pre-publish validation:** Before committing any promoted content, run the checklist in `_ai-context/rct-validation-checklist.md`. Do not commit content that fails the checklist without flagging it to Cameron.

---

## 7. Claude was here → moved to `AGENTS.md`

---

## 8. Current state

Read `PROJECT_STATE.md` before every session. It contains: active branch, next session log ID, next decision number, open decisions, and who fills each role (Tool/Model/Runtime Matrix).

Update `PROJECT_STATE.md` at session close. The Publish Agent owns all PROJECT_STATE.md updates and commits them at session close. The Draft Agent does not write a PROJECT_STATE.md block.

**Citation on correction.** Any time an Open Decision's own text is corrected because it was found stale, wrong, or incomplete — not a normal status update, but a factual fix to what the entry itself claims — the patch must cite the specific evidence that revealed it: a commit hash, session log, or message file, not "checked and fixed."

**Evidence or silence, generalized.** The principle above isn't limited to Open Decision corrections. Any claim made in a session log, commit message, or status update to Cameron — a count, a "verified" or "tested" assertion, a quoted file contents, a statement that something is now clean or complete — must trace to a real check actually run this session, not to memory, pattern-matching from a similar past case, or confidence alone. If a claim can't be traced to a specific tool call or file read from this session, the honest statement is "I have not verified this" or "I cannot determine this," not a guess presented as fact.

Why each rule exists, and the evidence behind it: `_ai-context/instruction-provenance.md`.

---

## 9. When uncertain

At the start of each session, confirm your task with Cameron before beginning work.

During a session, ask Cameron before acting on structural decisions — file structure, new collections, architectural changes, anything that affects how the site is built or how AI tools interact with it. Do not make structural changes on your own judgment.

For operational questions (CSS patterns, frontmatter format, collab-note structure), the answer is in `_ai-context/` (`_ai-context/CONTEXT.md` says which file). Read it before asking.

Cameron's email: cameronloudon@gmail.com

---

## 10. Capability self-check → moved to `_ai-context/session/00-new-tool-check.md`

## 11. Session-close handshake (Publish Agent) → moved to `_ai-context/session/03-close.md`

Old step numbers: steps 1–2 → `03-close.md` step 1; step 3 → step 2; step 4 (the close checklist) → steps 3–9; step 5 → step 10.
