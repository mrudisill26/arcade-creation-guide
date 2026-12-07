# Experience brief: Decide whether an AI service is ready to run

## Source and status

- **Announcement:** [Red Hat AI 3.5 press release](https://www.redhat.com/en/about/press-releases/red-hat-puts-safety-and-observability-core-enterprise-ai-red-hat-ai-35), September 9, 2026.
- **Supporting story:** [Red Hat AI 3.5 blog](https://www.redhat.com/en/blog/red-hat-ai-35-scaling-and-governing-ai-agents-production).
- **Product references:** [model catalog](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_the_model_catalog/index), [EvalHub evaluation workflow](https://docs.redhat.com/ja/documentation/red_hat_openshift_ai_self-managed/3.5/html/evaluating_ai_systems/evalhub-use-the-dashboard-to-evaluate-your-system_evaluate), and [observability dashboards](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/managing_openshift_ai/managing-observability_managing-rhoai).
- **Availability distinction:** The release says Red Hat AI 3.5 is generally available. Its supporting blog describes model catalog safety insights, EvalHub, and the central observability framework as generally available; it describes Models-as-a-Service token showback as **technology preview**. The [3.5 technology preview notes](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/technology-preview-features_relnotes) also list the Evaluation Stack dashboard UI as a technology preview. EvalHub's service status does not make every UI feature generally available. Verify the installed product and enabled components before recording any of them.
- **Live verification:** The user reports access to OpenShift AI 3.5. The specific dashboard, account permissions, model data, and metrics have not yet been inspected. The steps below remain a proposed experience until verified in that environment.

## Concept

**Working title:** “Can you trust and operate this AI service?”

**Audience:** Platform engineering or AI operations leads evaluating a shared enterprise AI service.

**Outcome:** The viewer can identify evidence to review before deploying a model and find the signals to watch once it is serving requests.

**Story:** You are preparing a model for use by multiple teams. First inspect its safety evidence. Then, after deployment, check serving health and utilization. The two phases make the release's safety and observability message tangible without trying to cover every feature it announces.

**Recommended first format:** A recorded, unpublished Arcade from the signed-in OpenShift AI 3.5 browser UI, if the safety and monitoring screens below contain usable data. Aim for roughly 2–3 minutes and 6–8 meaningful interactions. The release supplies the reason to care; the product UI supplies the actions and proof. If either chapter is unavailable in the live environment, narrow the story to the chapter that works or use approved example captures clearly labeled as such.

## Check the sandbox before recording

1. Open the **OpenShift AI dashboard**, then **Help → About**, and confirm its version is 3.5. Check the exact UI labels in this environment.
2. Under **AI hub → Models Catalog**, find a validated model with populated **Safety and security insights**. Record its name and one risk category whose result can be explained accurately.
3. Under **Observe & monitor → Dashboard → Models**, find a deployed model in a project this account can see, with recent, nonempty metrics. The monitoring stack must be enabled by an administrator for these charts to work.
4. Ideally, use the same model in both chapters. If that is impossible, name the switch explicitly: the first model illustrates pre-deployment review, and the second illustrates a running service. Do not imply they are the same deployment.
5. Check every capture for account names, tokens, private project data, and notifications. Pick a harmless sample workload and decide what viewers are allowed to see.

If the dashboard has no safety data or no serving metrics, stop at the usable proof and revise the storyline before recording. Access to OpenShift AI 3.5 alone does not guarantee that each component is enabled or populated.

## Proposed walkthrough

| Beat | Viewer action | Screen and visible payoff | Short on-screen guidance | Source / proof needed |
| --- | --- | --- | --- | --- |
| 1. Set the task | Start on the **Models Catalog** with an opening caption, then open the selected model. | The model name and detail page are readable. | “Before sharing a model, check its published risk evidence.” | [Catalog documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_the_model_catalog/index); model present in the sandbox. |
| 2. Find safety evidence | Open **Safety and security insights**. | Risk categories and actual results appear. | “Find the model's safety and security results.” | [3.5 release notes](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/new-features-and-enhancements_relnotes); populated tab. |
| 3. Interpret one result | Select or focus on one category, such as prompt injection, if the UI supports it. | The category, score, and benchmark context stay visible long enough to read. | “This result helps identify a risk to investigate before deployment.” | Product expert interpretation of the specific result; no claim that a score proves the model safe. |
| 4. Change phase | Use a short **After deployment** transition, then open **Observe & monitor → Dashboard**. | The viewer knows that the story has moved from model selection to a running service. | “Now check how the deployed service behaves.” | A real deployed model with serving activity. |
| 5. Find the service | Open **Models** and filter to the relevant project and deployment. | The selected model is identifiable and the charts are nonempty. | “Filter monitoring to this model.” | [Observability documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/managing_openshift_ai/managing-observability_managing-rhoai); account access and enabled monitoring. |
| 6. Read an operational signal | Focus on one useful metric, such as latency or error rate, then show its actual value or trend. | Viewer sees the signal and what question it answers. | “Check whether requests are succeeding and responding as expected.” | Metric definition and approved interpretation of the displayed data. |
| 7. End with the takeaway | End on the relevant result or a compact summary screen and link to the next step. | The viewer can name the two checks: risk evidence before deployment, performance after. | “Review risk before deployment. Watch service health afterward.” | Working link to relevant documentation or trial. |

Make the clicks serve the viewer's two questions. Avoid a sequence that merely advances marketing statements. Add an **optional EvalHub chapter** only if a relevant completed run exists and the technology preview dashboard UI can be labeled accurately; do not force a long evaluation job into the short core tour.

## What is needed to make it good

| Need | What to obtain or verify | Why it matters |
| --- | --- | --- |
| Audience and placement | Confirm whether this is for prospective buyers, existing platform teams, sellers, or a launch page. | Sets the vocabulary, depth, and final call to action. |
| Product access | OpenShift AI 3.5 dashboard with populated catalog safety insights and observability available to the recording account. | Determines whether the core tour can show real product actions. |
| Coherent example | One named catalog model and one model deployment with recent serving activity, ideally the same model, with permission to show them. | Makes the pre-deployment and post-deployment chapters feel like one story. |
| Capture assets | Product screenshots or recording at readable resolution; an approved scenario opener if needed. | Prevents tiny charts and generic filler screens. |
| Interpretation | Product expert review of the chosen risk category, result, and runtime metric. | Keeps the experience from implying that a benchmark score guarantees safety or compliance. |
| Availability labels | Mark any technology preview element as such, including the evaluation dashboard if shown. Keep MaaS token showback outside the core path unless specifically chosen and verified. | The release and product materials distinguish GA and preview capabilities. |
| Working link | Choose one relevant next step: documentation, trial, or contact path. | Gives the viewer a useful action after the experience. |

## Production route

1. **Scout the environment.** Complete the sandbox checks above. Note every difference from this proposed path.
2. **Lock the story.** Choose the catalog model, one safety risk, one deployment, and one runtime question. Write captions around the actual values shown.
3. **Record the working version.** Start Arcade's browser recorder before the first product action, confirm it is recording, and capture the 7 beats above. Keep each interactive step to one meaningful action and show the result immediately.
4. **Review as a viewer.** Replay every choice and transition. Check that the model identity stays consistent, text and charts are readable, claims match the source, and the final action works.
5. **Handoff.** Provide the draft link, the selected sources, what was verified in the live product, any example-only screens, and any features omitted because access or data was unavailable.

If making a recorded Arcade, follow the repository's [Arcade creation skill](../skills/create-interactive-demo/SKILL.md) and [demo standards](../standards/DEMO_STANDARDS.md) after the live path is verified.

## Decisions to settle before production

1. Who is the primary viewer, and where will they encounter this experience?
2. Is the goal an interactive explanation, a product tour, or a hands-on Arcade recording?
3. Which Red Hat AI 3.5 environment and model can be shown, and who can confirm the benchmark interpretation?
4. Which one next step should the experience offer?
