---
type: reference
title: "Cowork Memory Backup — cameronloudon.github.io"
aliases:
  - cowork memory backup
  - Draft Agent memory export
refs:
  - ../AI_INSTRUCTIONS.md
  - ../PROJECT_STATE.md
  - ./draft-agent-config.md
---

**Last updated:** 2026-12-20
**Purpose:** Plain-language export of Cowork's memory context. Readable by any AI taking over the Draft Agent role. Not a memory-format file — do not import as memory.
**Product name:** Cowork is now part of the Claude desktop app; the project keeps calling it Cowork (2026-12-18).

---

## About Cameron

Cameron Loudon is a marketing professional (30+ years, higher education, health, technology sectors). He is not technical — he cannot verify code solutions independently and relies on the check-and-balance workflow for technical decisions. He works with AI as a genuine thinking partner, not a drafting tool.

He owns every decision and every published conclusion. The AI brings structure and friction without ego.

---

## Lessons Cowork has learned

### Structural/architecture changes need consensus, not a directive
Learned 2026-07-05: for repo structure changes (new collections, folder patterns, config, instruction-file changes) — as distinct from technical bug fixes — the process is propose → independent review → consensus → Cameron decides. Neither agent hands the other an execution-ready directive before that consensus exists. See the dated `AI-Working/Messages/` threads from 2026-07-05 (Now-collection conversion, repo architecture mapping) for the pattern in practice. The rule itself now lives in `agent-participation-guide.md` ("The lifecycle").

### Where the other learned conventions now live
- Never pushing to GitHub from the Draft Agent environment; branch numbering → `draft-agent-config.md`
- PowerShell startup steps in every Claude Code prompt → `_templates/claude-code-prompt.md`
- Check-and-balance for technical problems → `agent-participation-guide.md` ("Check-and-balance")
- The Signals definition → `session/02-draft-content.md`

---

## Current state — how to find out, not a snapshot

This section deliberately contains no dated facts. Two prior versions of this file each held a "project state as of [date]" section, and both went stale and misled whoever read them next — 8 days stale when first audited, 14 days stale the second time. The fix is structural, not another refresh: nothing dated belongs in this file.

- **Current branch and open decisions:** read `PROJECT_STATE.md` fresh, every time. It states explicitly that it wins over every other file on current state — including this one. **Page inventory:** read `_ai-context/page-inventory.md`.
- **Recent history and rationale:** read `_session-logs/` (most recent first) and, for anything still being negotiated between agents, the dated threads in `AI-Working/Messages/`.
- **Never treat a "current state" claim in this file, or any other file in `Protocols/`, as current without checking `PROJECT_STATE.md` first.**

---

## What is NOT in this file

This file captures conventions and context that don't change often. It does not capture:
- Content decisions (see `PROJECT_STATE.md` open decisions)
- Session history (see `_session-logs/`)
- Technical spec (see `AI_INSTRUCTIONS.md` and `_ai-context/`)
- The folder structure (see `AGENTS.md`)
- Cameron's professional background in detail (see `about/about.html`)
- The full two-agent workflow (see `AI-Working/two-agent-system-process-reference.md` and `draft-agent-config.md`)

---

*Created: 2026-06-21 · Last refreshed: 2026-07-05 · Trimmed: 2026-12-18 · Companion to `cowork-conventions.md`*

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AI_INSTRUCTIONS]]
- [[PROJECT_STATE]]
- [[draft-agent-config]]
