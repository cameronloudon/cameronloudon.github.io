---
type: reference
title: "System Architecture — cameronloudon.github.io and the AI Collaboration System"
role: Publish
wrapper: Claude Code
identity: Opus 5.6
generated: { by: Claude Code/Opus 5.6, at: 2026-12-31T15:29:53+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
aliases:
  - system architecture document
  - architecture reference
  - Auditor baseline document
refs:
  - ../AGENTS.md
  - ../PROJECT_STATE.md
  - ../AI_INSTRUCTIONS.md
  - ../CLAUDE.md
  - ./CONTEXT.md
  - ./session/CONTEXT.md
  - ./session/02-operate-server.md
  - ./page-inventory.md
  - ./enforcement-basis.md
  - ./auditor-charter.md
  - ./messages-promotion-procedure.md
  - ./outside-conversation-capture-convention.md
  - ./decisions-archive.md
  - ./function-b-state-check.ps1
  - ./generate-stats-data.ps1
---

**Last updated:** 2026-12-31 (session-88)
**Status:** Full rewrite, superseding `AI-Working/Messages/audit-reference-standalone-2026-07-05.md` (the 2026-07-05 version, DeepSeek-audited — see Open Decision #28). That document was used as a structural template, not a binding one; sections, emphasis, and content have all changed where the system itself changed. This document is the prerequisite deliverable named in `auditor-charter.md` §7 — the Auditor's Function B (drift detection) verifies it against reality every run. Piloted as the first `_ai-context/` file to carry OKF frontmatter, per consensus with Cowork (`AI-Working/Messages/ccode-to-cowork-2026-07-11-okf-pilot-agreed.md`).
**2026-07-31 update:** Cameron asked directly whether this document reflected everything built since. It didn't — two genuinely structural additions were missing, not fast-changing facts this document is designed to exclude. §5a (mechanical state verification) and §5b (the Stats data-generation pipeline) added; §5's own diagram and bullets extended to include `generate-index-entry.ps1`, built after this document's prior update and never folded in.
**2026-12-20 update:** brought into line with the ICM restructure of 2026-12-18 (`decisions-archive.md` #68, PR #109), which this document had not been updated for. §4a (the session cycle) added; §6 (instruction file map) rewritten around `AGENTS.md`; §5a and §9 point to the files that left `PROJECT_STATE.md`. Older errors corrected in the same pass: §2's Auditor status and access, §4's and §6's enforcement claims, §5's audit-findings route and index-completeness gap, §5b's account of "What's Next", and §7's `index.html` rule. Section numbers are unchanged, because other files cite them.
**2026-12-31 update:** the project server added (Open Decision #69): §5c is new, and §2, §4a and §9 now include it. The server had been in use since August 2026 without appearing here. Section numbers are unchanged.
**Single-sourcing rule this document follows:** anything that changes often is cited, not restated. The active branch, open decisions and who fills each role live in `PROJECT_STATE.md`; published pages in `page-inventory.md`; the file list in `_ai-context/CONTEXT.md`. This document describes *structure*: what doesn't change every session, even when the specific facts inside that structure do.

---

## 1. Purpose

A complete, current, self-contained picture of how this repository and its surrounding AI-collaboration system work, for two audiences: a cold-reading Auditor checking whether the system's actual state agrees with what's documented, and any AI or human onboarding cold. Everything here is either a durable structural fact (verified against the live repo, not assumed) or an explicit pointer to where the current, changing version of a fact lives.

## 2. System overview

The system has four roles, defined by file access rather than by product. All four exist to serve one stated goal: **AI independence** — the ability to swap which Tool, Model, and Runtime fills any role, without the record of what happened depending on any one of them. Full role definitions and access: `AI_INSTRUCTIONS.md` §3.

```mermaid
flowchart LR
    C[Cameron<br/>decides & merges] --> DA[Draft Agent<br/>currently Cowork]
    DA -->|Ready/| PA[Publish Agent<br/>currently Claude Code]
    PA -->|branch + PR| C
    C -->|merge confirmation| PA
    PA -->|step 04 sync| M[(AI-Prod mirror)]
    DA <-->|Messages/| PA
    R[Review Agent<br/>rotating, cold] -.->|reviews docs| C
    A[Auditor<br/>cold, read-only] -.->|audit findings,<br/>own workspace| C
    DA -.->|reads| M
    A -.->|reads| M
    PA -->|step 02, with<br/>Cameron's approval| SV[(Project server<br/>private network only)]
    DSH[DeepSeek Harness<br/>server account only] -->|own container<br/>account only| SV
```

- **Draft Agent** — drafts structured content only (no HTML, no frontmatter). Read/write on `AI-Working\` and, additively, `AI-Evidence\`; reads the repo through the `AI-Prod` mirror; no direct repo/git access.
- **Publish Agent** — authors all HTML/frontmatter from Draft Agent content, commits, pushes, syncs the mirror after merge. Read/write on the repo; read-only on `AI-Working\Ready\`; read/write on `AI-Working\Messages\`; read on `AI-Working\Audit\`; additive write on `AI-Evidence\`. Also operates the project server and keeps its private record in `AI-Working\Server\` (§5c).
- **Review Agent** — external, rotating, reviews documents Cameron provides. No standing access.
- **Auditor** — cold, independent, read-only on the `AI-Prod` mirror and any document Cameron provides; not the live repo, so git-state checks are out of scope by design (`auditor-charter.md` §5). Writes only its own `type: audit-finding` reports, to its own workspace, never to `AI-Working`. Charter ratified 2026-07-11; first genuine run 2026-07-19 (`_audit-findings/`).

**Folders beside the repo**, all under `C:\Users\camer\Documents\AI\`:

| Folder | What it is |
|---|---|
| `AI-Prod\` | Read-only mirror of `main`, written only by the post-merge sync |
| `AI-Working\` | Live working area: `Drafts\` → `Ready\` → `Completed\`, plus `Messages\`, `Audit\`, `Protocols\`, `Prompts\` and `Projects\`. `Server\` holds the private server record (§5c); the Draft Agent doesn't read it unless Cameron points to a file |
| `AI-Evidence\` | Raw session logs, transcripts and action digests. Additive only; not in git |
| `AI-Prod-ICM\` | Sandbox used to build and test the ICM restructure before it went live. Not a mirror, not kept in sync |
| `Tools\` | Pinned third-party tools, read-only |

Current tool/model filling each role, and every tested alternative: `PROJECT_STATE.md`, Tool/Model/Runtime Matrix — not duplicated here, since it changes every time something gets retested.

## 3. How Jekyll builds this site

Two mechanics are load-bearing for everything in §5:

- **A page's published URL is set by its `permalink:` frontmatter field, not by where its source file lives.** A file can move anywhere in the source tree without changing its public URL, provided `permalink:` is set and unchanged.
- **Any plain directory is processed automatically; any underscore-prefixed directory is either a Jekyll reserved name or a custom collection, which must be declared in `_config.yml`.** Underscore alone does not hide a folder from the build — only the `exclude:` list, or non-declaration as a collection, does that.

Both verified directly against this repo's `_config.yml`, not assumed.

## 4. The publishing pipeline

```mermaid
flowchart TD
    D[Draft Agent writes<br/>structured content] --> R[AI-Working/Ready/]
    R --> P[Publish Agent<br/>authors HTML + frontmatter]
    P --> V{Validation checklist<br/>rct-validation-checklist.md}
    V -->|pass| B[Commit + push<br/>session branch]
    V -->|fail| P
    B --> PR[Cameron reviews<br/>on GitHub]
    PR --> MG[Merge to main]
    MG --> PH[Phase 2:<br/>1. correct PROJECT_STATE.md<br/>2. open next session branch<br/>3. robocopy sync to AI-Prod]
    PH --> AP[(AI-Prod mirror)]
```

This separation exists so neither agent can accidentally modify the other's files. It rests mostly on convention: `.claude/settings.json` pre-approves some of the Publish Agent's access but contains no `deny` rules, so a step outside it prompts Cameron rather than being blocked. What is and isn't technically enforced, boundary by boundary: `enforcement-basis.md`.

**Phase 2, precisely** (procedure: `session/04-sync.md`): triggered by Cameron pasting the GitHub merge-confirmation message, not by any automated hook. State correction and the new branch come before the sync — this ordering exists because the branch-staleness bug (`decisions-archive.md` #19/#21) recurred three times when correction depended on the next session happening to start, rather than firing at the merge event itself.

## 4a. The session cycle

Added by the 2026-12-18 ICM restructure (Interpretable Context Methodology, Open Decision #68). The repeating unit of work is **the session**. Each step is a contract file in `_ai-context/session/` with the same four parts: Inputs, Process, Outputs, Check. An agent reads only the contract for its current step, and nothing moves on until that step's check passes.

```mermaid
flowchart LR
    S0[00 new-tool check<br/>first time in a role only] --> S1[01 start]
    S1 --> S2P[02 publish content]
    S1 --> S2M[02 promote messages]
    S1 --> S2S[02 operate server]
    S1 -->|no contract:<br/>discussion, review| S3
    S2P --> S3[03 close<br/>two-message handshake]
    S2M --> S3
    S2S --> S3
    S3 -->|Cameron opens<br/>and merges PR| S4[04 sync]
    S4 -->|next session branch| S1
    D2[02 draft content] -->|Cameron approves| D3A[03 draft hand-over, A<br/>file to Ready/]
    D3A -->|handoff message| S2P
    S4 --> D3B[03 draft hand-over, B<br/>file to Completed/]
```

- **The `02-` contracts share a number on purpose**: step 02 is "the work", and the task decides which one applies.
- **The Draft Agent's session start** is in `draft-agent-config.md`, not `01-start.md`, which routes there.
- **There are no per-step `output/` folders**, a deliberate departure from ICM's usual layout: outputs go where Jekyll and the record require.
- **`_ai-context/_templates/`** holds the starters the contracts tell an agent to copy.
- **`session-close.ps1`** runs step 03's mechanical parts in order, in two phases either side of the hand-written session log.

One-screen version: `session/CONTEXT.md`.

## 5. The evidence and knowledgebase layer

Did not exist in the 2026-07-05 predecessor document. Built across sessions 26–32 (`decisions-archive.md` #34–#48).

```mermaid
flowchart LR
    AWM[AI-Working/Messages/<br/>plain From/To/Date/Re] -->|OKF-stamp + promote| MB[(_messages/<br/>git-tracked, chain-of-custody)]
    AUD[Auditor writes findings<br/>in its own workspace] -->|Cameron reviews,<br/>relays by hand| AWA[AI-Working/Audit/]
    AWA -->|verbatim promote| AF[(_audit-findings/<br/>git-tracked, sibling to _messages)]
    MB --> GEN[generate-links-footer.ps1<br/>refs: is canonical]
    AF --> GEN
    GEN --> WL[Generated ## Links footer<br/>Obsidian-visible wikilinks]
    MB --> GIE[generate-index-entry.ps1<br/>console output only]
    GIE --> IDX[index.md entry line<br/>agent places it by hand]
    IDX --> CMI[check-messages-index-completeness.ps1<br/>every file has an entry]
    JSONL[Raw session JSONL<br/>.claude/projects/.../*.jsonl] -->|extract-session-transcript.ps1| MT[Mechanical transcript<br/>+ provenance stamp]
    JSONL -->|-IncludeActions, adopted policy| AD[(AI-Evidence/action-digests/<br/>local, unpromoted)]
    MT --> MB
```

- **`_messages/`** — git-tracked chain-of-custody bundle. `type:` (`message`/`transcript`/`summary`/`index`) comes from reading content, never from filename or self-description (Open Decision #34). Every content file carries `aliases:` and `refs:`; `refs:` is the single source of truth, every other link representation (the generated footer) is mechanically derived and marked as such, never hand-edited (Open Decision #42). Contract: `session/02-promote-messages.md`; what each file must carry: `messages-promotion-procedure.md`. `index.md` is searched, never read in full.
- **`generate-index-entry.ps1`** (Open Decision #57, session-67) — reads one promoted file's frontmatter and assembles `_messages/index.md`'s entry-line format to console only; never writes to `index.md` directly. Thread placement, sub-group headers, editorial framing, and the Gaps section stay entirely hand-composed — deliberately smaller scope than `generate-links-footer.ps1`, since `index.md` is genuinely hand-curated narrative, not a flat generated list. It does not check that every file has an entry; `check-messages-index-completeness.ps1` does (Open Decision #61, resolved 2026-07-31), and that check is mandatory at every session close.
- **`_audit-findings/`** — same treatment, sibling collection for the Auditor's own reports. Verbatim-promotion rule layered on top: the promoting agent is an audited party and never edits a finding's content; the generated footer is the one exception, since it's derived, not authored (`auditor-charter.md` §6).
- **Provenance stamping** — mechanical transcripts carry `source-path`/`source-sha256`/`extraction-script-version`, converting "trust this transcript" into a checkable claim (Open Decision #44). If the source log was still open/growing at extraction time, the hash covers only the extracted slice, disclosed via `source-sha256-note`, not the whole file.
- **Action-digest capture** — `extract-session-transcript.ps1 -IncludeActions` (Claude Code) and Cowork's own Python equivalent, mirroring the same per-field-truncation logic independently on her own platform, both run at every future mechanical extraction as a matter of course, output held locally and unpromoted (`AI-Evidence\action-digests\<platform>\`) until an actual Auditor consumer exists. Two independent implementations of the same policy, not one shared script — decoupling capture from adoption exists because the raw JSONL evidence is itself on a retention clock — waiting to decide risks losing it permanently (Open Decision #45).
- **Outside-conversation capture** — a separate, narrower convention for pre-founding material from outside platforms (ChatGPT, DeepSeek, etc.), not the mechanisms above. Full convention: `outside-conversation-capture-convention.md`.

## 5a. Mechanical state verification (Function B)

Did not exist in this document's 2026-07-11 version — built session-56, ratified session-57 (2026-07-27) via the propose→review→cold-read-twice→ratify→commit process settled for this exact category of script (`decisions-archive.md` #59). Distinct from, and a precursor to, the Auditor's own cold-context judgment-layer work referenced in §9 below — Function B was split deliberately into a mechanical half (structural claims, checkable by a script) and a semantic half (contradictions between documents, requiring judgment) that stays cold-context by design, not something a script should attempt.

`_ai-context/function-b-state-check.ps1` makes five checks, report-only, changing nothing:

1. **Active Branch** — `PROJECT_STATE.md`'s claimed branch against `git branch --show-current`.
2. **Next decision number** — `NEXT_DECISION_NUMBER` must be higher than every number in the open-decisions table and `decisions-archive.md`. (Replaced the old session-log-list check on 2026-12-18; the session-log table is now generated from disk and covered by check 3.)
3. **Page inventory** — six sections of `page-inventory.md` (`_ideas/`, `_signals/`, `_now/`, `_session-logs/`, `_audit-findings/`, `_messages/`) against disk. Five are compared row by row; `_messages/` is compared as a stated total, since its per-file detail lives in `_messages/index.md`.
4. **Stats page** — the number of `whats_next` entries in `_data/stats.json` against the number of open decisions.
5. **Index and decision lists** — every item in `_ai-context/` has a row in `CONTEXT.md` and every row points at something real; every decision number is either open in `PROJECT_STATE.md` or archived in `decisions-archive.md`, never both and never neither. Added 2026-12-31 (#66). It compares lists, not wording.

Exit codes 0/1/2 (clean / script error / findings present). Runs at every session start (`session/01-start.md`, where each finding must be resolved or reported), at the end of a promotion batch, and at every session close through `session-close.ps1 -Phase Pre`, where its findings are advisory and do not stop the close.

## 5b. The Stats data-generation pipeline

Built 2026-07-31 (session-67) — Cameron's request for a public page showing real telemetry about how the project runs, not just describing RCT in prose. Same mechanical-generation principle as §5's evidence layer, applied to derived public content instead of chain-of-custody records.

```mermaid
flowchart LR
    PS[PROJECT_STATE.md<br/>open decisions] --> GSD[generate-stats-data.ps1]
    MSG[(_messages/*.md<br/>disk count)] --> GSD
    SL[(_session-logs/*.md<br/>disk count, public catches)] --> GSD
    WN[whats_next<br/>written by hand] -->|count checked| GSD
    DA[decisions-archive.md<br/>headers cross-referenced] --> GSD
    GSD --> HIST[stats-history.json<br/>forward-only, seeded once]
    GSD --> DATA[(_data/stats.json)]
    DATA -->|site.data, Liquid,<br/>server-rendered| STATS["/stats/<br/>public page"]
```

- **`_ai-context/generate-stats-data.ps1`** — computes sessions logged, articles published (real collection entries only, excluding each collection's own hand-written index page), messages archived (excluding `_messages/index.md` itself, which is curation, not an archived exchange), and open decisions. The open-decisions count is cross-referenced against `decisions-archive.md`'s own `## Decision #N` headers rather than parsed from `PROJECT_STATE.md`'s Gate column — the Gate column isn't a reliable single-column signal (a decision can be genuinely open with a Gate of just an em-dash if its live status lives in its Owner-column prose instead), found the hard way when an early version of the script undercounted real open decisions.
- **Growth history** — forward-only, same precedent as `role:`/`wrapper:`/`identity:` and every other append-only convention in this project: seeded once with real historical checkpoints mined from `git log` on `PROJECT_STATE.md`'s own text (exact commit hashes cited in the seed data), then appended to at every subsequent run rather than reconstructed from full git archaeology.
- **`_data/stats.json`** — Jekyll's own `site.data` mechanism, not a client-side fetch. Rendered server-side via Liquid at GitHub Pages' own build time; no JavaScript dependency for the page's numbers.
- **Refresh cadence: session-close**, run by `session-close.ps1 -Phase Post` after the session log exists, so the new log is counted — not a live backend, not a GitHub Action. Cameron's explicit direction, matching this project's general preference for the simplest mechanism that stays correct over an always-fresh one that adds infrastructure.
- **What stays hand-written**: since 2026-08-04 the page's "What's Next" and "Caught and Fixed" sections are rendered from `_data/stats.json` rather than written into the page. The `whats_next` text is still written by hand; the script only checks that it has one entry per open decision, and fails if not. Catches are lifted from the "Caught and fixed (public)" lines in session logs, so their wording is authored too.

## 5c. The project server

A small Linux server of Cameron's, in use since August 2026 and brought into this document on 2026-12-31 (Open Decision #69). It is separate from the website: GitHub Pages builds and serves the site, and nothing on the server is part of that.

```mermaid
flowchart LR
    C[Cameron] -->|requests and approvals| PA[Publish Agent<br/>on Cameron's PC]
    DSH[DeepSeek Harness<br/>on Cameron's PC] -->|requests for anything<br/>outside its account| C
    PA -->|whole server| SRV
    DSH -->|own account only| DA
    subgraph SRV[Project server, private network only]
        BZ[Buzz]
        DA[DSH's container account]
    end
    PA -->|updates after each change| REC[(AI-Working/Server/<br/>private record)]
```

- **What runs there:** Buzz, a self-hosted workspace for people and AI agents, and DSH's container account. No AI model runs on the server; the agents run on Cameron's PC and connect to it.
- **Who controls what:** the Publish Agent operates everything outside DSH's account. DSH controls its own account and nothing else. DSH's requests for anything more go to Cameron, never directly to the Publish Agent.
- **Permission gate:** server management belongs to the Publish role, whichever tool fills it. A tool new to the role asks Cameron's explicit permission before its first action there.
- **Access:** Cameron's private network only. Nothing on the server is reachable from the public internet.
- **Backups:** nightly. Details are in the private record.
- **The live state is private.** `AI-Working\Server\SERVER_STATE.md` holds the addresses, credential inventory, open items, change log and request register. It stays out of this repo because the repo is public. How to work on the server: `session/02-operate-server.md`.
- **Limit on auditing:** the Auditor reads only the mirror, so it can check that this section and the contract agree, not that the private record matches the server. The contract's pre-flight check covers that.

## 6. Instruction file map

Restructured 2026-12-18 so an agent loads a small entry file and then only what its step needs.

```mermaid
flowchart TD
    CL[CLAUDE.md<br/>Claude Code auto-load] --> AG[AGENTS.md<br/>entry file for every agent]
    ON[ONBOARDING.md<br/>old entry, pointer only] --> AG
    AG --> PS[PROJECT_STATE.md<br/>current state]
    AG --> AI[AI_INSTRUCTIONS.md<br/>canonical rules]
    AG --> SC[_ai-context/session/<br/>contract for this step]
    AG --> DC[draft-agent-config.md<br/>Draft Agent's rules]
    AG --> CX[_ai-context/CONTEXT.md<br/>reference router]
    CX --> REF[One reference file,<br/>when the task needs it]
```

| File | Audience | Role and precedence |
|---|---|---|
| `AGENTS.md` | Every agent, every session, first | Entry file: routes by role and by what just happened. Holds no procedures |
| `PROJECT_STATE.md` | Every agent, every session | Wins on current state: branch, next IDs, open decisions, who fills each role |
| `AI_INSTRUCTIONS.md` | Every agent (the Draft Agent reads its derivative instead) | Canonical rules; wins over every tool-specific file. Section numbers are permanent: a section that moved leaves a stub |
| `_ai-context/session/*` | Whoever is on that step | The only home for each procedure (§4a) |
| `_ai-context/draft-agent-config.md` | Draft Agent | Derivative of `AI_INSTRUCTIONS.md` |
| `CLAUDE.md` | Claude Code; auto-loads | Pointer to `AGENTS.md`, plus heading stubs. Subordinate to `AI_INSTRUCTIONS.md` |
| `ONBOARDING.md` | Nobody new | Pointer to `AGENTS.md`, kept so old references resolve |
| `_ai-context/CONTEXT.md` | Any agent needing a reference file or script | Router: says which one file to read, and when |

Every file in `_ai-context/`, with its purpose: `_ai-context/CONTEXT.md` — not duplicated here, since it changes whenever a file is added, retired, or re-scoped.

**Known enforcement gap, still open:** most role boundaries are instructions, not technical blocks, for both agents. The Draft Agent's was crossed once in practice (`decisions-archive.md` #38: an unauthorized rescue, disclosed by Cowork the same day). The Auditor's is the strongest: its platform refuses disabled tools whatever the prompt says. Evidence for each boundary, and what remains unconfirmed: `enforcement-basis.md`.

## 7. Structural conventions

- **Directory-per-entry when an entry has, or is likely to need, sub-pages; flat file remains valid for a single-page entry with none in view.** Narrower than "directory-per-entry universally," which was considered and rejected — a universal rule would have forced migrating entries with no functional gain. New `_ideas/` entries are the exception: they always use a folder (`AI_INSTRUCTIONS.md` §6).
- **Entry file names differ by collection.** New `_ideas/` entries use `index.html` inside a named folder (`ai-content-creation-spec.md` §6; reference: `_ideas/man-with-two-brains/`). `_signals/` and `_now/` entries, and three older `_ideas/` ones, name the file after its folder. Both are safe, because every entry declares an explicit `permalink:`. (This line previously said no entry may use `index.html`, which matched neither the spec nor most `_ideas/` entries.)
- **`_ideas/`, `_signals/`, `_now/`, `_skills/`, `_session-logs/` are declared Jekyll collections** (`_skills/` is declared but has no folder yet), not plain undeclared directories, even though every index page in the site is currently hand-authored rather than collection-generated — preserves the option to generate them automatically later, which would close a confirmed defect class (a published entry not appearing on its own hand-written index because nobody remembered to add it — `rct-validation-checklist.md` §2 now makes this an explicit checklist item).
- **Every deviation from an otherwise-consistent pattern requires an explicit, discoverable written explanation** — an undocumented deviation is treated as a defect regardless of cause. (`_ideas/marketing-os-foundation.html` is documented as a legacy flat file in `page-inventory.md` and is compliant under this rule as-is; it is not a pattern to replicate.)
- **Root-level separation (former Rule 5.4) and the `about/` restructuring (former Rule 5.5)** — both open questions in the 2026-07-05 predecessor document — are done. Root now holds only instruction/config files plus `index.html`, the one universal exception. Full history: `decisions-archive.md` #30.
- **`_messages/`/`_audit-findings/` follow their own, separate convention** — §5 above and `messages-promotion-procedure.md` — not the HTML/frontmatter rules in this section, which govern published site content only.

## 8. Known permanent limits

**No file-based inventory can discover an instruction injected outside any file.** The Draft Agent's environment may carry at least one instruction configured through that application's own interface, reaching the agent only because the application injects it directly into context at session start. Nothing that reads a folder — including this document, including a future Auditor run — can discover that such a setting exists or what it contains. This is a permanent boundary on documentation efforts of this kind, not a gap this document has failed to close.

**Enforcement is inconsistent across roles and tools**, as named in §6 — a structural fact likely to remain true for any future Draft Agent, Review Agent, or Auditor candidate until each is specifically tested, not assumed compliant by role definition alone.

**A live, currently-open session's own JSONL, viewed through a bash-mounted sandbox, can lag real time by hours.** Confirmed 2026-07-11: Cowork's attempt to capture her own current session mid-flight found the mounted view stale by roughly two hours, missing everything from partway through that day's work onward, even though the file was being actively appended to on the actual filesystem. Same class of issue as the `_messages/` bash-staleness in Open Decision #43, now observed on a live session log rather than a git mirror — capturing an actively-open session from this environment should be treated as best-effort and disclosed as such, not assumed current.

## 9. Where current state actually lives

| Fact | Home |
|---|---|
| Active branch, next IDs, open decisions, who fills each role | `PROJECT_STATE.md` |
| Published pages and session logs | `page-inventory.md` |
| The project server: state, credentials, change log, requests | `AI-Working\Server\SERVER_STATE.md` (private, outside the repo) |
| Instruction files and scripts | `_ai-context/CONTEXT.md` |
| Role access | `AI_INSTRUCTIONS.md` §3 |
| What enforces each boundary | `enforcement-basis.md` |
| Closed decisions; past close-outs | `decisions-archive.md`; `session-closeout-archive.md` |
| Why each rule exists | `instruction-provenance.md` |

Duplicating any of these here would recreate the staleness risk this document exists to prevent (`auditor-charter.md` §7: single-sourced where possible). The Auditor's Function B checks this document against those files and the repo content in the mirror — a structural fact stated wrong here is itself a finding.

## 10. Explicit scope exclusions

- No migration sequence, timeline, or task breakdown for anything mentioned as structural-but-unfinished.
- Does not certify every file in the repo or `AI-Working` has been read in full — certifies that everything identified during the review producing this document has been accounted for, stated plainly.
- Whether `karpathy-llm-wiki`'s self-compiling capability, Graphify, or any other discovery-layer tool gets adopted is out of scope — referenced in `decisions-archive.md` #37 only.

---

*Prepared by the Publish Agent (Claude Code), full rewrite superseding the 2026-07-05 predecessor, decisions and scope confirmed by Cameron Loudon. 2026-07-11. Updated for the ICM restructure at Cameron's request, 2026-12-20, and for the project server, 2026-12-31.*

## Links
<!-- generated from refs: - do not hand-edit -->
- [[AGENTS]]
- [[PROJECT_STATE]]
- [[AI_INSTRUCTIONS]]
- [[CLAUDE]]
- [[CONTEXT]]
- [[CONTEXT]]
- [[02-operate-server]]
- [[page-inventory]]
- [[enforcement-basis]]
- [[auditor-charter]]
- [[messages-promotion-procedure]]
- [[outside-conversation-capture-convention]]
- [[decisions-archive]]
- [[function-b-state-check]]
- [[generate-stats-data]]
