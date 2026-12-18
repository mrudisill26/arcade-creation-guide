# Practice walkthrough for weekly email summaries

This example uses a fictional app. The source notes below contain everything you need to draft and review the callouts.

## Try it with your agent

> Read `AGENTS.md` and use the source notes I provide to draft a three-step callout script for a new user. The viewer should finish able to turn on weekly email summaries and confirm the setting was saved. Show the starting and saved states. Use the demo brief template and return the script in chat so I can compare it with the worked example.

Paste the source notes below with the prompt, then compare the result with the worked brief. Check whether the steps use visible labels, identify the click targets, and point to evidence that the setting was saved.

## Source notes

1. The **Notifications** page is open. **Weekly email summary** is off and **Save changes** is disabled.
2. The user switches **Weekly email summary** on. **Save changes** becomes available.
3. The user clicks **Save changes**. The same page shows **Weekly email summary** on and the confirmation **Notification settings saved**.

## Worked brief

Based on the [demo brief template](../specs/TEMPLATE.md) and the [callout workflow](../skills/write-callouts/SKILL.md).

- **Status** — Scripted.
- **Requested deliverable** — Three-step callout script.
- **Audience** — New users updating their own notification preferences.
- **Outcome** — Turn on weekly email summaries and confirm the preference was saved.
- **Source material** — The three fictional observations above.

| Step | Source moment | Visible screen and evidence | Viewer action | Interaction target and placement | Title | Callout copy | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Source note 1 | Notifications page with **Weekly email summary** off | Turn on the setting | Hotspot on the **Weekly email summary** switch. Keep its label and state visible. | Turn on weekly summaries | Use this setting to opt in to the weekly email summary. | Show the starting state. |
| 2 | Source note 2 | The switch is on and **Save changes** is available | Save the setting | Hotspot on **Save changes**. Keep the switch and its label readable. | Save your preference | Click **Save changes** to apply the setting. | Keep the enabled button visible. |
| 3 | Source note 3 | The same switch is on and **Notification settings saved** is visible | Inspect the confirmation | Place the callout near the confirmation without covering it. End on this screen. | Confirm the setting was saved | Look for **Notification settings saved** with **Weekly email summary** still on. | The confirmation supports the saved preference. |

## Production and review

- **Verification** — Checked the labels, actions, and saved state against the fictional source notes.
- **Handoff** — Script for practice. Arcade recording and preview would require a product environment and draft.
