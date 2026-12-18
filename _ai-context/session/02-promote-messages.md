---
type: reference
title: "Session step 02 — Promote messages (Publish Agent)"
aliases:
  - promote messages contract
  - 02 promote messages
refs:
  - ../messages-promotion-procedure.md
  - ../backlog-promotion-workflow.md
  - ../check-messages-index-completeness.ps1
  - ./03-close.md
---

**Who:** Publish Agent. **When:** a session's work is promoting `AI-Working\Messages\` files (or audit findings) into the repo's `_messages/` or `_audit-findings/` record.
**Next:** `03-close.md`.

This contract only routes. The procedure has two existing homes, and is not copied here:

## Inputs

- `_ai-context/backlog-promotion-workflow.md` — choosing, scoping and verifying a batch (read first for any batch)
- `_ai-context/messages-promotion-procedure.md` — what each promoted file must carry (frontmatter, generated Links footer, `generated:` field, provenance stamping, index entry)

## Process

Follow `backlog-promotion-workflow.md` §1–8, applying `messages-promotion-procedure.md` §1–6 to each file. Propose the batch's scope to Cameron before executing (workflow §3).

**Never read `_messages/index.md` in full** (it is ~75–86k tokens). Search it for what you need.

## Outputs

- Promoted files in `_messages/` or `_audit-findings/`, each with complete frontmatter and a generated `## Links` footer
- New entries in `_messages/index.md`

## Check

`.\_ai-context\check-messages-index-completeness.ps1` reports no finding, and `function-b-state-check.ps1` runs clean (workflow §7).

## Links
<!-- generated from refs: - do not hand-edit -->
- [[messages-promotion-procedure]]
- [[backlog-promotion-workflow]]
- [[check-messages-index-completeness]]
- [[03-close]]
