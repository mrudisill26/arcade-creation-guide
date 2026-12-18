# Arcade creation guide

Write a demo script, plan a storyboard, or build an interactive demo in Arcade. The guide works on its own or as instructions for an AI assistant. It also includes a workflow for comparing demo performance.

## Get started

1. **Start with an example.** Open a [published Arcade](examples/published-demos.md) to see what the viewer does and what result they see. Try the [practice walkthrough](examples/notification-settings.md) to turn source notes into a demo script.
2. **Pick a workflow.** Use the table below to find the guide for your source or goal.
3. **Start a brief.** Copy the [demo brief template](specs/TEMPLATE.md) when you’re planning a new demo. Keep the source, script, and review notes in that file as you work.

| Start with | Workflow | What you get |
| --- | --- | --- |
| Screenshots or an existing demo | [Write callouts](skills/write-callouts/SKILL.md) | Step titles, captions, click targets, and what each screen should show |
| A video | [Turn a video into a demo](skills/video-to-arcade/SKILL.md) | A timestamped storyboard or previewed draft |
| Slides, diagrams, or an architecture article | [Explain an architecture](skills/architecture-to-arcade/SKILL.md) | A walkthrough that shows how the system works |
| A live product or a hands-on lesson | [Record an interactive demo](skills/create-interactive-demo/SKILL.md) | A recording plan or previewed draft |
| A press release | [Plan from an announcement](specs/press-release-to-interactive-experience.md) | A concept and walkthrough for review |
| Metrics from existing demos | [Compare demo performance](skills/analyze-arcades/SKILL.md) | A comparison and ideas to test |

Use the [demo standards](standards/DEMO_STANDARDS.md) to plan and review the steps, callouts, visuals, and product claims. Building a draft requires access to the source material, the Arcade editor, and any product or recorder needed for the workflow.

## Use the guide with an AI assistant

Open this repo in your assistant’s workspace, or give it the repo link if it can open links. In a chat without repo access, attach [AGENTS.md](AGENTS.md), the workflow you picked, and the local files it references. Then attach your source material and adapt this prompt.

> Read AGENTS.md and follow the workflow for my source. Use [source material] to make [a script, storyboard, or unpublished Arcade draft] for [audience]. By the end, viewers should be able to [one concrete outcome]. Use the demo brief template. Tell me what you verified and what still needs review.

For performance analysis, give the assistant the date range, the metric you care about, and access to your Arcade Insights data or a scoped export. The [analysis guide](skills/analyze-arcades/SKILL.md) explains how to pair metrics with a review of the actual demos.

## Contribute

See the [contribution guide](CONTRIBUTING.md) for how to improve a workflow or add a practice example.
