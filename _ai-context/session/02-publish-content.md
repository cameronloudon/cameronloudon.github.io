---
type: reference
title: "Session step 02 — Publish content (Publish Agent)"
aliases:
  - publish content contract
  - 02 publish content
refs:
  - ../../AI_INSTRUCTIONS.md
  - ../ai-content-creation-spec.md
  - ../rct-session-primer.md
  - ../rct-validation-checklist.md
  - ../page-inventory.md
  - ./02-draft-content.md
  - ./03-close.md
---

**Who:** Publish Agent. **When:** a session's work is turning approved Draft Agent content into a published page, or changing a published page.
**Comes from:** the Draft Agent's `02-draft-content.md` and `03-draft-handover.md`, via `AI-Working\Ready\` and a handoff in `AI-Working\Messages\`. **Next:** `03-close.md`.

---

## Inputs

- The handoff message in `AI-Working\Messages\` and the approved file it names in `AI-Working\Ready\` (read-only to you)
- `_ai-context/ai-content-creation-spec.md`: "6. Content Templates" for the matching `content_type`, plus "1. File Format", "2. CSS Architecture", "4. Layout Rules" and "5. Component Patterns" as the page needs
- `_ai-context/rct-session-primer.md`: collaboration note format
- `_ai-context/page-inventory.md`: what exists already

## Process

1. Read the handoff and the approved file. Confirm its `content_type` and that the Draft Agent's completed self-check is included.
2. Author all HTML and Jekyll frontmatter yourself, from the structured content, using the template for that `content_type` in the spec's "6. Content Templates" — not a pass-through or light edit of agent-authored markup. The content/HTML boundary is canonical (`AI_INSTRUCTIONS.md` §3).
3. Add the collaboration note (`class="collab-note"`, one per page). No AI-assisted page is published without one.
4. Follow the technical constraints in `AI_INSTRUCTIONS.md` §6 and the spec: frontmatter first with no blank line before the opening `---`; every collection field declared; CSS variables only; no page-level font imports; new ideas entries use the folder pattern.
5. Run `_ai-context/rct-validation-checklist.md` in full. Do not commit content that fails the checklist without flagging it to Cameron.
6. Commit on the session branch. Update `_ai-context/page-inventory.md` for every page added, changed, or removed.

## Outputs

- The page file(s) in their collection folder, committed on the session branch
- `_ai-context/page-inventory.md` updated
- The checklist's Validation Record, for the session log

## Check

`rct-validation-checklist.md` passes, with its Validation Signature completed. Then `03-close.md` (the session log is required whenever content is published).

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AI_INSTRUCTIONS]]
- [[ai-content-creation-spec]]
- [[rct-session-primer]]
- [[rct-validation-checklist]]
- [[page-inventory]]
- [[02-draft-content]]
- [[03-close]]
