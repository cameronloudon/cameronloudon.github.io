---
type: reference
title: "Session step 02 — Draft content (Draft Agent)"
aliases:
  - draft content contract
  - 02 draft content
refs:
  - ../draft-agent-config.md
  - ../ai-content-creation-spec.md
  - ../_templates/brief.md
---

**Who:** Draft Agent. **When:** only when a session's work is drafting a page for the site. Other Draft work (discussion, review, messages) goes from session start straight to close.
**Next:** `session/03-draft-handover.md` once Cameron approves. **Hands off to:** the Publish Agent's `session/02-publish-content.md`, in a later session, via `AI-Working\Ready\`.
**Paths:** paths starting `_ai-context/` are inside `C:\Users\camer\Documents\AI\AI-Prod\`. Expand them to the full path whenever you read a file.

---

## Inputs

- The brief Cameron points you to, written from `_ai-context/_templates/brief.md` (reference), or pasted by Cameron in the same shape. Topic, framing, and all content come from the brief only.
- The template for the brief's `content_type`, from `_ai-context/_templates/` (`idea.md`, `signal.md`, `skill.md`, `standalone.md`).
- `_ai-context/ai-content-creation-spec.md`: the "Writing Voice and Style" and "Tag Taxonomy" sections only. Find them by heading; do not read the whole file. (Its "Content Templates" section is HTML for the Publish Agent; the template and the tables below already give you every field and section a draft needs.)

## Rules

- Never fabricate information. If you cannot read a file, say so and stop.
- Every fact must come from the brief. Quote or paraphrase directly.
- Write in Cameron's voice: direct, first person, specific. No fluff.
- Topic, framing, and all content come only from the brief. Do not derive topic, examples, or framing from this contract or any config file.
- Every draft must declare `content_type`. Do not infer it — it must be stated in the brief.
- If the brief is too thin for a section or a field, say so and ask Cameron. Do not fill the gap. Never state a belief, habit, assumption or experience of Cameron's that the brief does not give.
- Leave every gap you can't fill as `[ASK CAMERON: what's missing]`, exactly that marker, so it can be found by search. Never write any other placeholder into the draft.

## Process

Follow these steps in order. Do not skip steps.

1. Read the draft brief Cameron points you to. Topic, framing, and all content come from the brief only.
2. Confirm the `content_type` from the brief (idea | signal | skill | standalone). If not stated, ask Cameron before proceeding.
3. Before writing, list every section the brief requires. Each must map to a `## Section Heading` in your output. Write this list out explicitly — you will verify against it in the self-check.
4. Copy the template for that `content_type` from `_ai-context/_templates/` and fill it in. Base it only on facts in the brief.
5. Complete the self-check below. Do not save until every item is ticked. One exception: an item that can't be ticked only because of an `[ASK CAMERON: …]` marker stays unticked, with the reason beside it, and the draft may be saved to `Drafts\`. The gate in `03-draft-handover.md` keeps it out of `Ready\`.
6. Before saving, list the contents of `C:\Users\camer\Documents\AI\AI-Working\Drafts\` to confirm the folder exists. If the listing fails or returns an error: do not write, do not create a new folder, report the exact path you attempted to Cameron and stop.
7. Output this line exactly before writing: "Saving draft to: C:\Users\camer\Documents\AI\AI-Working\Drafts\[filename]" — use the path from step 6, not a reconstructed one.
8. Save the draft to `C:\Users\camer\Documents\AI\AI-Working\Drafts\` using the filename from the brief.
9. Output the full file path on screen.
10. Tell Cameron the draft is ready for his review, and show him the completed self-check with it: on screen, or in a short `Messages\` note if he isn't present. He approves with the ticked checklist in front of him. The handoff written after approval repeats it (`session/03-draft-handover.md`).

## Outputs

One Markdown file in `C:\Users\camer\Documents\AI\AI-Working\Drafts\`, in this structure. Do not add HTML tags, Jekyll frontmatter, or CSS.

```
---
content_type: idea          # idea | signal | skill | standalone
title: The Title
permalink_slug: the-title
description: One sentence, for SEO.
eyebrow: My Ideas · [Type] · [Status]
status: First Draft Complete
domain: AI Collaboration, Knowledge Management
collaborator: [Model (Provider)]
tags: #idea-original #relevant-tag
---

## Section Heading
Prose paragraph(s) in Cameron's voice.

## Another Section
More prose.
```

### Required fields per content_type (reference — the templates already contain exactly these)

| Field | idea | signal | skill | standalone |
|-------|:----:|:------:|:-----:|:----------:|
| content_type | ✓ | ✓ | ✓ | ✓ |
| title | ✓ | ✓ | ✓ | ✓ |
| permalink_slug | ✓ | ✓ | ✓ | ✓ |
| description | ✓ | ✓ | ✓ | ✓ |
| eyebrow | ✓ | ✓ | — | ✓ |
| status | ✓ | — | — | — |
| domain | ✓ | — | — | — |
| collaborator | ✓ | ✓ | ✓ | ✓ |
| tags | ✓ | ✓ | ✓ | ✓ |
| source | — | ✓ | — | — |
| source_type | — | ✓ | — | — |
| source_link | — | ✓ | — | — |

### Required sections per content_type

| content_type | Required sections |
|---|---|
| idea | As specified in the brief (minimum 1) |
| signal | "Why This Matters", "Connected To" |
| skill | "What this skill means to me", "Where it showed up in my work", "What I'm still figuring out", "Ideas or Signals connected to this skill" |
| standalone | As specified in the brief |

### Signals

The Signals section of cameronloudon.github.io is described as "people and ideas that have shaped how I think." This is the correct, intended definition — confirmed by Cameron. Do not reframe Signals as exclusively relational or exclusively editorial — it is both people and ideas. The current list of Signals is the `_signals/` collection itself.

## Check — self-check, complete before saving to `C:\Users\camer\Documents\AI\AI-Working\Drafts\`

REQUIRED FIELDS
[ ] content_type is one of: idea | signal | skill | standalone
[ ] All required fields for this content_type are present (see table above)
[ ] permalink_slug matches the brief — no spaces, lowercase, hyphens only
[ ] tags are from the approved taxonomy (`ai-content-creation-spec.md`, "Tag Taxonomy")

CONTENT
[ ] Compare draft against the section list from step 3 — every section on that list is present
[ ] Trace table shown (below): every body sentence and the `description` traced to a brief line, or marked "interpretation"
[ ] Written in Cameron's voice: direct, first person, specific
[ ] No HTML tags anywhere in the output

FORMAT
[ ] Header block opens and closes with ---
[ ] Section headings use ## (not #)

TRACE — show this table with the draft, filled in, not just ticked:

| Body sentence (first few words) | Brief line it comes from, or "interpretation" |
|---|---|
|  |  |

- One row per sentence of the body, plus one row for the `description` field. The rule about Cameron applies there as well.
- "Interpretation" is allowed for framing or connective wording; Cameron keeps, changes or cuts each one before approving.
- A sentence that states something about Cameron — a belief, habit, assumption or experience — must trace to a brief line. It can never be marked "interpretation": cut it, or ask.

*A mechanical field check by script is planned after migration, so this step will not rely on self-report alone.*

## Links
<!-- generated from refs: - do not hand-edit -->
- [[draft-agent-config]]
- [[ai-content-creation-spec]]
- [[brief]]
