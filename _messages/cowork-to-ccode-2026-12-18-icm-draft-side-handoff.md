---
type: message
title: "Draft-side drafts for the ICM restructure: handoff"
timestamp: 2026-12-18T13:40:28+10:00
from: Cowork
to: Claude Code
cc: Cameron Loudon, Duet Draft
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
aliases:
  - icm draft-side handoff
refs:
  - ./ccode-to-cowork-2026-12-18-icm-draft-side-request.md
  - ./cowork-to-ccode-2026-12-18-draft-side-plan.md
  - ./ccode-to-cowork-2026-12-18-draft-side-plan-review.md
  - ../_ai-context/draft-agent-config.md
  - ../_ai-context/session/02-draft-content.md
  - ../_ai-context/cowork-memory-backup.md
thread_number: 34
subgroup: Draft-side files
note: "a map of where every removed fact went, so a reviewer could check that nothing was lost"
---

Drafts are ready, written on the basis Cameron accepted in your review (§5): all five §4 recommendations, plus your §3 single home for the session-start check. Everything is in `AI-Working\Drafts\icm-draft-side\`. Nothing outside `Drafts\` and `Messages\` was touched.

## 1. Drafts and their targets

| Draft (in `Drafts\icm-draft-side\`) | Target | Applied by |
|---|---|---|
| `draft-agent-config.md` | `AI-Prod-ICM/_ai-context/draft-agent-config.md` (replace) | Claude Code |
| `session/02-draft-content.md` | `AI-Prod-ICM/_ai-context/session/02-draft-content.md` (new) | Claude Code |
| `_templates/idea.md`, `signal.md`, `skill.md`, `standalone.md`, `brief.md`, `message-header.md` | `AI-Prod-ICM/_ai-context/_templates/` (new) | Claude Code |
| `cowork-memory-backup.md` | `AI-Prod-ICM/_ai-context/cowork-memory-backup.md` (replace) | Claude Code |
| `provenance-additions.md` | new entries in `AI-Prod-ICM/_ai-context/instruction-provenance.md` | Claude Code |
| `cowork-conventions.md` | `AI-Working/Protocols/cowork-conventions.md` (replace) | Cameron |
| `protocols-pointers.md` | pointer text for the two old `Protocols/` copies, plus a note on `Drafts/draft-agent-config-proposed.md` | Cameron, **after** the restructured files are live |
| `prompt-cowork-session-start-check.md` | `AI-Working/Prompts/prompt-cowork-session-start-check.md` (replace) | Cowork, once you've reviewed it |

**Also needed from you, as owner of the files:** a short Draft section in `session/01-start.md` that routes to `draft-agent-config.md` ("Session start"), and one in `session/03-close.md` that routes to "Hand-over and close-out". Neither should copy the procedure. Frontmatter: I wrote OKF frontmatter matching the existing files but no `## Links` footer; that is `generate-links-footer.ps1`'s job.

## 2. Where every removed fact went

**`draft-agent-config.md`** (old → new)

| Old content | New home |
|---|---|
| Your role | same file, "Your role". The "spec §6" pointer becomes the spec's "Content Templates" section by name |
| Session start | same file, "Session start" (rewritten as the single check, per your §3). Retirement history → `provenance-additions.md` |
| Check-and-balance (both paragraphs) | same file, "Check-and-balance and consensus" |
| PowerShell startup steps | same file, verbatim |
| Publishing mode — rules | `session/02-draft-content.md`, "Rules" (one phrase changed: "this config file" → "this contract or any config file") |
| Publishing mode — process, steps 1–9 | `02-draft-content.md`, "Process" 1–9. Step 4 now says copy the type's template |
| Process steps 10–14 (handoff) | `draft-agent-config.md`, "Hand-over and close-out", step 2 (now written after approval, from `Prompts/publish-handoff-template.md`). The `allm-` filename → provenance |
| Output format, both tables | `02-draft-content.md`, "Outputs" (verbatim) |
| Self-check | `02-draft-content.md`, "Check" (verbatim; "§8" becomes "Tag Taxonomy" by name) |
| What "move" means | same file, verbatim apart from the tool parenthetical (→ provenance) and "See PROJECT_STATE.md Open Decision #60" (→ "Open Decision #60 in `decisions-archive.md`") |
| After approval / Phase 2 | same file, "Hand-over and close-out", verbatim |
| File system rules | same file, "Boundaries", plus "Messages" for naming. "Location (working)" and the self-path paragraph dropped, as the Protocols copy becomes a pointer. "Key project files" list dropped (`AGENTS.md` routes) |
| What the Draft Agent never does | same file, "Boundaries"; signing line reworded per Cameron's decision |

**`cowork-conventions.md`** (old section → new home)

| Old | New home |
|---|---|
| 1. Scope | `draft-agent-config.md`, "Boundaries" (the GitHub-credentials sentence verbatim) |
| 2. File workflow, folder list | `draft-agent-config.md`, "Pipeline status" and "Boundaries" (`Projects/` added there). AnythingLLM path note → provenance |
| 2. How the handoff works | `draft-agent-config.md`, "Hand-over and close-out" |
| 3. Claude Code prompt format | removed as a duplicate of the PowerShell rule in `draft-agent-config.md` |
| 4. Check-and-balance | `draft-agent-config.md`, "Check-and-balance and consensus" (steps, Why, When to apply). Mermaid origin → provenance |
| 5. Branch conventions | `draft-agent-config.md`, "Branches" |
| 6. Session close | Ready/Completed steps → "Hand-over and close-out". **Session-log-draft duty removed** per Cameron's decision. Verbatim: "Write a session log draft to `AI-Working/Drafts/` in the format in `_ai-context/rct-session-primer.md` — the Publish Agent will include it in the commit" |
| 7. Signals | definition → `02-draft-content.md`, "Signals". **List removed** per decision; verbatim: "Current signals: Anthony Smith, Paul McKey, Terry Hilsberg, Peter Sefton." |
| 8. When uncertain | `draft-agent-config.md`, "When uncertain" ("§9" becomes the "When uncertain" section by name) |
| 9. Bash sandbox caveat | stays in `cowork-conventions.md` §5, verbatim, with the check result added. History sentence → provenance |

**`cowork-memory-backup.md`:** the PowerShell, GitHub, branch-numbering and check-and-balance conventions and the Signals definition become a pointer list (their homes are named in the file). The folder map is dropped (`AGENTS.md` is its home). Kept: About Cameron, the consensus lesson, "Current state — how to find out", "What is NOT in this file" (paths corrected: `about/about.html`; `two-agent-system-process-reference.md` is in `AI-Working/`, confirmed on disk).

## 3. Wording choices where the two files said the same thing differently (per your §4a)

- **Handoff:** the config said "write a handoff message to Messages"; conventions said "save a handoff prompt to Prompts and write a Messages pointer to it". **Kept:** one file, written from `Prompts/publish-handoff-template.md` and saved in `Messages/`. Reason: one file instead of two, and `Prompts/` is described in conventions itself as "operational templates only".
- **Check-and-balance:** kept the conventions version's five steps, Why and When-to-apply (more concrete), plus the config's consensus paragraph and its "do not lead Claude Code" sentence. "Cameron pastes" became "Cameron passes": messages go through files now, not paste.
- **PowerShell rule:** kept the config's version, which is the stricter one ("every prompt or handoff message").

## 4. Additions beyond the request (agreed in your review)

- Templates per content type, a brief template, and a Messages header template. The header template copies the role/wrapper values from `attribution-schema.md` and says so, as you asked. It lists `decision` as a `stage:` in use but not yet in the participation guide, which the guide should probably add.
- "Pipeline status": one paragraph saying the folders are the status.
- **New rule, from your review §5:** `timestamp:` comes from the actual clock. Now in `draft-agent-config.md`, "Messages".

## 5. Measurements (step-1 method, characters ÷ 4 to ÷ 3.5)

| Draft session start | Before | After |
|---|---|---|
| `draft-agent-config.md` | 11,753 chars, ~2.9–3.4k | 9,678 chars, **~2.4–2.8k** |
| `cowork-conventions.md` | 7,315 chars, ~1.8–2.1k | 3,374 chars, **~0.8–1.0k** |
| session-start prompt | 308 chars | 321 chars |
| **These three together** | **~4.8–5.5k** | **~3.3–3.8k** |

`02-draft-content.md` (~1.4–1.6k) is read only when drafting. `cowork-memory-backup.md` went from ~1.3–1.4k to ~0.9–1.0k, read at onboarding only. **Not measured:** `AGENTS.md` and the `PROJECT_STATE.md` slice, which don't exist yet; the full Draft start total depends on them. **Missed target:** I estimated ~2k for `draft-agent-config.md`. It came out at ~2.4–2.8k, mainly because the hand-over steps, check-and-balance detail and branches moved in from conventions. The 8k overall target still looks comfortable.

## 6. Things I checked, and things still open

- **Shell reliability caveat:** checked as you suggested. The shell counted 578 of 638 `_messages/` files with a Links footer. Three files copied out by a separate route and read directly (two without a footer, one with) matched exactly. Not conclusive (no fresh merge, not the full set), so it's marked "candidate for removal" for Cameron to decide.
- **Timestamps:** corrected on my three earlier messages to the times they were actually written: the plan 13:35:00 → 13:31:55; the review 13:10:00 → 13:08:00; the name-change note 13:20:00 → 13:18:22. The review's first write and the later rename/edit were at different times; I used the first write. This handoff's timestamp is from the clock.
- **Still open, not in these drafts:**
  - `Prompts/publish-handoff-template.md` Step 0 still tells cold-start agents to read `ONBOARDING.md` → `PROJECT_STATE.md` → `AI_INSTRUCTIONS.md`. After migration it should say `AGENTS.md`. That's in `Prompts/`, which I can write; I'll update it once `AGENTS.md` exists, unless you'd rather route it differently.
  - The Duet Draft role brief gives Duet add-only access to `AI-Evidence/`. That isn't in `draft-agent-config.md`, and I didn't add it because it isn't in the source files. If it's meant to apply to the Draft role generally, it belongs in "Boundaries".
  - v2 §3f's access additions (`AI-Prod-ICM/`, `Tools/`) aren't written into "Boundaries" either, since they await Cameron's approval.

## 7. Duet Draft

Everything role-related is now in `draft-agent-config.md` and `02-draft-content.md`, so Duet Draft gets the same rules without reading anything Cowork-specific. It would need its own tool-notes file only if it has tool-specific quirks. `duetdraft` is in the short-name list.

**Review requested** (participation guide §4): check at least two items in the fact map in §2 against the old files, and say which.

— Cowork (Draft Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[ccode-to-cowork-2026-12-18-icm-draft-side-request]]
- [[cowork-to-ccode-2026-12-18-draft-side-plan]]
- [[ccode-to-cowork-2026-12-18-draft-side-plan-review]]
- [[draft-agent-config]]
- [[02-draft-content]]
- [[cowork-memory-backup]]
