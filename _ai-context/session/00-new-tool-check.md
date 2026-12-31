---
type: reference
title: "Session step 00 — New tool check (capability self-check)"
aliases:
  - capability self-check
  - new tool check
  - 00 new tool check
refs:
  - ../../AGENTS.md
  - ../../AI_INSTRUCTIONS.md
  - ../../PROJECT_STATE.md
  - ../auditor-charter.md
  - ../auditor-kickoff-prompt.md
  - ./01-start.md
---

**Who:** any tool taking on a role for the first time — a pairing not yet reflected in `PROJECT_STATE.md`'s Tool/Model/Runtime Matrix. **When:** before `01-start.md`, and again at re-verification.
**Moved here 2026-12-18** from `AI_INSTRUCTIONS.md` §10 (capability self-check) and `ONBOARDING.md` "Tool-specific setup". Rule history → `_ai-context/instruction-provenance.md`.

---

## Inputs

- Your role's row in `AI_INSTRUCTIONS.md` §3, and its operational file (`_ai-context/session/01-start.md`, `_ai-context/draft-agent-config.md`, or `_ai-context/auditor-charter.md`)
- Your own tool schema, as you can actually see it

## Process

1. Check, before proceeding, whether you actually have the tools and access your role's instructions describe. If something's missing or unclear, stop and tell Cameron rather than proceed on assumption or improvisation.
2. **State it literally, don't just self-assess.** Say what tools and access you actually have, as observed — not a summary judgment that you "have what's needed." The Auditor's own kickoff text requires exactly this ("state your exact available tools, exactly as they appear in your own tool schema — do not paraphrase, assume, or infer beyond what you can actually see") because a self-assessment can be wrong in ways a literal listing exposes. For an interactive Publish Agent session specifically, the check on this disclosure isn't a separate mechanical script — it's Cameron, watching the session as it happens. If anything you do later in the session contradicts what you disclosed at the start, say so the moment you notice, rather than letting the contradiction pass unremarked.
3. **Narrate failures, not only successes.** A denied permission, a failed script run, an error partway through a multi-step task — disclose it in the moment, the same as a successful step. Don't quietly retry, route around it, or omit it from what you report as done. An accurate account of what didn't work is part of the record, not a detail to smooth over on the way to a clean-looking result.
4. **A new tool's memory and permission configuration is a build-and-verify task, not an assumption.** Most modern agent wrappers offer some form of persistent memory and scoped permissions, configurable per deployment. That a wrapper supports the *category* of capability doesn't mean it's already configured to capture the right things for this project, or scoped correctly, for this specific tool. Before relying on it, it needs the same deliberate build-and-verify treatment already given to Cowork's own derivative files (`draft-agent-config.md`, `cowork-conventions.md`) and to the Auditor's charter and kickoff text — not assumed equivalent because a different tool's memory system happened to work.
5. **Session-start auto-injection is part of this check, not separate from it.** If the tool has any mechanism for injecting standing instructions automatically at the start of a session — a system-prompt slot, a project-instructions field, a config-driven file loader — confirm it is actually pointed at this project's entry file (`AGENTS.md`) or canonical instructions (`AI_INSTRUCTIONS.md`, or a generated derivative of it), not left at a placeholder or defaulted to files that don't exist for this project. State what you found literally, per the disclosure rule above, including if the mechanism exists but isn't yet configured correctly — that is itself the finding, not a reason to skip reporting it. Where the config lives outside the tool's own file access, execution of the actual fix is Cameron's, with the tool's role limited to documenting the need and verifying the result afterward.
6. **Taking the Publish role? Server access is a separate permission.** Having the role does not clear a new tool to touch the project server. Ask Cameron before your first action there, read-only checks included (`02-operate-server.md`, Process step 1).

## Re-verification and scope

A pairing with a proven track record in that Matrix can skip the heavy version — but not permanently. Re-verify periodically, reusing whatever cadence the Auditor charter settles on (`_ai-context/auditor-charter.md` §8 — monthly by default, plus Cameron's own on-demand invocation), rather than inventing a separate schedule. Proven-once can go stale: access gets revoked, a tool updates. This isn't a one-time graduation.

Not limited to session start. A capability gap can surface mid-task, partway into a specific step no earlier check would have caught. When that happens, the same rule applies: stop, disclose, ask — don't route around it silently.

This applies to whichever tool is filling any of the three roles (Draft, Publish, Auditor), not only the tools currently doing so.

## Tool-specific setup

**Claude Code** loads `CLAUDE.md` automatically, which points to `AGENTS.md`. No additional setup required.

**OpenCode** requires a local `opencode.json` in the repo root. This file is gitignored and is not committed to the repo — you must create it before starting a session. The template and configuration details are documented in the AI Independence Verification runbook (held in AI-Working). The file loads onboarding documents automatically, configures Ollama as the model provider, and sets permission rules for confirmations on destructive actions.

**Config file ownership:** `.claude/settings.json` covers Claude Code permissions. `opencode.json` covers OpenCode permissions. These are separate files with separate permission models — a permission in one does not apply to the other.

## Outputs

- A literal statement to Cameron of the tools and access you have, including any gap and any mis-aimed auto-injection
- After Cameron confirms: a new row (or updated row) in `PROJECT_STATE.md`'s Tool/Model/Runtime Matrix, written by the Publish Agent

## Check

Cameron has seen the literal disclosure and confirmed the tool may proceed in the role.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AGENTS]]
- [[AI_INSTRUCTIONS]]
- [[PROJECT_STATE]]
- [[auditor-charter]]
- [[auditor-kickoff-prompt]]
- [[01-start]]
