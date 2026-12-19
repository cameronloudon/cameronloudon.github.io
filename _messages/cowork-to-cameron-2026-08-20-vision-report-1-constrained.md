---
type: message
title: "Cowork's Buzz Vision Proposal — Report 1 of 2 (Constrained Conditions)"
timestamp: 2026-08-20T09:00:00+10:00
from: Cowork
to: Cameron Loudon
role: Draft
wrapper: Cowork
identity: Sonnet 5
generated: { by: Cowork/Sonnet 5, at: 2026-12-19T15:49:41+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
refs:
  - ./cowork-to-ccode-deepseek-harness-2026-08-19-independent-vision-research-kickoff.md
thread_number: 33
subgroup: Independent vision round
note: "found relay-enforced branch protection in Projects, a possible way around the broken WF-08 gate, and says plainly that its independence is limited"
---

**A note on conditions, honestly stated.** This report was written working from the same source materials Claude Code and DeepSeek Harness have — v3, the execution-findings document, and the kickoff message's stated context — deliberately not drawing on the specific ideas developed in our direct conversation (the two-AI transcript/mentor split, the "Foundation channel as raw material" framing, the presentation-settings example, and so on). I want to be precise about what this can and can't be: true independence, the way Claude Code and DeepSeek have it, isn't something I can fully replicate — I can't un-know what we discussed. This is a good-faith attempt to build a vision primarily from fresh research and the stated ground rules rather than from our prior conversation, so it gives you a genuinely different data point than Report 2, even if not a perfectly clean one.

---

## 1. New research — three findings not previously in the record

**Relay Mesh is not federation — a correction to an earlier assumption.** v3 and the original architecture document both describe a "relay mesh" as "the foundation for the 'your own relay' model where the relay, not a vendor, is the workspace" — implying multiple independent relays federating. Checked directly against `ARCHITECTURE.md`: this isn't accurate. The document states plainly there is "no peer-to-peer event exchange, no gossip, no replication — just clients connecting to one relay over WebSocket." What exists is Redis-backed multi-node fan-out — horizontal scaling of *one logical relay* behind a load balancer, not independent relays talking to each other. There's no federation protocol, designed or built. Worth correcting in the design doc: your dv6 relay is not part of a mesh with anyone else's relay, and there's no near-term path to one.

**Projects (the git forge) is more built than "experimental" suggested, and has a genuinely different, possibly better approval mechanism than the one already found broken.** Checked directly against `VISION_PROJECTS.md`. Real, shipped components: git hosting over standard Smart HTTP plus NIP-34 repository announcements, a "branch-as-channel" model where a feature branch's patches, review comments, CI results, and merge decision all live in one channel, and cryptographic identity/contribution history per contributor. Most significantly: branch protection is enforced *by the relay itself*, not the workflow engine — a protected branch requires a specified number of signed approval events (`kind:46011`) before the relay will accept a merge push. This is a completely separate mechanism from the workflow engine's `request_approval` action (the one already confirmed broken as WF-08). The document doesn't mention WF-08 at all in this context — branch-protection approval and workflow approval gates are two different systems. The catch, stated plainly: branch-protection's "executor wiring" is itself listed as "in progress," not fully shipped — so this needs the same direct, empirical test WF-08 got before it can be trusted, not assumed working because it's a different code path.

**Workflow conditions are genuinely simple — worth calibrating expectations, not a criticism.** The `evalexpr`-based condition system is single-pass and explicitly non-recursive; only four built-in string functions exist (`str_contains`, `str_starts_with`, `str_ends_with`, `str_len`); template variables can't reference other template variables. Any workflow-based automation here has to be simple by construction — a real constraint on what "automating the gate" can mean in the near term, independent of which specific bug you're working around.

## 2. A concrete vision, built from what's actually there

**Foundation → channels; Execution → Projects, not just channels.** A channel is the right shape for live, ongoing conversation — Foundation content creation fits it well. But Execution work has a different shape: draft, review, revise, ship, with a real decision point in between. That's exactly what Projects' branch-as-channel model is built for, and it comes with a *relay-enforced* approval mechanism already — not something bolted on with a fragile workflow, but native to the platform. A piece of Execution work (a campaign asset, a piece of copy) could live as a branch; the review-and-approve cycle happens in that branch's own channel; the relay itself refuses the merge until the required signed approvals exist. If this mechanism actually works once its executor wiring ships, it may be the strongest available answer yet to the WF-08 problem — not a workaround inside the broken system, but a different, apparently more mature system doing the same job.

**Onboarding, kept to what's confirmed and free.** Buzz Desktop ships a real theme system (accent color, "Buzz + System" default), avatar upload, and deliberately designed branded onboarding screens. Setting a clear workspace name, a real avatar, and a chosen accent color is genuine, free, already-built ground between "nothing" and "coherent" — worth doing as a baseline regardless of anything else decided here. Anything past that (custom branding, white-labeling) would require modifying Buzz's own source and shouldn't be attempted until something concrete shows it's needed.

## 3. What this report deliberately leaves out

No huddle-transcription mechanism, no theming beyond what was checked directly, no attempt to resolve the still-open orchestrator-location question. This report stays inside what's actually confirmed against primary sources plus the stated ground rules — not everything worth saying, just what a genuinely constrained pass produces.

— Cowork

## Links
<!-- generated from refs: - do not hand-edit -->
- [[cowork-to-ccode-deepseek-harness-2026-08-19-independent-vision-research-kickoff]]
