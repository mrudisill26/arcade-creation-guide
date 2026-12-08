---
name: write-arcade-callouts
description: Draft or revise exact Arcade step titles, callouts, interactions, and placement from a demo, screenshots, video, or walkthrough.
---

# Write Arcade callout steps

Use this workflow when the user wants help with step copy, even if recording or editing is not requested. Read [the demo standards](../../standards/DEMO_STANDARDS.md) for step quality and use [the brief template](../../specs/TEMPLATE.md) as the output format. If the source is a video, also use [the video-to-Arcade workflow](../video-to-arcade/SKILL.md) to map timestamps and pauses.

## Ground the script

1. Inspect the available Arcade, screenshots, video, walkthrough, or lesson. Identify the intended audience and one concrete outcome. If the source is incomplete, draft from what is visible and mark the missing evidence; do not invent UI labels or results.
2. List the visible state before each action, the action itself, and the visible result. Keep source timestamps or references so another editor can find the moment.
3. Choose one action or useful inspection pause per step. Cut routine navigation that teaches nothing, but preserve the actions needed to reach and prove the outcome.

## Write each step

- Give the step a short, direct title. Use the product's visible label for the action when possible.
- Make the callout earn its space: explain why the action matters, give a necessary value, or point out a result. Avoid repeating the title or claiming more than the screen shows.
- Specify whether the viewer clicks a real control or advances with **Next** after reading. Name the exact target and suggest placement that keeps the control and evidence readable.
- Keep numbers, names, commands, and comparisons consistent with the source. Flag a claim for verification when the source does not prove it.
- Preserve wording the user explicitly requests. If it conflicts with visible evidence, record the discrepancy and suggest supported copy for review.

## Deliver and check

Put the ordered script in one `specs/<demo-name>.md` file based on the template, or provide the same table in the response if the user did not ask for a repo file. Read the copy from start to finish as a viewer: every instruction should refer to something visible at that moment, every result should have evidence, and the final step should make the outcome clear. If an Arcade draft is accessible and editing was requested, enter the copy, preview the full path, and update the same spec with what was verified and the edit and preview links.
