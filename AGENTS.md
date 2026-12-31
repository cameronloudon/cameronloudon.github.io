# cameronloudon.github.io — start here

Cameron Loudon's personal brand site (Jekyll, GitHub Pages: original thinking, a professional profile, AI-collaboration session logs). It runs on **Radical Collaboration Transparency (RCT)**: every AI contribution is attributed and auditable. These files are written so any capable AI can continue the work; Cameron's long-term goal is a local AI setup.

## Read every session — nothing else by default

1. This file
2. `PROJECT_STATE.md` — branch, next IDs, open decisions, who fills each role
3. `AI_INSTRUCTIONS.md` — the project rules (wins over any tool-specific file)
4. The contract for your current step, in `_ai-context/session/` (one screen: `_ai-context/session/CONTEXT.md`)

Draft Agent: you read the repo through the mirror, `C:\Users\camer\Documents\AI\AI-Prod\`. From `PROJECT_STATE.md` you need only Open Decisions and the Tool/Model/Runtime Matrix; `_ai-context/draft-agent-config.md` replaces step 3.

## Who you are

Roles are defined by file access, not by product (`AI_INSTRUCTIONS.md` §3).

| Role | Start at |
|---|---|
| Publish Agent (repo, git, project server) | `_ai-context/session/01-start.md` |
| Draft Agent (`AI-Working\` only) | `_ai-context/draft-agent-config.md` |
| Review Agent | the documents Cameron gives you; the review bar is `_ai-context/agent-participation-guide.md` §4 |
| Auditor | `_ai-context/auditor-charter.md` |
| One AI in both roles | `_ai-context/single-ai-workflow.md` |
| A tool new to its role | `_ai-context/session/00-new-tool-check.md` first |

## Route by what just happened

| If | Go to | Stop at |
|---|---|---|
| a session is starting | `_ai-context/session/01-start.md` | its check |
| approved content is in `AI-Working\Ready\` | `_ai-context/session/02-publish-content.md` | validation checklist passes |
| messages are to be promoted | `_ai-context/session/02-promote-messages.md` | index completeness clean |
| Cameron asks for server work, or passes on a DSH request for it | `_ai-context/session/02-operate-server.md` | its check |
| Cameron gives the Draft Agent a brief | `_ai-context/session/02-draft-content.md` | self-check shown to Cameron |
| Cameron approves a draft | `_ai-context/session/03-draft-handover.md` | handoff written |
| the Publish Agent's work feels done | `_ai-context/session/03-close.md` | "Session-X finalised — ready for the PR" |
| Cameron pastes `Pull request successfully merged and closed` | `_ai-context/session/04-sync.md` | robocopy exit code < 8 |
| proposing or reviewing between agents | `_ai-context/agent-participation-guide.md` | consensus, or Cameron decides |
| you need a reference file | `_ai-context/CONTEXT.md` | the one file you need |

## Where things live

| Place | What |
|---|---|
| `C:\Users\camer\Documents\GitHub\cameronloudon.github.io` | the repo. Only the Publish Agent writes here. GitHub Pages builds from `main` |
| `C:\Users\camer\Documents\AI\AI-Prod\` | read-only mirror of `main`, synced after each merge. Not a staging area |
| `C:\Users\camer\Documents\AI\AI-Working\` | `Drafts\` → `Ready\` → `Completed\`; `Messages\` is shared by all agents |
| `C:\Users\camer\Documents\AI\AI-Working\Server\` | the private record of the project server. Publish Agent only, unless Cameron points you to a file. Never copy it into the repo |
| `_messages/`, `_session-logs/`, `_audit-findings/` | the record. Never edit history. Search `_messages/index.md`; never read it in full |

## Rules that never bend

- Never commit to `main`. Cameron merges.
- No AI-assisted page without a collaboration note; no repo change without a session log.
- Evidence or silence: every claim traces to a check run this session.
- Before any structural change, or when uncertain, ask Cameron.

**Claude was here.** The project was built with Claude: Cowork as Draft Agent, Claude Code as Publish Agent. Session logs name those tools, accurately, under RCT. `CLAUDE.md` is only Claude Code's pointer to this file; nothing here requires Claude. Ask Cameron about decisions made before your time; don't guess from partial context.
