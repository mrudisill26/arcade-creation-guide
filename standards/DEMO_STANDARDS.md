# Interactive Arcade demo standards

These standards apply to Arcade step scripts, storyboards, and draft interactive demos. The source may be a lesson, video, existing Arcade, or live product workflow. Ground the steps in that source and in the screens or assets actually available. For a live recording, the environment determines the actions and results shown. The user's instructions for a particular demo take precedence over this baseline.

## Plan the learner's path

- State one outcome the learner should be able to recognize at the end. Include only actions that explain or achieve that outcome.
- Give the learner a brief reason to care about the task before the walkthrough when the benefit is not obvious. Move into the product quickly; use a diagram or scenario only if it makes the following action easier to understand.
- Follow the source's order when it matters. If a live environment requires a different route, show the route actually taken and disclose the difference at handoff.
- Start at a useful point of context, such as the relevant project or page. Do not make sign-in, navigation detours, or setup waits part of the demo unless they teach a required action.
- When the outcome is a change to an existing resource, show the relevant starting state and return to the same field or view afterward so the learner can see what changed.
- End on visible evidence of success: the created resource, completed task, or expected output. In a live recording, capture this before any cleanup. Include cleanup only when it is part of the learning objective and the user wants it shown.

## Make each step teach one thing

- Use one meaningful learner action per interactive step. Split steps that require separate decisions or distinct clicks. Combine routine navigation only when it does not hide a choice the learner needs to understand.
- Put the hotspot on the actual control or field used in the recording. Keep it clear of nearby controls, and check that it still makes sense when the step is replayed.
- Place captions near the action they explain without covering the control, value, or result the learner needs to inspect. Use focus or zoom only when it improves readability and preserves enough context to locate the action.
- Give each step a short action title. Use a caption only when it adds the reason, a necessary value, or the expected result. Write in direct, plain language and use the product's visible labels.
- Use exact names and values when they are needed to repeat the lesson. Avoid demo-specific credentials, tokens, personal data, and disposable account details in captions.
- Explain an important result in the step where it appears. Do not leave the learner to infer success from a brief status change or a later screen.

## Use video where motion matters

- Keep a video scene when typing, dragging, scrolling, or a changing result is needed to understand the action. Prefer an interactive screenshot step when a click and its target are enough.
- Trim video to the relevant action and result. Remove idle waits, loading screens, mistakes, repeated clicks, and cursor wandering. Split a long scene when it contains more than one decision.
- Make text and controls readable at the normal viewing size. If the needed detail is too small, use a tighter capture or an appropriate editor treatment without hiding surrounding context required to understand the action.

## Protect the captured environment

- Inspect screenshots and the full length of video scenes for credentials, tokens, personal information, sensitive URLs, notifications, and unrelated account or project data. Remove, mask, or rerecord exposed material before sharing the draft.
- Keep the shown project, names, values, and outcome consistent across steps. Remove incidental errors and stale states that would mislead the learner. Do not edit away a required step or imply that an action succeeded when it did not.
- For a live workflow, use the real recorded actions. If a required action could not be captured in the browser, identify the gap at handoff rather than presenting a simulated completion. Label reconstructed or illustrative scenes accurately.

## Review before handoff

Preview the complete demo from the first step through the final result. Check:

1. The opening identifies the task and the starting context without unnecessary setup.
2. Every title, caption, hotspot, and video scene matches the action shown.
3. Interactive transitions work and no step is missing, duplicated, or out of order.
4. The result is visible long enough to recognize and agrees with the source's supported outcome.
5. Text is readable, sensitive information is absent, and the last step provides a clear stopping point.

Fix issues found in the preview and run through the affected steps again. Leave a requested draft unpublished. At handoff, provide its draft link and briefly disclose material differences from the source, substitutions, incomplete steps, or capture limitations.

## Optional presentation elements

Opening slides, outros, logos, colors, and other brand treatments need approved content or assets. Add them when the user specifies them for a demo or they are established as a shared standard. Keep the default demo focused on the recorded task and its result.
