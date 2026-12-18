# Red Hat interactive experience guide

Use this repo with your AI agent to plan or create Red Hat interactive experiences. So far, it has mainly been used with Codex to turn source material into Arcade demos by recording browser workflows and editing the captured steps. You can also use it earlier in the process to choose what viewers should learn, write callouts, or plan a storyboard before recording.

## How to use it

This repo uses agent skills, which are step-by-step instructions stored in `SKILL.md` files. [AGENTS.md](AGENTS.md) tells your agent which skill or planning guide to read based on your request. Your agent can read the Markdown files directly, so you can use them without installing a plugin.

1. **Give your agent the repo.** Open it as a workspace or share the repo link if your agent can browse it. In a chat without repo access, attach `AGENTS.md`, the relevant skill or planning guide from the table below, and any files it links to.
2. **Share your source and goal.** Provide a lesson, video, screenshots, slides, or a walkthrough. Say who the demo is for, what they should be able to do afterward, and whether you want a plan, a script, or an Arcade draft.
3. **Review the brief.** Ask your agent to use the [demo brief template](specs/TEMPLATE.md) and [demo standards](standards/DEMO_STANDARDS.md). For a recorded draft, the agent needs access to the browser workflow, recorder, and Arcade editor.

> Read `AGENTS.md`, then open and follow the skill or planning guide it points to. Use [source material] to make [a plan, script, or unpublished Arcade draft] for [audience]. By the end, viewers should be able to [one concrete outcome]. Use the demo brief template. Tell me what you verified and what still needs review.

## Skills and workflows

| Start with | Workflow | What you get |
| --- | --- | --- |
| Screenshots or an existing demo | [Write callouts](skills/write-callouts/SKILL.md) | Step titles, captions, click targets, and what each screen should show |
| A video | [Turn a video into a demo](skills/video-to-arcade/SKILL.md) | A timestamped storyboard or previewed draft |
| Slides, diagrams, or an architecture article | [Explain an architecture](skills/architecture-to-arcade/SKILL.md) | A walkthrough that shows how the system works |
| A live product or a hands-on lesson | [Record an interactive demo](skills/create-interactive-demo/SKILL.md) | A recording plan or previewed draft |
| A press release | [Plan from an announcement](specs/press-release-to-interactive-experience.md) | A concept and walkthrough for review |
| Metrics from existing demos | [Compare demo performance](skills/analyze-arcades/SKILL.md) | A comparison and ideas to test |

To try the planning workflow without an Arcade account, use the [practice walkthrough](examples/notification-settings.md). To compare published demos, give your agent the date range, the metric you care about, and access to your Arcade Insights data or a scoped export.

## Use a specific version

Open the repo at a release tag and tell your agent which version to use. Keep your demo briefs in your own workspace or fork so you can choose when to update the guide. Check the [changelog](CHANGELOG.md) for changes to workflow paths, instructions, or the brief template before upgrading.

## Contribute

See the [contribution guide](CONTRIBUTING.md) for how to improve a workflow or add a practice example.

## Arcades made with this guide

- [Analyze package coverage with Red Hat Lightwell Lens](https://www.redhat.com/en/interactive-demo/analyze-package-coverage-red-hat-lightwell-lens)

See [Published Arcade demos](examples/published-demos.md) for the learner outcomes and what to look for in each example.
