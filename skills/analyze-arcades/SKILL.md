---
name: analyze-arcade-performance
description: Compare performance of Arcades in a connected workspace, inspect the structure of strong examples, and turn observations into testable guidance for a new demo.
---

# Analyze Arcade performance and structure

Use this workflow when the user asks which Arcades perform best, what their steps do, or what to borrow for a new demo. Use only demos the user can access in their workspace or has supplied for review. This is a read-only workflow. See Arcade's current [MCP documentation](https://docs.arcade.software/kb/interactive-demo/leverage/mcp.md) and [Insights API documentation](https://docs.arcade.software/kb/interactive-demo/leverage/advanced-features/rest-api/insights-api.md) before depending on a tool or field.

## Connect to the workspace

1. Prefer Arcade's official MCP server, `https://mcp.arcade.software/mcp`, when your assistant supports remote MCP connections and OAuth. Follow Arcade's [client setup instructions](https://docs.arcade.software/kb/ai-video/mcp/supported-clients.md). Ask the user to sign in and authorize read access through the client's connection flow; never request an API key in chat or commit it to this repo. Arcade documents Growth or higher for MCP insights. A Free workspace can list demos but cannot answer performance questions through MCP. The current MCP tools list demos by team and return team or demo metrics, but do not expose folder membership or a folder filter.
2. If the user needs a specific folder and has Enterprise API access, use the [REST Insights API](https://docs.arcade.software/kb/interactive-demo/leverage/advanced-features/rest-api/insights-api.md) with a key stored in the user's local secret manager or environment. The documented endpoint is `POST https://api.arcade.software/insights`; `overviewPlays` accepts `folderIds` and gives per-demo metrics, while `dropoff` gives step-level results for one demo. The folder ID must come from an authorized source, such as a folder URL supplied by the user; do not guess membership from demo titles. Check the current endpoint documentation and scope before calling it. Do not store raw responses containing viewer or company details in the repo.
3. If neither connection can identify the requested set of demos, use a filtered Insights export or demo list supplied by the user. Mark the analysis as export-based or list-based and record its date range. If the user cannot supply either, explain that the requested folder ranking cannot be verified with the available API surface.

## Decide what “best” means

Choose a date range, team, audience or distribution channel, and one primary outcome with the user if these are not clear from the request. For a general comparison, start with the last 90 days and session completion rate: `completions / plays` when the API returns both fields. If it returns only unique `players` and `completers`, use `completers / players` and label it **unique-player completion rate**; never present players as play sessions. Use the same metric and denominator across demos. Set a minimum sample before ranking; a sensible starting threshold is 30 plays or 30 unique players, whichever the response supports, then disclose which demos were excluded. Compare similar demos where possible: a training walkthrough and a landing-page teaser have different jobs.

Retrieve the full per-demo list rather than just the first page. For the strongest and weakest comparable examples, inspect step drop-off to find where viewers leave. Cite the date range, counts, rates, and flow IDs or links. Report missing or zero denominators explicitly. Do not equate high traffic with a high completion rate.

## Inspect structure separately

Arcade's MCP insights tools return performance data, not demo screenshots, hotspot text, or captions. Open each accessible share link in a browsing-capable tool and walk through the player; alternatively inspect a user-provided step-by-step export, screenshots, or script. Record what is visible: opening promise, number and type of steps, where viewers click or pause, callout wording, when the result appears, and the final CTA. Do not infer structure from metrics alone. If content is inaccessible, report the performance comparison and leave structure as unreviewed.

Look for repeated patterns across several comparable demos, and check whether low performers share them too. Phrase recommendations as hypotheses to test. A completion rate cannot establish that a particular callout or step length caused the result.

## Hand off

Return a compact comparison table with each demo's link, period, play count, chosen rate, and structure review status. Follow with observed patterns, evidence from specific demos or steps, confounding factors, and two or three concrete changes to test. If this research informs a new demo, add a dated snapshot to the **Performance references** section of its [demo brief](../../specs/TEMPLATE.md); keep the live Arcade data in Arcade rather than copying a full analytics export into this repo.
