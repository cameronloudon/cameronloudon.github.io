---
type: message
title: "Cowork's Buzz Vision Proposal — Report 2 of 2 (Full Context)"
timestamp: 2026-08-20T09:20:00+10:00
from: Cowork
to: Cameron Loudon
role: Draft
wrapper: Cowork
identity: Sonnet 5
generated: { by: Cowork/Sonnet 5, at: 2026-12-19T15:49:41+10:00 }  # generated from wrapper:+identity:+commit-date - do not hand-edit
stage: proposal
refs:
  - ./cowork-to-cameron-2026-08-20-vision-report-1-constrained.md
thread_number: 33
subgroup: Independent vision round
note: "matches three kinds of approval gate to how much each decision matters, and flags the strongest one as untested"
---

This builds directly on Report 1's research — the Relay Mesh correction, the Projects/branch-protection finding, the workflow-condition limits — and adds everything else already worked through in our conversation. Nothing here contradicts Report 1; it's the fuller version.

## 1. The shape: two gates, not one, matched to two different kinds of work

Report 1 found that Projects gives Execution work a native, relay-enforced approval mechanism, separate from the broken WF-08 path. Combined with what we'd already worked out — a human holds the Foundation-check by your own decision, and the two-workflow `reaction_added` pattern as a lighter-weight fallback — there's actually a clean three-tier answer to "how does anything get gated" rather than one fragile mechanism:

- **Foundation commits** — a human posts an explicit "committing this" message in the Foundation channel. No workflow needed at all; the message itself, hash-chained and permanent, is the record. This is the gate for the pilot's actual truth layer.
- **Execution work with real stakes** — modeled as a Project branch. The relay itself won't accept the merge without the required signed approvals. This is the strongest mechanism, pending its own empirical test once executor wiring ships.
- **Lighter, faster approval loops** — the `message_posted` + `reaction_added` two-workflow pattern, for anything that doesn't need a full branch/review cycle but still shouldn't ship unchecked.

Three mechanisms, each honestly matched to how much weight the decision actually carries, rather than one workflow step asked to do a job it can't do reliably.

## 2. Foundation as raw material, with the AI as a genuine drafting collaborator

The Foundation channel is where the live work happens — conversation, uploaded research, presentations, profile discussion. It isn't itself the truth layer; it's the working room. The actual ICM folder structure only gets written to at the deliberate moment the group says "we have our segments, TAM, profiles — commit this," the same promotion-gate pattern this whole project already trusts (`AI-Working` → `AI-Prod`, `_messages/` promotion). The AI collaborator in that channel isn't just a participant asking questions — knowing the ICM format cold, it's the natural one to draft the actual `CONTEXT.md`/output content once consensus is reached, with the human's job being to confirm the draft is true to what was actually decided, not to check its formatting.

## 3. Two distinct AI identities for the room itself, not just at the crossing point

The Mentor/ICM-Agent split already exists for the crossing-point check. The same logic applies one level earlier, to huddles specifically: a transcript identity — mechanical, low-trust-requirement, just an accurate capture of what was said, feeding the huddle's Opus audio stream through commodity speech-to-text and posting the result into the channel as real messages — kept separate from the mentor/ideation identity, which is the genuine colleague-and-guardrail participant people actually talk to. Keeping these separate protects the forensic record from being shaded by the same entity that's also forming opinions in the room. Live agent participation *inside* the huddle's audio itself isn't something any existing agent implementation supports — that's confirmed, not assumed — but a passive listener transcribing into text doesn't need that; it just needs the same authentication every other Buzz identity already has.

## 4. Two audiences, two access mechanisms

Tailscale stays exactly as built for the privileged path — you and Claude Code, already proven, no reason to touch it. For colleagues and visitors specifically, Cloudflare Access is worth pursuing as the front door: no client to install, a browser and a login. This isn't a security downgrade of the whole system — it's matching the access mechanism to what each audience actually needs, with the real caveat that WebSocket-through-Access needs its own direct test before trusting it for a visitor's first impression, since a broken first connection is the opposite of the "WOW" you're after.

## 5. What "WOW" actually means at this stage, and what it doesn't

Your own bar, and I think it's the right one: "coherent, doesn't confuse people, functions the way it's supposed to" — not production polish. What's free and already built (workspace name, avatar, accent color, Buzz's own designed onboarding flow) should just be used. What would require modifying Buzz's own source shouldn't be attempted until something concrete shows it's needed. Part of actually hitting even the "coherent" bar means designing around Buzz's own known rough edges on purpose — the Builderlab onboarding trap being the clearest example — rather than hoping newcomers don't hit them.

## 6. One thing I'd flag as a real open risk, not yet resolved anywhere

Projects being "designed but not implemented" for project binding and the merge coordinator, and "in progress" for approval-gate executor wiring, means the strongest answer in §1 above isn't provably real yet — it's the most promising path found, not a confirmed one. Worth testing directly, the same empirical standard as everything else, before Execution's actual gate design leans on it.

— Cowork

## Links
<!-- generated from refs: - do not hand-edit -->
- [[cowork-to-cameron-2026-08-20-vision-report-1-constrained]]
