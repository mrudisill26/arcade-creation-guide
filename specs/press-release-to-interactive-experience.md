# Spec: Press release to interactive experience

## Purpose

Turn a press release into a **reviewable experience plan** that lets an audience understand one announcement through a short sequence of choices, actions, and visible outcomes. A press release is evidence for the story, not proof that a feature can be demonstrated in a live product. Plan first; record or build only after checking what is available.

## Inputs to gather

- The press release text or URL, publication date, and any linked product pages, documentation, screenshots, videos, or demos.
- The intended audience, where the experience will appear, and the action the audience should take afterward.
- The desired format, if specified: a recorded Arcade walkthrough, a clickable product tour, an interactive explainer, or another format.
- Access to the product, sandbox, prototype, or approved visual assets, plus any launch or brand constraints.

If some inputs are missing, draft the concept from the available material and mark the decisions that depend on them. Do not invent a live workflow or claim that announced capabilities are generally available.

## Planning workflow

### 1. Extract the announcement

Read the full release and its linked primary sources. Record the exact product or capability, who it serves, the problem it addresses, the claimed benefit, and its availability or access conditions. Separate **announced claims** from **capabilities observed in a live environment**. Note the source for each claim that will appear on screen.

### 2. Choose one audience outcome

Write a one-sentence goal: “After this experience, [audience] can [recognize or do something concrete].” Pick one central idea. If the release covers several announcements, propose separate experiences or a short menu rather than forcing all of them into one walkthrough.

### 3. Choose an interaction the evidence can support

| Available material | Suitable experience | What the audience does |
| --- | --- | --- |
| Working browser product or lab | Recorded Arcade or guided product tour | Performs a small real task and sees the result |
| Prototype or approved screenshots | Clickable walkthrough | Chooses controls or explores states that the assets actually show |
| Announcement and explanatory assets only | Interactive explainer | Makes a decision, compares a before and after, or explores a supported scenario |

Make the choice meaningful to the audience's job. If the release promises a future capability, use an explainer or approved prototype and label its status clearly. Do not stage a product result as if it were captured live.

### 4. Draft a short walkthrough

Aim for one idea per step and a visible payoff near the end. Use the product's current labels when showing a real UI. A useful default sequence is:

| Beat | Audience experience | Planning question |
| --- | --- | --- |
| 1. Context | Sees the problem or task in familiar terms | Why should this audience care? |
| 2. Choice | Selects a goal, scenario, or starting state | What decision makes this interactive? |
| 3. Action | Tries the relevant product control or explores a supported state | What can they genuinely do or inspect? |
| 4. Result | Sees a concrete output, change, or comparison | What evidence supports the announcement? |
| 5. Meaning | Connects the result to the release's claim | What can they now understand or repeat? |
| 6. Next step | Opens the relevant documentation, trial, or contact path | What should they do next? |

For each beat, specify the screen or asset, the audience action, the visible result, a short title or caption, and its source. Remove beats that merely repeat marketing copy or add clicks without teaching anything.

### 5. Check feasibility and hand off

Verify the proposed screens, data, permissions, and results in the intended environment. Check launch status, dates, product names, numerical claims, and links against primary sources. Identify assets to create or obtain, any approval needed for brand or launch content, and anything that cannot yet be shown. Review the walkthrough for clarity, accuracy, accessibility, and sensitive information.

If the chosen format is a **recorded Arcade from a live browser workflow**, continue with [the Arcade creation skill](../skills/create-interactive-demo/SKILL.md) and [demo standards](../standards/DEMO_STANDARDS.md). Keep a planning request at the plan and storyboard stage unless the user asks for production.

## Output for each press release

Create an experience-specific brief with these sections:

1. **Source and status:** release link, date, supporting sources, and what is verified live.
2. **Concept:** audience, one-sentence outcome, central interaction, format, and reason for that format.
3. **Walkthrough:** a step table with screen or asset, audience action, visible result, caption, and claim source.
4. **Production needs:** environment, access, assets, sample data, and open questions.
5. **Review criteria:** the result is visible; every claim is supported; status and limitations are clear; the full path works at viewing size; the next step is useful.

For a concrete release, save the brief as a new file in `specs/`. The plan should be specific enough that someone can review its story and feasibility before recording or building.
