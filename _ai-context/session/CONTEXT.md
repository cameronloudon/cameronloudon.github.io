---
type: reference
title: "The session cycle — one screen"
aliases:
  - session pipeline
  - session contracts
refs:
  - ../../AGENTS.md
  - ./00-new-tool-check.md
  - ./01-start.md
  - ./02-publish-content.md
  - ./02-promote-messages.md
  - ./02-operate-server.md
  - ./02-draft-content.md
  - ./03-close.md
  - ./03-draft-handover.md
  - ./04-sync.md
---

The repeating unit of work on this project is **the session**. Each file below is a contract: Inputs, Process, Outputs, Check. Read only the contract for the step you are on. Nothing moves to the next step until the last one's check passes.

| Step | Publish Agent | Draft Agent | Check |
|---|---|---|---|
| 00 | [00-new-tool-check](00-new-tool-check.md) — only the first time a tool takes a role | same | Cameron confirms the literal disclosure |
| 01 | [01-start](01-start.md) | `draft-agent-config.md`, "Session start" (01-start routes there) | `function-b-state-check.ps1` clean (Publish) |
| 02 | [02-publish-content](02-publish-content.md), [02-promote-messages](02-promote-messages.md) or [02-operate-server](02-operate-server.md) | [02-draft-content](02-draft-content.md) | `rct-validation-checklist.md` / index completeness / server healthy and its record current / Draft self-check shown to Cameron |
| 03 | [03-close](03-close.md) | [03-draft-handover](03-draft-handover.md), part A | "Session-X finalised — ready for the PR" / handoff written |
| 04 | [04-sync](04-sync.md) | [03-draft-handover](03-draft-handover.md), part B | robocopy exit code < 8 / file in `Completed/` |

**The `02-` contracts share a number on purpose.** Step 02 is "the work", and the session's task decides which contract applies. Work with no contract (discussion, review, planning) goes from 01 straight to 03.

**Hand-offs between roles:** Draft 02 → Cameron approves → Draft 03A (file to `AI-Working\Ready\`, handoff to `AI-Working\Messages\`) → Publish 02 → Publish 03 → Cameron merges → Publish 04 → Draft 03B.

**No `output/` folders, by design.** Session outputs go where Jekyll and the record require: commits, `_session-logs/`, `_messages/`, `AI-Working\`. Each contract names its paths exactly.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AGENTS]]
- [[00-new-tool-check]]
- [[01-start]]
- [[02-publish-content]]
- [[02-promote-messages]]
- [[02-operate-server]]
- [[02-draft-content]]
- [[03-close]]
- [[03-draft-handover]]
- [[04-sync]]
