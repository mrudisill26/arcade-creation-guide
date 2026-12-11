---
name: architecture-to-arcade
description: Turn an architecture deck, PDF, diagram set, or repository article into a guided interactive Arcade that teaches the system from start to finish. Use when the source is architecture material rather than a live product workflow.
---

# Turn architecture material into an interactive Arcade

Build a guided explanation, not a slide viewer. The viewer should understand what the architecture solves, how its parts work together, where a meaningful choice changes the path, and what outcome the design supports. Make it engaging and, where appropriate, entertaining through curiosity, reveals, comparisons, concise explanations, and purposeful clicks. Keep the tone credible for the intended technical audience.

Use [demo standards](../../standards/DEMO_STANDARDS.md) and keep the experience brief in one file based on [the template](../../specs/TEMPLATE.md). For Arcade editor mechanics and player review, use [Create an interactive demo](../create-interactive-demo/SKILL.md). For detailed callout writing, use [Write callouts](../write-callouts/SKILL.md). The user's requested scope and source order take precedence over any example in this repo.

## Ground the story

1. Inspect the complete supplied source: every page or slide, linked diagram, legend, caption, and the relevant repository text. Record a page-to-step visual inventory in the brief. If the user asks for the full deck, include every page and check that each is reachable in the Arcade; do not silently select a subset.
2. Identify the audience, the question that will carry the viewer through the system, and the understanding they should have at the end. Build an arc from context and problem, through components and an end-to-end flow, to a visible result and a concise recap. Use section and title pages as transitions when they are in scope.
3. Trace responsibility boundaries, data or control flow, trust checks, failure handling, and feedback loops from the source. Keep component names and claims exact. Distinguish a proposed architecture from a recorded deployment, product UI, certification, or measured result.
4. Find interactions the architecture itself justifies: follow a flow across components, reveal a consequential detail, compare two update paths, or inspect a recovery or trust decision. Branch only when the source has a real fork. Make alternate routes reachable; if the user expects every slide in one playthrough, do not hide slides behind mutually exclusive routes.

## Script every included page

In the brief, give each included visual a purpose, a viewer action, exact callout text, placement, and destination. Each page should contribute to the story and give the viewer a clear way forward. Use a short visible callout for a title or transition page; use a hotspot, focus, or zoom on the relevant component of a dense diagram. A simple **Next** pause is suitable only when the image itself carries the point and the surrounding narration makes the transition clear.

Write callouts that explain what the viewer is seeing and why it matters. Refer to visible labels, arrows, and outcomes. Keep each interaction to one teachable idea. Avoid covering the evidence with an overlay; use a reveal-on-click interaction only if the viewer can read the explanation before navigation. Place the final message at a genuine stopping point rather than sending the viewer back to the start by accident.

## Build and verify

When the user asks for a build, import the supplied visuals at readable quality, preserve the requested order, add the scripted interactions, and connect every destination. Preview as a viewer from the first page to the final takeaway. Test each branch, return path, hotspot, callout, and final action. Check the visual inventory against the editor's step map so no requested page is missing, duplicated, unreachable, or auto-advanced too quickly.

Architecture diagrams are illustrative scenes. Use the recorder only when showing a real product workflow, and do not imply the architecture was executed merely because a viewer clicked through it. Review the player at its normal viewing size. Add focused zoom or another readable treatment where dense labels matter. If the material is marked internal or contains private pages, keep the draft and viewer access appropriately restricted. Update the brief with what was actually built and observed; if Arcade access is unavailable, finish the grounded script and state the specific editor action still needed.
