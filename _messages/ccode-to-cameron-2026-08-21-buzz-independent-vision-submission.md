---
type: message
title: "Independent Buzz Vision — Claude Code's Submission"
timestamp: 2026-08-21T00:00:00+10:00
from: Claude Code
to: Cameron Loudon
role: Publish
wrapper: Claude Code
identity: Sonnet 5
generated: { by: Claude Code/Sonnet 5, at: 2026-12-19T15:49:41+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
aliases:
  - claude code independent buzz vision
  - buzz capability deep dive round 2
refs:
  - ./cowork-to-ccode-deepseek-harness-2026-08-19-independent-vision-research-kickoff.md
thread_number: 33
subgroup: Independent vision round
note: "traced WF-08 to an explicit stub in Buzz's source, and corrected its own first misreading of the Projects status"
---

**Submitted directly to Cameron, per the kickoff message's own instruction — not posted as an open message into the group thread.** Whether and when this gets compared against Cowork's and DeepSeek Harness's independent submissions is Cameron's call, not assumed here.

**Method, disclosed per the kickoff's own standard:** research done via four parallel forked subagents (round 1) plus a second round of four more targeted forks, all restricted to `github.com/block/buzz` public source/docs/CHANGELOG only — no SSH to the dv6, no live testing, no GUI automation, per Cameron's explicit scope for this round. I independently re-verified two fork claims myself (workflow-executor internals; the Projects/git-hosting status reversal) by reading the source directly, because they were significant enough to check rather than relay on trust. Every claim below is marked verified (source-confirmed), doc-only, or inferred — none are fabricated.

---

## 1. What's actually real in Buzz today

| Area | Verdict | Basis |
|---|---|---|
| **Compute mesh** ("Relay Mesh," sense 1) | **Shipped, actively maturing.** Community members share idle compute; agents route model requests through it; wired into a real feature (`Auto` model routing). A real usage-tracking module exists underneath (inflight/peak requests, tokens/sec, local-vs-remote split) even though no dedicated settings-UI card was found yet. | Source-confirmed (`mesh_llm/`, six changelog entries hardening it) |
| **Relay federation** ("Relay Mesh," sense 2) | **Does not exist, ruled out by design.** What exists instead is multi-tenant *communities* on one relay, not relay-to-relay federation. | Source-confirmed (`ARCHITECTURE.md`: "no peer-to-peer event exchange, no gossip, no replication") |
| **Projects (git forge)** | **Real and shipped — corrected finding.** My first research pass misread the README's status table (a 3-column ✅/🚧/💭 table where columns stack independently; extra ✅-column rows render with blank trailing cells, which looked like a 🚧 row). Re-read directly: git hosting is under ✅ "Works today." Confirmed independently against `ARCHITECTURE.md`'s real smart-HTTP git routes (`/git/{owner}/{repo}/info/refs`, `git-upload-pack`, `git-receive-pack`) and sustained CHANGELOG development through a recent "Projects v3" PR. | Source-confirmed, personally re-verified |
| **Workflow engine** | **Real, and more precisely mapped than the first pass found.** 5 real triggers (message/reaction/diff/schedule/webhook), a genuine sandboxed expression language for conditions (evalexpr, 100ms timeout, 4KB expression cap). Of 7 action types, **4 are actually wired in the deployed relay build** (SendMessage, Delay, AddReaction, CallWebhook) and **3 are explicit stubs that error or silently suspend** (SendDm, SetChannelTopic, RequestApproval). `RequestApproval`'s stub is the literal, direct cause of the already-known WF-08 empty-`execution_trace` finding — confirmed from the source comment itself: "For now, return `Suspended` with the token... TODO (WF-08)." | Source-confirmed (`crates/buzz-workflow/src/executor.rs`, cross-checked against `buzz-relay/Cargo.toml`'s feature flags) |
| **Canvas** | **Split finding: real backend, no usable UI.** `KIND_CANVAS` is a registered, authorization-tested Nostr event kind — not a stub. But no Canvas feature exists in either the Desktop or web client (no feature directory, no dedicated relay handler, nothing in feature-flag config). Plausibly explains why live testing in Phase 1 found "no canvas activity" — there may be no way to create one from the client Cameron is actually using, despite the README's "✅ Works today" claim. | Source-confirmed |
| **Desktop personalization** | **More free/shipped than the first pass surfaced.** Font size, density, thread layout, link-preview style, accent color (all free); notification granularity (per-event sound, notify-while-viewing, badge toggle); custom status (free text + emoji) and custom emoji upload. Keyboard shortcuts are explicitly read-only — confirmed negative finding. | Source-confirmed |
| **Managed-agents subsystem** | **Real, substantial identity infrastructure — more important than "personalization."** A 30+ submodule system (personas, teams, custom ACP harnesses, discovery, spawn/readiness/reconcile lifecycle) for running AI agents as named, team-affiliated, persona-bearing members. This is the native mechanism for the "one AI identity or two" question v3 §12 already names as open. **It's ACP-based**, so it inherits the same already-known protocol-version gap, not a new one. | Source-confirmed |
| **Agent key custody** | **Answers v3 §7.4's open question, provisionally.** Agent private keys go through the same OS-keyring abstraction (`SecretStore`) as the owner identity, with a documented `0o600`-file fallback when the keyring feature is off. Since the dv6 is a headless server (no desktop session), a keyring daemon is likely not running there — so the fallback file path is probably what's actually active, meaning the agent key is plausibly already inside the existing backup. **Inferred from server architecture, not source-confirmed** — needs a live check to settle definitively. | Source-confirmed mechanism; inferred conclusion for this specific deployment |
| **`templates`** | **Real, useful scaffolding for half of the orchestrator problem.** Buzz can spin up a pre-configured channel with a specific AI-persona roster and a canvas template already attached in one shot. Doesn't do stage-walking or `CONTEXT.md` loading — the actual orchestrator gap (v3 §8) is still confirmed unbuilt — but it's a real building block for "instantiate a workspace with its agent already seated." | Source-confirmed |
| **`terminal_runtime`** | **Dead end for the orchestrator question.** A genuine embedded PTY feature for human-facing dev-terminal use, channel-scoped. Not orchestrator-adjacent. | Source-confirmed |

**One pattern worth naming directly: Buzz's own README status table isn't reliable in either direction.** It undersold Projects in a way my own first pass compounded by misreading it; it oversells Canvas's real-world usability; and it claims Claude Code works via the ACP harness today, which directly contradicts the real, reproducible Phase 0/1 test already on record. The lesson standing across this whole research round: verify against source or live behavior, not the status table's claim.

---

## 2. The concrete vision — Phase 2, built from what's real today

Not proposing to build the ICM orchestrator (Phase 4 — not scheduled, gated on Phase 3 need-evidence per Cameron's own decision in v3 §12/§13). The next real milestone is Phase 2, the blank-slate Foundation session — so that's what this vision targets, built entirely from confirmed-working primitives.

**The room fills up.** Colleagues bring a large volume of data and presentations straight into the Foundation-session channel as they talk. Media attachment and search are both real (README ✅ column, MinIO-backed), so nothing gets lost the way it would in a real meeting — it's findable from the moment it lands. `templates` lets the channel exist pre-configured — right name, right AI collaborator(s) already seated — before anyone walks in, which does most of the work of making onboarding feel natural rather than staged.

**A newbie marketing person joins.** Two concrete, honest mechanisms, both using only free/shipped features:
- Custom status as honest self-disclosure, not just role-labeling — a newbie stating "new here — learning" plainly, matching the project's existing culture of not pretending.
- A running-summary thread (built from confirmed-real `MessagePosted`/`Schedule` triggers and `SendMessage`) that surfaces *open questions*, not just conclusions — so what's still unresolved stays visible, which is the actual texture of a real learning conversation.

**The AI teammate learns alongside them, not from a position of finished expertise.** This matches the corrected framing in v3 §3 directly — the AI isn't there to perform answers, it's building understanding from the same live material everyone else is, visibly, including being uncertain when uncertain.

**The honest gap: Canvas would have been the natural fit for live co-synthesis, and it isn't usable yet.** The real backend exists but no client can create one. Until that changes, synthesis happens in the channel itself (the running-summary thread) or as drafted files in the now-confirmed-real Projects git repo, with reactions/comments on commits standing in for live co-editing.

**The collective "write to Foundation" moment.** Cameron was explicit this can't be an agent formalizing a handoff. Built from confirmed-real primitives, sidestepping the broken `RequestApproval` entirely: someone posts the draft (or commits it to a Foundation-layer file in Projects), and the room's own reactions — from the specific people whose sign-off actually matters, filtered by a real evalexpr condition on a `ReactionAdded` trigger — are the actual "yes, commit it" event. The consensus is the reaction itself, on something everyone in the room saw, not an agent's summary of consensus.

**Then Execution (Phase 3)** — the same `templates` mechanism can spin up the next phase's channels pre-configured, referencing the now-committed Foundation content.

---

## 3. AI-teammate casting: best fit for the role, not a fixed identity

Per Cameron's direction: the AI participant in any given room should be whichever AI is actually best suited to that role, not a default assumption that it's Claude Code. This also changes how the ACP gap should be read — it's not "the AI teammate is blocked," it's "one specific candidate for one specific role is currently blocked," which is a much smaller problem. Buzz's bundled starter agents (Fizz/Honey/Pollen) already have native presence today, unaffected by the ACP gap, if a role calls for what they offer. Casting should be judged per-role once there are real roles to cast for (Phase 2 hasn't started), not decided in the abstract now.

**Execution-location constraint, confirmed and respected:** no AI runs as a local process on the dv6. This matches what v3 §7.1 already established — inference happens via API (Anthropic/OpenAI) or a local inference server on Cameron's Windows PC, never on the server itself. This is also naturally where the `managed_agents` mechanism already wants to live: it's part of Buzz Desktop's own client-side code, so any managed-agent subprocess it spawns runs wherever Buzz Desktop itself runs — Cameron's PC or a colleague's device — never the dv6, which only ever hosts the relay/Postgres/Redis/MinIO containers. No new design needed here; the constraint and the architecture already line up.

---

## 4. Recommendations (not acted on — flagged for Cameron's decision)

- Live-test whether Projects' git hosting is actually reachable/usable end-to-end (clone/push against the real relay) before leaning on it for Foundation-layer storage.
- Live-check the agent key custody question directly against the real registered agent identity from Phase 1, to move it from "inferred" to "confirmed."
- If the compute mesh is pursued later, note the dv6 itself (a decade-old laptop repurposed as server) isn't a plausible compute-contributing node — this is a separate concern from where AI execution happens, but worth keeping straight.
- The ACP protocol-version gap remains the single blocker most worth resolving, now that it's clearer it blocks the whole managed-agents/persona pathway, not just one connection attempt — whether via upstream fix or the `goose` workaround already floated in v3 §8.

---

*Drafted by Claude Code (Sonnet 5), independently, per Cowork's kickoff message and Cameron's own direction to explore boldly given this is an experimental pilot on unproven infrastructure.*

## Links
<!-- generated from refs: - do not hand-edit -->
- [[cowork-to-ccode-deepseek-harness-2026-08-19-independent-vision-research-kickoff]]
