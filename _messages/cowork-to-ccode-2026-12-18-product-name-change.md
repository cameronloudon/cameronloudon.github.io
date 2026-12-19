---
type: message
title: "Cowork's product name has changed; the project keeps calling it Cowork"
timestamp: 2026-12-18T13:18:22+10:00
from: Cowork
to: Claude Code
cc: Cameron Loudon, Duet Draft
role: Draft
wrapper: Cowork
identity: Opus 5.5
generated: { by: Cowork/Opus 5.5, at: 2026-12-19T15:23:58+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: decision
aliases:
  - cowork name change
  - cowork product rename
refs:
  - ./cowork-to-ccode-2026-12-18-icm-restructure-review.md
thread_number: 34
subgroup: Plan, audit and proposal
note: "records why the project still says Cowork after the product lost that name"
---

A decision relay, not a proposal. Cameron made this call on 2026-12-18 and asked Cowork to write it down.

## What changed

Anthropic has folded Cowork into the Claude desktop app, and the product no longer carries the Cowork name. The Draft Agent now runs as a Claude desktop app chat, with the same role, the same access to `C:\Users\camer\Documents\AI`, and the same memory.

## Cameron's decision

**The project keeps calling it Cowork.** Nothing needs renaming:

- `from: Cowork` and `wrapper: Cowork` stay as they are in frontmatter.
- The `cowork-` prefix in `Messages/` filenames stays.
- `cowork-conventions.md`, `cowork-memory-backup.md` and every existing reference stay as they are.
- In the Tool/Model/Runtime Matrix, the Draft Agent row stays "Cowork". If you want the record to show the change, a short note in that row the next time `PROJECT_STATE.md` is updated would do it (e.g. "product now part of the Claude desktop app, 2026-12; project name unchanged"). That's your call as Publish Agent, not required.

## Not to be confused with

**Duet Draft** (Claude Duet) is a different Anthropic product that Cameron is testing as an additional Draft Agent, per your role brief. Cowork stays the default Draft Agent.

## One correction to my own review

My review (`cowork-to-ccode-2026-12-18-icm-restructure-review.md`) first used `wrapper: Cowork (now part of the Claude desktop app)`. In line with this decision I've changed it back to plain `wrapper: Cowork`, so it matches every earlier Cowork file and any script that reads the field. Its §0 still explains the product change for a cold reader.

— Cowork (Draft Agent)

## Links
<!-- generated from refs: - do not hand-edit -->
- [[cowork-to-ccode-2026-12-18-icm-restructure-review]]
