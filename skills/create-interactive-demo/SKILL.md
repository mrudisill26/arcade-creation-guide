---
name: arcade-create-interactive-demo
description: Create a draft interactive Arcade by carrying out a learning path in a signed-in browser environment, recording the real actions, editing the steps, and previewing the result.
---

# Create a draft interactive Arcade

Use this workflow when the user provides a learning path or other browser-based instructions, a live environment URL, and the project or account to use. Read [the demo standards](../../standards/DEMO_STANDARDS.md). Keep the demo brief and step script in one file based on [the template](../../specs/TEMPLATE.md). Apply the user's requirements and the source lesson to the named environment; do not assume a particular product.

## Prepare

1. Read the lesson and relevant linked source material. Inspect the signed-in live environment and named project or account before changing resources.
2. Identify the actions to capture, the expected successful result, and any cleanup. Note differences between the lesson and the live environment.
3. Decide where the demo should begin, what starting state matters, and how to show success.
4. Draft the step script with the visible evidence, one viewer action per step, and proposed callout copy. Update it when the recorded UI differs from the plan.

## Record the real workflow

1. Start Arcade's **Record Interactive Demo** recorder in a supported browser and verify that it is recording before creating or changing resources.
2. Perform the lesson in the live browser environment using the controls available to the current AI harness or a human operator, so Arcade captures the actions. When the lesson uses a CLI, use a browser-based terminal if the environment provides one and it satisfies the lesson.
3. Capture the successful result before any cleanup. Stop the recorder and confirm the captured draft opens in Arcade's web editor.

If the harness cannot operate the browser or Arcade editor, complete the brief and step script and provide a concrete handoff for a human operator. If a required action cannot be performed in the browser, record what can be shown and report the gap. Do not silently change resources outside the recording or present an unrecorded action as a captured step.

## Edit the captured draft

1. Inspect the full sequence in Arcade's web editor. Compare it with the source lesson and the expected outcome.
2. Keep steps that teach the outcome. Remove idle waits, mistakes, repeated clicks, and navigation that adds no useful context. Trim video scenes and split steps with more than one meaningful learner action.
3. Add short action titles and captions where they help. Position hotspots and captions so the learner can see the relevant control, value, and result. Show a before and after state when the change would otherwise be hard to recognize.
4. Inspect screenshots and video for sensitive information. Remove, mask, or rerecord exposed material. Do not edit away a required action or imply an outcome that the recording does not show.
5. Update the same step script with the final copy, interaction targets, and any changed sequence.

## Review and hand off

1. Preview from the opening through the final step as a learner. Test each interactive transition, including the first and last steps.
2. Confirm that instructions match the visible actions, the expected result is clear, and no step is missing, duplicated, or out of order. Fix issues and replay affected steps.
3. Leave a requested draft unpublished. Add edit and preview links, verification results, and material differences from the lesson, substitutions, incomplete steps, or capture limitations to the demo brief. Give the user the draft link and a concise handoff.

Use the live environment for the demo and the source lesson or repository for instructions and sample material. Do not substitute an unrecorded resource change for a browser action the learner is meant to see.
