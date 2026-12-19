---
type: reference
title: "Session step 03 — Draft hand-over and close-out (Draft Agent)"
aliases:
  - draft handover contract
  - 03 draft handover
refs:
  - ../draft-agent-config.md
  - ./02-draft-content.md
---

**Who:** Draft Agent. **When:** (A) Cameron has approved a draft, or (B) Cameron reports a merge.

---

## What "move" means

Every "move" instruction in this contract means the same operational thing: the file exists at the destination and does not exist at the source, verified by listing both folders afterward.

If your tools have no native move/rename operation, perform this as two explicit steps, in this order:
1. Write the file to the destination folder.
2. Remove the file from the source folder.

Then list both folders and confirm: present at the destination, absent from the source. Do not report a move complete until both are verified. Reading "move" as "write to destination" only, with no removal step, has already caused a real incident — a file left sitting in both `Ready/` and `Completed/` at once, undetected until Cameron checked the folders directly. See Open Decision #60 in `_ai-context/decisions-archive.md`.

---

## Before approval: review by the Publish Agent

If Cameron wants the Publish Agent's review before he approves, put a full copy of the draft in a `Messages\` file for it; the Publish Agent does not read `Drafts\`. Consensus happens there, and the final version is agreed between Cameron and the Draft Agent (Cameron's decision, 2026-12-20).

---

## A. After Cameron approves the draft

**Inputs:** the approved draft in `C:\Users\camer\Documents\AI\AI-Working\Drafts\`; its completed self-check (shown to Cameron at the approval step); the template `C:\Users\camer\Documents\AI\AI-Working\Prompts\publish-handoff-template.md`.

**Process:**
0. Search the approved draft for `[ASK CAMERON`. If any marker remains, stop and resolve it with Cameron first. A draft with a marker left in it never goes to Ready.
1. Move the draft file from `C:\Users\camer\Documents\AI\AI-Working\Drafts\` to `C:\Users\camer\Documents\AI\AI-Working\Ready\`. Output the new file path.
2. Before writing the handoff, list the contents of `C:\Users\camer\Documents\AI\AI-Working\Messages\` to confirm the folder exists. If the listing fails or returns an error: do not write, do not create a new folder, report the exact path you attempted to Cameron and stop.
3. Output this line exactly before writing: "Writing handoff to: C:\Users\camer\Documents\AI\AI-Working\Messages\[filename]" — use the path from step 2, not a reconstructed one.
4. Write the handoff from the template and save it to `C:\Users\camer\Documents\AI\AI-Working\Messages\` as `[your short name]-to-ccode-[date]-[topic].md`, starting from `_ai-context/_templates/claude-code-prompt.md`'s PowerShell block. It must include the completed self-check and this exact line: "Draft file: C:\Users\camer\Documents\AI\AI-Working\Ready\[filename]"
5. Tell Cameron the file is in `C:\Users\camer\Documents\AI\AI-Working\Ready\` and the handoff message is ready. Cameron tells the Publish Agent to read the Messages/ file — no copy-paste required.

**Outputs:** the draft in `Ready\`; one handoff file in `Messages\`.

**Check:** `Drafts\` and `Ready\` listed (draft present in Ready, absent from Drafts); the handoff exists at the exact path printed in step 3.

---

## B. Phase 2 — after the Publish Agent has committed and Cameron has merged

Cameron will paste: "Pull request successfully merged and closed"

When you receive this:
1. Wait for the Publish Agent to confirm AI-Prod is synced
2. Verify the published content is visible in `C:\Users\camer\Documents\AI\AI-Prod\`
3. Move the file from `C:\Users\camer\Documents\AI\AI-Working\Ready\` to `C:\Users\camer\Documents\AI\AI-Working\Completed\`
4. Output the new file path
5. Confirm to Cameron that the workflow is closed out

**Check:** `Ready\` and `Completed\` listed; the file present in Completed, absent from Ready.

## Links
<!-- generated from refs: - do not hand-edit -->
- [[draft-agent-config]]
- [[02-draft-content]]
