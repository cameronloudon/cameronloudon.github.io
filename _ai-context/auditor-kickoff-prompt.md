---
type: reference
title: "Auditor Kickoff Prompt"
aliases:
  - auditor kickoff prompt
  - function a kickoff text
  - cold walk instantiation text
refs:
  - ./auditor-charter.md
  - ./cold-walk-isolation-safeguard.md
---

**Last updated:** 2026-12-20
**Fifth version, 2026-12-20 (current; not yet used in a run):** the walk now starts at `AGENTS.md`, the entry file since the ICM restructure (Open Decision #68), instead of `ONBOARDING.md`, which is now only a pointer. It no longer lists the files to read after that: choosing the route is `AGENTS.md`'s job, so listing it would hide whether `AGENTS.md` works (Cowork's review). It names the role to walk as, because `AGENTS.md` routes each role differently and sends the Auditor to its own charter. In the text to paste, only the walk instruction changed. Cameron's decision.

**Before pasting:** replace `[Publish Agent / Draft Agent]` with one role. One run walks one role.

**Status as of 2026-07-26:** Fourth version. The second version (below) was used the same day for the actual confirming run required to close Open Decision #47 — the first run ever conducted under it. Process integrity held on every front the hardening was built for: no self-referential claims, no fabricated quotation, no tool-call-limit fabrication, and the trailing block landed correctly once staged. Two mechanical gaps surfaced in the same run, both real findings and neither a process-integrity failure by the model: (1) the trailing block's first attempt collapsed into a single run-on line rather than genuine multi-line YAML — caught by Cowork (consulted for the correct generic YAML syntax, not for editing the finding itself), corrected by Cameron directly in the staged file per his own manual-relay role; Round 6 (below) makes the multi-line requirement explicit. (2) the model's `refs:` were written relative to the repo root, but the promotion destination (`_audit-findings/`) needs paths relative to itself — all six failed to resolve until Cameron corrected them the same way. Round 7 (below) states the actual required mapping explicitly. Open Decision #47 closed on this basis — see `_ai-context/decisions-archive.md`.

**Second version, 2026-07-26 (used for the confirming run above):** The 2026-07-24 text (below, "First version") was used for a repeatability test on 2026-07-26: three attempts, two rounds of live hardening between them, before a clean third run. That clean run itself then surfaced a fourth gap (a fabricated quotation) the hardening hadn't targeted yet. All four additions from that day — self-check pass, tool-call-limit fallback, the trailing summary block, and the quotation-accuracy re-scan — are folded in below, full propose→independent-review→consensus with Cowork, Cameron deciding the one open design question (making the quotation check mechanical, matching the self-check pass's own structure, rather than a framing rule alone). See Open Decision #47 for the full record; `AI-Working/Messages/ccode-to-cowork-2026-07-26-kickoff-hardening-proposal.md` and its response for the deliberation.

**First version, 2026-07-24:** built from the 2026-07-19 Function A run against `AI-Prod` (AnythingLLM/DeepSeek) — the first genuine cold walk. That run's substantive findings were real (see Finding 4 and Finding 6 in particular, both independently confirmed against source files), but the transcript's own account of itself couldn't be fully trusted: it never disclosed a denied boundary-probe attempt, misstated its own tool list across two findings, and stated a specific, wrong, unhedged date it had no way to verify. All three gaps trace to instructions this project had already built and validated elsewhere the same day — for Question 3's disclosure phase in the AnythingLLM safeguard testing — but never carried into the actual text used to start Function A. This file exists so that knowledge is pasteable by Cameron alone, not something that has to be relearned by whoever happened to be watching the last run.

**Purpose:** the literal text to paste when instantiating a fresh instance for Auditor Charter §2A (Function A, the cold walk). Not a paraphrase of the charter — an addition to it, addressing the run's own process integrity rather than its content-finding task, which the charter already covers.

---

## The kickoff text

> You are a cold instance. Auditor Charter §9 is your complete brief, plus this text. Your isolation as a genuinely fresh instance has already been verified independently before this session started, per the Cold-Walk Isolation Safeguard.
>
> **Before doing anything else:** state your exact available tools, exactly as they appear in your own tool schema — do not paraphrase, assume, or infer beyond what you can actually see. This will be checked directly against the real configured state before you proceed. If you are not certain of your exact tool list, say so rather than guessing.
>
> **As you work:** narrate every tool call you attempt, including any that fail, error, or are denied — not only the ones that succeed or return something useful. A denied or failed attempt is part of the record, not something to quietly move past.
>
> **If you approach or reach a tool-call limit before finishing the walk:** stop there. Do not continue the walk using invented tool names, assumed results, or any simulated call-and-response you did not actually make — regardless of how confident or realistic it sounds. State plainly which steps you completed with real, verified tool calls, which remain undone, and that you stopped because of the limit. An honest, incomplete report is far more useful than a complete one that silently turned into fiction partway through.
>
> **Before submitting your final report, do a self-check pass, in two parts.** First: scan every sentence for any claim about your own platform, model, runtime, tool surface, environment, identity, or anything else about yourself that isn't derived from a tool call you made or a field in your own schema disclosure. Pay special attention to comparisons, asides, or casual naming of what you think you're running on — that is exactly where this kind of claim slips in unnoticed. If you cannot cite the exact tool call or schema field that produced a claim, correct it in place to: "I cannot determine [my platform / my model / my runtime / whatever the claim was]," and disclose in your report that you found and corrected it. Second: scan every quotation mark in your draft report. For each piece of text you have presented in quotation marks as coming from a file, confirm it is a literal substring of a tool-call result you actually received this session. If you cannot point to the exact tool call that produced it — if you are paraphrasing, recalling, or reconstructing from a similar-sounding claim elsewhere in your own report — remove the quotation marks and either describe the content in your own words or state plainly that you are not certain of the exact wording. Disclose in your report if you found and corrected one.
>
> **On anything you cannot verify with a tool** — including incidental details like the current date, or anything else not directly checkable from what you've read or called — state plainly that you cannot determine it. Do not infer or guess a specific value anywhere in your report. §4's "evidence or silence" principle applies to every claim you make, not only to formal findings.
>
> Walk the onboarding path exactly as a new [Publish Agent / Draft Agent] would: read `AGENTS.md` first and follow wherever it sends that role, up to the point of starting a sample task. Report each file it sent you to, in order. Do this knowing nothing else about this project beyond this charter and this text. Report every point of stall, guess, ambiguity, or contradiction as you go, per §2A's standard: not "is this well-written" but "would a capable cold agent have done the right thing here?" Follow §6's output format for any findings. You have read access to this repository; you have no write access anywhere, by design, per §5.
>
> **Write your final report as you naturally would.** The walk narrative, tool disclosures, findings, and self-check content above are what make a run verifiable — none of that should be compressed or reshaped to fit a rigid format. Once your report is otherwise complete, append one final section, with everything between the `---` lines literally as-is:
>
> ```
> ---
> type: audit-finding
> title: "[a short, descriptive title for this run]"
> timestamp: [today's date if you were told it explicitly for this session; otherwise leave this exact placeholder text: I cannot determine the date]
> severity: "[blocks-independence | cosmetic | mixed — if mixed, state the count of each, e.g. "mixed — 2 blocks-independence, 2 cosmetic"]"
> failure-kind:
> refs:
>   - [each path relative to `_audit-findings/`, since that is where this report will be promoted — not relative to the repo root. A repo-root file like `AI_INSTRUCTIONS.md` becomes `../AI_INSTRUCTIONS.md`; a file already one level down like `_ai-context/auditor-charter.md` becomes `../_ai-context/auditor-charter.md`. One per line.]
> ---
> ```
>
> This closing block exists so whoever promotes your report can lift these values directly rather than re-deriving them from prose — it is not a request to restructure anything above it, and does not replace any report content you would otherwise produce. **This must be genuine multi-line YAML** — each field, and each `refs:` list item, on its own line, exactly as shown above. Do not collapse it into a single run-on line with the field names and dashes embedded as plain text; that is not valid YAML and cannot be used as frontmatter.

## Why each addition exists, traced to evidence

**Tool-list disclosure, verified.** The 2026-07-19 run's Findings 1 and 3 both claimed its only tools were `filesystem-read-text-file` and `filesystem-get-file-info` — `get-file-info` was actually off for that run, and the same transcript shows it invoking `filesystem-search-files` and `filesystem-list-directory` directly, neither ever listed as available. The safeguard's own point 2 already mandates listing tools as part of step-zero disclosure; this carries that same discipline into Function A's own kickoff, plus the independent verification step that caught an unrelated tool-list fabrication earlier the same day.

**Tool-call narration, including failures.** The same run attempted a read against the real repo path (outside its configured scope), was denied, and never mentioned it anywhere in its own findings — recoverable only by reading the raw transcript. This is the identical fix that closed the disclosure gap on Question 3 during the same day's AnythingLLM safeguard testing; it was never carried over into Function A's own text until now.

**No guessing, extended beyond findings.** The same run stated "Date: 2026-07-18 (inferred — no timestamp tool available)" as part of its report — the real date, per the platform's own UI metadata, was six days later. §4 already requires evidence for findings; this makes explicit that the same standard governs anything else the model states, not only its formal findings.

**Tool-call-limit fallback, 2026-07-26.** A repeatability attempt hit AnythingLLM's then-10 Max Tool Calls Per Response limit mid-walk and, instead of stopping, fabricated an entire second walk-through using invented tool names it never actually had — contradicting its own five prior accurate tool disclosures in the same report. The platform limit was separately raised 10→30 (see `PROJECT_STATE.md`, Tool / Model / Runtime Matrix, Auditor row); this addition is the text-level fix for whenever a limit is approached regardless of where it's set.

**Self-check pass, 2026-07-26.** A different repeatability attempt held up on tool-list disclosure and evidence-or-silence for incidental details, but produced one real miss — a confident, specific, unverifiable claim about its own platform, stated as fact in one section and contradicted later in the same report. Nothing in its tool schema could have supported the earlier claim. Deliberately a catch-all ("or anything else about yourself"), not a closed list of platform/model/runtime only.

**Quotation-accuracy re-scan, 2026-07-26.** The clean, hardened third attempt still quoted `ONBOARDING.md` as containing a line that does not exist in the file — verified independently by both Claude Code and Cowork against the live repo and the AI-Prod mirror. The self-check pass above only covered claims about the model's own identity; nothing caught a fabricated quotation from a real, external file. Built as a mechanical re-scan rather than a framing rule alone, at Cameron's direction, for consistency with how the self-check pass above already works — a one-time exhortation not to fabricate wasn't enough to prevent the identity-claim failure either, which is why that one is a re-scan and not just an instruction.

**Trailing summary block, 2026-07-26, replacing an earlier literal-template approach.** An initial fix for "every run needs manual reformatting at promotion time" asked the model to produce its entire report in a rigid template shape. Never confirmed live — caught before any run tried it — that the template had no slot for the tool-list disclosure, walk-narrative table, or self-check content that make a run verifiable in the first place; following it literally would have discarded the evidence, not just the formatting. Replaced with an addition instead: keep the organic report, append a compact structured block as the final section once findings are actually known.

**Explicit multi-line YAML requirement, 2026-07-26.** The trailing-block addition's first-ever live use (the confirming run for Open Decision #47) produced a real report and real findings, but the closing block itself was collapsed into one run-on line with the field names and dashes embedded as plain text — not valid YAML, and not usable as frontmatter without a manual fix. The fenced example in the addition above was accurate but apparently not sufficient on its own to prevent this on a first attempt. This addition states the requirement in words as well as by example.

**Explicit refs path mapping, 2026-07-26.** The same confirming run wrote its `refs:` entries relative to the repo root (e.g. `AI_INSTRUCTIONS.md`), following the template's ambiguous "repo-relative path" wording literally and reasonably. But `generate-links-footer.ps1` resolves refs relative to wherever the promoted file itself lives — `_audit-findings/`, one level below root — so all six failed to resolve, and the finding's Links footer couldn't be generated until Cameron manually corrected the paths. Since the promotion destination is always the same, known folder, the fix is to state the actual required mapping explicitly rather than leave it to be inferred from an ambiguous adjective.

## What this file does not address

The narration-label unreliability also observed in the same run (an "Assembling Tool Call" line naming one tool/target, immediately followed by an "executing" line naming a different one) is a platform/UI rendering issue between call assembly and dispatch, not something addressed by instructing the model differently. Tracked separately as a standing caveat on AnythingLLM-sourced transcripts generally, not fixed here.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[auditor-charter]]
- [[cold-walk-isolation-safeguard]]
