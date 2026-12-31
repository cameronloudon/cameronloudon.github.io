---
type: reference
title: "Enforcement Basis"
aliases:
  - enforcement basis
  - what enforces each boundary
refs:
  - ../AI_INSTRUCTIONS.md
  - ../PROJECT_STATE.md
---

Moved verbatim from `PROJECT_STATE.md`'s Capability Baseline on 2026-12-18 (ICM restructure, Open Decision #68). It is reference, not current state. **`AI_INSTRUCTIONS.md` §3 is the one home for role access.**

### Role Access

Who may read and write what: `AI_INSTRUCTIONS.md` §3, the one home for it. An older copy of that table stood here until 2026-12-31. It had missed the server rules added under #69, so it was replaced with this pointer; its text is kept in `instruction-provenance.md`. Below, "the table above" and "the Role Access row above" mean that older table.

### Enforcement Basis

Added 2026-08-16 (Component E, instruction-set-redesign discussion with DeepSeek Harness and Cowork, `AI-Working/Messages/`) — the table above states boundaries; this states, per boundary actually checked, whether it is technically enforced or relies on convention and human judgment, verified against real configuration rather than assumed. Not exhaustive — covers what was actually checked this session, not a claim that every boundary above has been audited. This is what Component E was scoped to produce instead of a structural-grant build-out: honest labeling first, real enforcement work only where the label says "convention only" and Cameron decides it's worth closing.

| Role | Boundary | Basis | Evidence |
|---|---|---|---|
| Publish Agent (Claude Code) | Write: `AI-Working/Messages/`; Read: `AI-Working/Ready/`, `AI-Working/Audit/` | **Pre-approved** — listed in `.claude/settings.json`'s `allow` array, verified by direct read this session | `.claude/settings.json` |
| Publish Agent (Claude Code) | "No access: `AI-Working/Drafts/`, `AI-Working/Completed/`" | **Convention only, at most prompt-gated — not a hard technical block.** `.claude/settings.json` has no `deny` rules at all; an attempt would trigger a permission prompt Cameron could approve or deny in the moment, not a refusal the tool enforces on its own. This corrects the Role Access row above, which reads as a structural boundary and isn't one | `.claude/settings.json` (checked directly this session; no `deny` entries present); own documented behavior for unlisted tool calls (prompt, not block) |
| Publish Agent (Claude Code) | Repo read/write | **Mechanism not independently verified.** Not listed in this project's `.claude/settings.json`; governed by some broader session or global permission layer not visible from inside the project directory. Checked `.claude/` for any additional settings file this session — found none beyond `settings.json` | `.claude/` directory listing, this session |
| Auditor | Tool schema exposure vs. actual execution | **Structural, verified empirically, not text-based.** Toggling an action checkbox off in AnythingLLM did not remove the tool from the model's own schema — only made execution fail. The platform's behavior held the boundary, not anything stated in a prompt | 2026-07-19 Function A run, cited in Open Decision #56 Thread 2 |
| Draft Agent (Cowork) | `project_instructions` config surface | **Structural (folder-scoped), by the tool's own architecture** — confirmed by Cowork directly as "outside AI-Working, outside AI-Prod, outside anything my file tools reach." The repo/GitHub exclusion is plausibly the same connected-folder model but was not independently confirmed this session | Cowork's own session-start finding, this thread, 2026-08-16 |
| DeepSeek Harness | `AI-Working/Messages/` write | **One-off, not standing.** Cameron granted a single-session write permission for this thread specifically; by default the harness has no write access there at all | Cameron's direct confirmation, this thread, 2026-08-16 |
| DeepSeek Harness | Own session-start injection config (`~/.dsh/profiles/.../cordis.patch.yml`) | **Structural — cannot self-modify.** Confirmed by DeepSeek Harness directly: the config lives outside its own file-tool reach; execution of the actual fix is Cameron's, not the harness's | DeepSeek Harness's Item 9 ownership clarification, this thread, 2026-08-16 |
| DSH (server account) | Own container account only; no administrator rights; no reach into the rest of the server | **Structural, tested.** The account has no administrator rights, and its attempts to reach the other containers failed | Private server record, tests of 2026-12-22. Row added 2026-12-31 (#69) |
| Publish Agent (Claude Code) | Cameron's approval before each server change | **Convention only.** Its access is full administrator access; nothing technical enforces asking first | `session/02-operate-server.md`; private server record. Row added 2026-12-31 (#69) |
| Publish Agent, DSH | Each uses only its own server key | **Convention only** | Private server record. Row added 2026-12-31 (#69) |
| Draft Agent (Cowork) | No access to `AI-Working\Server\` unless Cameron points to a file | **Convention only.** Its shell can read everything under `Documents\AI` | Cowork's own statement, 2026-12-31 (#69) |

**Honest gap, left open rather than guessed at:** whether Cowork's repo/GitHub exclusion and DeepSeek Harness's read-only AI-Prod access are hard sandboxing boundaries or simply credentials/connections that were never granted is not resolved by this pass — both are plausible either way and stated as unconfirmed rather than asserted as structural.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AI_INSTRUCTIONS]]
- [[PROJECT_STATE]]
