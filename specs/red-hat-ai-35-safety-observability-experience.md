# Experience brief: Decide whether an AI service is ready to run

## Source and status

- **Announcement:** [Red Hat AI 3.5 press release](https://www.redhat.com/en/about/press-releases/red-hat-puts-safety-and-observability-core-enterprise-ai-red-hat-ai-35), September 9, 2026.
- **Supporting story:** [Red Hat AI 3.5 blog](https://www.redhat.com/en/blog/red-hat-ai-35-scaling-and-governing-ai-agents-production).
- **Product references:** [model catalog](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_the_model_catalog/index), [EvalHub evaluation workflow](https://docs.redhat.com/ja/documentation/red_hat_openshift_ai_self-managed/3.5/html/evaluating_ai_systems/evalhub-use-the-dashboard-to-evaluate-your-system_evaluate), and [observability dashboards](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/managing_openshift_ai/managing-observability_managing-rhoai).
- **Availability distinction:** The release says Red Hat AI 3.5 is generally available. Its supporting blog describes model catalog safety insights, EvalHub, and the central observability framework as generally available; it describes Models-as-a-Service token showback as **technology preview**. The [3.5 technology preview notes](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/technology-preview-features_relnotes) also list the Evaluation Stack dashboard UI as a technology preview. EvalHub's service status does not make every UI feature generally available. Verify the installed product and enabled components before recording any of them.
- **Live verification:** No Red Hat AI 3.5 environment, account, model, or approved screenshots were provided with this brief. The steps below are a proposed experience, not a claim that they have been captured.

## Concept

**Working title:** “Can you trust and operate this AI service?”

**Audience:** Platform engineering or AI operations leads evaluating a shared enterprise AI service.

**Outcome:** The viewer can identify evidence to review before deploying a model and find the signals to watch once it is serving requests.

**Story:** You are preparing a model for use by multiple teams. First inspect its safety evidence. Then, after deployment, check serving health and utilization. The two phases make the release's safety and observability message tangible without trying to cover every feature it announces.

**Recommended first format:** A guided, clickable tour using real Red Hat AI 3.5 screens or approved captures. Aim for roughly 2–3 minutes and 7–9 meaningful interactions. If a suitable live browser environment is available, turn the verified path into a recorded Arcade. A screenshot tour remains an option if live evaluation and serving infrastructure are unavailable; label captures as examples and retain the product's actual states.

## Proposed walkthrough

| Beat | Viewer action | Screen and visible payoff | Short on-screen guidance | Source / proof needed |
| --- | --- | --- | --- | --- |
| 1. Set the task | Choose **Review a model for a shared AI service**. | A simple scenario card names the model and the two decisions: trust before deployment; health after deployment. | “Before teams use this model, review its risk evidence and operational signals.” | Scenario copy; no invented product result. |
| 2. Find a model | Open **AI hub → Models Catalog** and select a validated model that actually has safety data. | Model detail page, with the model name readable. | “Start with a model that has published evaluation results.” | [Catalog documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_the_model_catalog/index); selected model in the recording environment. |
| 3. Inspect safety evidence | Open **Safety and security insights** and inspect one risk category, such as prompt injection. | The actual score or evaluation result is visible, with enough context to interpret it. | “Check the risk results before making a deployment decision.” | [3.5 release notes](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/new-features-and-enhancements_relnotes); verify the tab and data in the selected model. |
| 4. Make a judgment | Choose **Need more evidence** or **Continue** in the tour. | A short explanation ties the choice to the evidence shown. A score alone is not presented as a deployment approval. | “Use the result to decide whether a targeted evaluation is needed.” | Approved interpretation of the specific benchmark and score. |
| 5. Explore evaluation (optional, technology preview UI) | If the experience can include a clearly labeled preview feature, open **Develop & train → Evaluations** and inspect a completed, relevant EvalHub run. Otherwise, explain the need for a targeted evaluation using approved results and move on. | Benchmark name, run status, and results if shown. | “A targeted evaluation can test the risks that matter to your use case.” | [EvalHub dashboard procedure](https://docs.redhat.com/ja/documentation/red_hat_openshift_ai_self-managed/3.5/html/evaluating_ai_systems/evalhub-use-the-dashboard-to-evaluate-your-system_evaluate) and [preview status](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/technology-preview-features_relnotes); a completed run with non-sensitive data. |
| 6. Move to operations | Transition explicitly to **After deployment**. Open **Observe & monitor → Dashboard**, then **Models**. | A model deployment and its performance charts are visible. | “Once the model serves requests, monitor how it behaves.” | [Observability documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/managing_openshift_ai/managing-observability_managing-rhoai); a deployment generating usable metrics. |
| 7. Investigate a signal | Select the project and model, then inspect one metric such as request rate, latency, errors, or token throughput, whichever is available and legible. | The filter changes the view; the viewer sees a real, nonempty chart. | “Filter to this service and check the signal that answers your question.” | Matching model and project in the environment; metric definition from product documentation. |
| 8. Close with a decision | Review a compact summary: **safety evidence checked**, **evaluation result reviewed**, **runtime signal found**. | Clear next step to product documentation or a trial. | “You now know what to verify before deployment and what to watch afterward.” | All preceding screens and links work. |

The viewer's choices in beats 4 and 7 should change what they inspect or learn. Avoid a sequence of clicks that simply advances marketing statements.

## What is needed to make it good

| Need | What to obtain or verify | Why it matters |
| --- | --- | --- |
| Audience and placement | Confirm whether this is for prospective buyers, existing platform teams, sellers, or a launch page. | Sets the vocabulary, depth, and final call to action. |
| Product access | Red Hat AI / OpenShift AI 3.5 environment with model catalog, EvalHub, and observability available to the recording account. | Determines whether the tour can show real product actions. |
| Coherent example | One named model, project, completed safety evaluation, deployed endpoint, and recent serving activity, with permission to show them. | Makes the pre-deployment and post-deployment chapters feel like one story. |
| Capture assets | Product screenshots or recording at readable resolution; an approved scenario opener if needed. | Prevents tiny charts and generic filler screens. |
| Interpretation | Product expert review of the chosen risk category, result, and runtime metric. | Keeps the experience from implying that a benchmark score guarantees safety or compliance. |
| Availability labels | Mark any technology preview element as such, including the evaluation dashboard if shown. Keep MaaS token showback outside the core path unless specifically chosen and verified. | The release and product materials distinguish GA and preview capabilities. |
| Working link | Choose one relevant next step: documentation, trial, or contact path. | Gives the viewer a useful action after the experience. |

## Production route

1. **Scout the environment.** Check the exact UI labels, model safety data, available evaluation runs, dashboard permissions, and nonempty metrics. Note every difference from this proposed path.
2. **Lock the story.** Choose the model, one safety risk, one evaluation result, and one runtime question. Write the opener and the decision feedback around those actual values.
3. **Build the shortest working version.** Capture or assemble the 8 beats above. Keep each interactive step to one meaningful action, show the result immediately, and trim waits and setup navigation.
4. **Review as a viewer.** Replay every choice and transition. Check that the model identity stays consistent, text and charts are readable, claims match the source, and the final action works.
5. **Handoff.** Provide the draft link, the selected sources, what was verified in the live product, any example-only screens, and any features omitted because access or data was unavailable.

If making a recorded Arcade, follow the repository's [Arcade creation skill](../skills/create-interactive-demo/SKILL.md) and [demo standards](../standards/DEMO_STANDARDS.md) after the live path is verified.

## Decisions to settle before production

1. Who is the primary viewer, and where will they encounter this experience?
2. Is the goal an interactive explanation, a product tour, or a hands-on Arcade recording?
3. Which Red Hat AI 3.5 environment and model can be shown, and who can confirm the benchmark interpretation?
4. Which one next step should the experience offer?
