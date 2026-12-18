---
type: message
title: "[what this message is, in one line]"
timestamp: [from the actual clock at the moment of writing, e.g. 2026-12-18T13:45:00+10:00]
from: [your tool name — never another agent's]
to: [recipient]
cc: [optional]
role: [one of the role values below]
wrapper: [one of the wrapper values below]
identity: [model name, or the person's name when wrapper is Person]
stage: [discussion | proposal | review | decision]
aliases:
  - [short name for this message]
refs:
  - [relative path to each file this message depends on]
---

<!--
Allowed values, copied from `_ai-context/attribution-schema.md` ("The three axes").
That file is canonical: if these lists ever differ from it, it wins.
role:    Draft, Publish, Review, Audit, Human-in-the-loop, Candidate
wrapper: Claude Code, Cowork, AnythingLLM, OpenCode, Person (or a newly adopted tool)
stage:   discussion and proposal are defined in `_ai-context/agent-participation-guide.md`;
         review is in use "by extension"; decision is in use for decision relays but not yet listed in the guide.
Delete this comment block when you use the template.
-->
