# Arcade quick starts

Clone this repo, open it in any AI assistant or editor, and describe the Arcade help you want. The guidance is plain Markdown: [AGENTS.md](AGENTS.md) routes the request, `skills/` describes workflows, [demo standards](standards/DEMO_STANDARDS.md) define quality, and [the demo brief template](specs/TEMPLATE.md) holds the source of truth for one demo. The workflows do not require a particular AI model or harness.

For a worked example, read [how an architecture repository became an interactive Arcade draft](architecture-repo-to-arcade.md).

The [product messaging and brand guide](messaging/README.md) helps the assistant choose product names, positioning, and visual references automatically from the demo's subject.

## Pick a starting point

| I want help with… | Read | Ask for |
| --- | --- | --- |
| Writing or improving callout steps for an existing demo | [Write callouts](skills/write-callouts/SKILL.md) | A step script with exact copy, placement, and evidence |
| Learning from your best performing Arcades | [Analyze Arcade performance](skills/analyze-arcades/SKILL.md) | A ranked comparison of metrics and observed demo structure |
| Turning a video into an interactive Arcade | [Video to Arcade](skills/video-to-arcade/SKILL.md) | A timestamped storyboard, or an edited and previewed draft |
| Turning architecture slides or diagrams into an interactive Arcade | [Architecture to Arcade](skills/architecture-to-arcade/SKILL.md) | A visual inventory and guided, clickable story |
| Recording a learning path or live browser workflow | [Create an interactive demo](skills/create-interactive-demo/SKILL.md) | A recording plan, or a recorded and previewed draft |
| Planning an experience from a press release | [Press release planning spec](specs/press-release-to-interactive-experience.md) | A reviewable concept and walkthrough |

Start with the smallest useful deliverable. A script or storyboard needs the source material; a finished Arcade also needs access to the relevant product, recorder, and Arcade editor. If those tools are unavailable, the assistant can still finish the spec and identify the exact production step that remains.

## Copy a prompt

Give the assistant the repo and the source. Replace the bracketed parts. The assistant should read `AGENTS.md` and the matching skill before working.

**Callouts for an existing demo**

> Read `AGENTS.md` and `skills/write-callouts/SKILL.md`. Help me write callout steps for [Arcade link, screenshots, or walkthrough]. The audience is [audience], and they should finish knowing how to [outcome]. Draft a step script in `specs/[demo-name].md` using `specs/TEMPLATE.md`. For each step, give the exact title and callout, what is visible, the interaction target, and any claim that needs verification. [Keep or change this wording: …]

**What works in our Arcades**

> Read `AGENTS.md` and `skills/analyze-arcades/SKILL.md`. Using my connected Arcade workspace, find the best performing demos from [team] over [date range] for [completion / final CTA / another goal]. Compare demos with enough plays to be meaningful. Then review the top demos' share links and explain their opening, step count, interaction pattern, callout style, proof of outcome, and closing action. Separate measured performance from your observations and suggest three patterns to test in my next demo.

**Video to Arcade**

> Read `AGENTS.md` and `skills/video-to-arcade/SKILL.md`. Use [video file or link] to plan an interactive Arcade for [audience] with the outcome [outcome]. Create a timestamped step script in `specs/[demo-name].md` using `specs/TEMPLATE.md`. Preserve [specific moments or wording]. Put written guidance in editable Arcade callouts. [Stop at a storyboard / build and preview it in this Arcade draft: link].

**Live workflow to Arcade**

> Read `AGENTS.md` and `skills/create-interactive-demo/SKILL.md`. Use [learning path or workflow] in [environment] to make [a recording plan / an unpublished Arcade draft]. The audience is [audience]; the outcome is [outcome]. Use `specs/TEMPLATE.md` for the brief and step script. Show [required result] and preview every interaction before handoff.

**Architecture to Arcade**

> Read `AGENTS.md` and `skills/architecture-to-arcade/SKILL.md`. Turn [deck, PDF, diagrams, or architecture article] into an [Arcade script / unpublished interactive draft] for [audience]. Include [all supplied visuals / named subset]. Guide the viewer from [starting question] through the components and decision points to [clear takeaway]. Give every included page a purpose, an interaction or useful pause, and exact callout copy. Preview every route before handoff.

**Press release to concept**

> Read `AGENTS.md` and `specs/press-release-to-interactive-experience.md`. Turn [press release] into a reviewable interactive experience plan for [audience]. The intended outcome is [outcome]. Save the concept and walkthrough in `specs/[demo-name].md`. Separate announced claims from behavior verified in a product.

## Keep one source of truth per demo

Copy [the template](specs/TEMPLATE.md) to `specs/<demo-name>.md`. Put source links or file references, audience, outcome, exact learner-facing copy, step order, evidence, and open production questions there. Update that file as the demo changes; do not maintain a second callout transcript that can drift from the step script. At handoff, the spec records the draft and preview links and what was actually checked.

Existing [experience specs](specs/) show how specific projects were planned. They are examples, not extra rules. Keep credentials, tokens, and account details out of the repo.
Keep source videos and rendered clips outside the repo; link or attach them when starting a demo and record their reference in its brief.

## Connect Arcade for performance analysis

Arcade's [MCP connection](https://docs.arcade.software/kb/interactive-demo/leverage/mcp.md) is the simplest model-independent route. Add `https://mcp.arcade.software/mcp` to an MCP-capable assistant, sign in to Arcade, and grant read access. Arcade lists [client-specific setup steps](https://docs.arcade.software/kb/ai-video/mcp/supported-clients.md). The MCP insights tools require a Growth plan or higher; the separate [REST Insights API](https://docs.arcade.software/kb/interactive-demo/leverage/advanced-features/rest-api/insights-api.md) currently documents Enterprise access and an API key. Never put the key in this repo.

The connection returns performance data, including plays, completions, CTA clicks, and step drop-off. It does not return the demo's screens or callout copy. Give the assistant share links and browsing access, or a step-by-step export, to compare how the top Arcades are built. [The analysis skill](skills/analyze-arcades/SKILL.md) combines those two sources without treating a visual pattern as the proven cause of a metric.

**Folder scope:** Arcade's current MCP tools do not identify which demos are in a named folder. For a folder-only comparison, use the Enterprise REST Insights API with a known folder ID, or provide a filtered Insights export or the demos' links. The assistant should not substitute team-wide results for a folder result.
