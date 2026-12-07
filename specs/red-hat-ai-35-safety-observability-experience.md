# Experience brief: Review a model before deployment

## Source and status

- **Announcement:** [Red Hat AI 3.5 press release](https://www.redhat.com/en/about/press-releases/red-hat-puts-safety-and-observability-core-enterprise-ai-red-hat-ai-35), September 9, 2026.
- **Supporting story:** [Red Hat AI 3.5 blog](https://www.redhat.com/en/blog/red-hat-ai-35-scaling-and-governing-ai-agents-production).
- **Product references:** [model catalog](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_the_model_catalog/index), [EvalHub evaluation workflow](https://docs.redhat.com/ja/documentation/red_hat_openshift_ai_self-managed/3.5/html/evaluating_ai_systems/evalhub-use-the-dashboard-to-evaluate-your-system_evaluate), and [observability dashboards](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/managing_openshift_ai/managing-observability_managing-rhoai).
- **Availability distinction:** The release says Red Hat AI 3.5 is generally available. Its supporting blog describes model catalog safety insights, EvalHub, and the central observability framework as generally available; it describes Models-as-a-Service token showback as **technology preview**. The [3.5 technology preview notes](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/technology-preview-features_relnotes) also list the Evaluation Stack dashboard UI as a technology preview. EvalHub's service status does not make every UI feature generally available. Verify the installed product and enabled components before recording any of them.
- **Live verification:** The signed-in sandbox was inspected on December 7, 2026. It runs OpenShift AI Self-Managed **3.5.4** on the stable 3.5 channel. The recording account is a non-administrator. The proposed walkthrough below is **not yet recordable in this sandbox** because the needed feature screens and model data are absent.

## What this sandbox currently shows

| Checked area | Observed state | Consequence for this release story |
| --- | --- | --- |
| **AI hub → Models** | Opens **Model deployments**. No Model Catalog or Safety and security insights entry is visible. | Cannot capture the proposed pre-deployment safety review here today. |
| **Model deployments** | No deployed models in the accessible project. A deployment wizard is available; its model sources include S3 object storage, an OCI compliant registry, and a URI. No deployment was created. | A serving and monitoring story would require a suitable model source and a working deployment. |
| **Gen AI studio → Playground / AI asset endpoints** | Both show that a model deployment must be added as an AI asset endpoint; none is currently available. Both sections are labeled technology preview in the UI. | Cannot capture a live model conversation in this project yet. |
| Navigation | No **Evaluations** or **Observe & monitor** section is visible to this account. | Cannot show EvalHub's dashboard workflow or model observability from this UI. |
| **Project → Roles → Create custom role** | The form, three workbench role templates, permission rules, and read-only YAML preview are available. No role was created. | This is a viable, separate AI 3.5 experience about granular project access. See [the custom role brief](red-hat-ai-35-custom-role-experience.md). |

**Decision:** For a live experience in this sandbox, use the custom role UI to illustrate the release's control and multi-tenancy theme. For a direct demonstration of the headline safety and observability claims, obtain an environment with the relevant features enabled and populated, or make a clearly labeled clickable tour from approved product captures. A model deployment and Playground story is possible only after verifying a suitable model source, permissions, resources, and a successful result; that story alone would not demonstrate the safety or observability claims.

## Concept

**Working title:** “What should you check before deploying an AI model?”

**Audience:** Platform engineering or AI operations leads evaluating a shared enterprise AI service.

**Outcome:** The viewer can find a validated model's published safety evidence and identify one risk to investigate before deployment.

**Story:** You are preparing a model for use by multiple teams. Inspect its published safety evidence and decide what further evaluation the use case needs. This is the pre-deployment half of the release's safety and observability story. A second experience can cover observability once a model is serving requests.

**Candidate format when the required screens are available:** A recorded, unpublished Arcade from an OpenShift AI 3.5 browser UI with populated Model Catalog safety data. Aim for roughly 60–90 seconds and 4–5 meaningful interactions. The release supplies the reason to care; the product UI supplies the actions and proof. In the currently inspected sandbox, use approved example captures clearly labeled as such or choose a different supported capability after testing it.

## Conditions for recording the proposed safety tour

1. Open the **OpenShift AI dashboard**, then **Help → About**, and confirm its version is 3.5. Check the exact UI labels in this environment.
2. Under **AI hub → Models Catalog**, find a validated model with populated **Safety and security insights**. Record its name and one risk category whose result can be explained accurately.
3. If more than one model has safety results, choose two that can be compared on the **same risk category and benchmark**. Otherwise, keep the tour on one model and show what its result does and does not answer.
4. Check every capture for account names, tokens, private project data, and notifications. Decide what viewers are allowed to see.

The inspected sandbox does not currently meet the Model Catalog condition. Resolve that gap or switch formats before recording. Access to OpenShift AI 3.5 alone does not guarantee that each component is enabled or populated.

## Proposed walkthrough

| Beat | Viewer action | Screen and visible payoff | Short on-screen guidance | Source / proof needed |
| --- | --- | --- | --- | --- |
| 1. Set the task | Start on the **Models Catalog** with an opening caption, then open the selected model. | The model name and detail page are readable. | “Before sharing a model, check its published risk evidence.” | [Catalog documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_the_model_catalog/index); model present in the sandbox. |
| 2. Find safety evidence | Open **Safety and security insights**. | Risk categories and actual results appear. | “Find the model's safety and security results.” | [3.5 release notes](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/new-features-and-enhancements_relnotes); populated tab. |
| 3. Interpret one result | Select or focus on one category, such as prompt injection, if the UI supports it. | The category, score, and benchmark context stay visible long enough to read. | “This result helps identify a risk to investigate before deployment.” | Product expert interpretation of the specific result; no claim that a score proves the model safe. |
| 4. Compare or inspect context | If a second comparable model exists, inspect its result for the same benchmark. Otherwise, keep the first result visible and explain its scope. | The viewer sees a real comparison or understands the limit of one score. | “Use the result to decide what to test next.” | Actual benchmark context; product expert interpretation. |
| 5. End with a next step | End on the most useful result and link to model evaluation guidance. | The viewer can name a risk to test against their own use case. | “Published scores inform selection; evaluate your own workload before deployment.” | Working documentation link; no claim that a catalog score certifies the model. |

Make the clicks serve the viewer's question. Avoid a sequence that merely advances marketing statements. Add an **optional EvalHub chapter** only if a relevant completed run exists and the technology preview dashboard UI can be labeled accurately; do not force a long evaluation job into the short core tour.

## Later: observability experience

Once a model is deployed in a project the recording account can access and recent requests generate metrics, make a separate short experience: open **Observe & monitor → Dashboard → Models**, filter to the deployment, and investigate one signal such as latency or error rate. [OpenShift AI 3.5 documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/managing_openshift_ai/managing-observability_managing-rhoai) says the Models dashboard shows only deployments in accessible namespaces and requires the observability stack to be enabled by an administrator. Shared sandbox model endpoints may be usable for inference without appearing in this account's Models dashboard.

## What is needed to make it good

| Need | What to obtain or verify | Why it matters |
| --- | --- | --- |
| Audience and placement | Confirm whether this is for prospective buyers, existing platform teams, sellers, or a launch page. | Sets the vocabulary, depth, and final call to action. |
| Product access | OpenShift AI 3.5 dashboard with populated catalog safety insights available to the recording account. | Determines whether the first tour can show real product evidence. |
| Coherent example | One named validated model with a safety result, or two with the same benchmark, with permission to show them. | Gives the viewer a clear, comparable risk to inspect. |
| Capture assets | Product screenshots or recording at readable resolution; an approved scenario opener if needed. | Prevents tiny charts and generic filler screens. |
| Interpretation | Product expert review of the chosen risk category and result. | Keeps the experience from implying that a benchmark score guarantees safety or compliance. |
| Availability labels | Mark any technology preview element as such, including the evaluation dashboard if shown. Keep MaaS token showback outside the core path unless specifically chosen and verified. | The release and product materials distinguish GA and preview capabilities. |
| Working link | Choose one relevant next step: documentation, trial, or contact path. | Gives the viewer a useful action after the experience. |

## Production route

1. **Scout the environment.** Confirm the recording account can reach the required feature screens and that they contain usable results. The current sandbox audit above does not yet pass this check.
2. **Lock the story.** Choose the catalog model and one safety risk. Write captions around the actual result shown and its limits.
3. **Record the working version.** Start Arcade's browser recorder before the first product action, confirm it is recording, and capture the 5 beats above. Keep each interactive step to one meaningful action and show the result immediately.
4. **Review as a viewer.** Replay every transition. Check that the model identity stays consistent, text and scores are readable, claims match the source, and the final link works.
5. **Handoff.** Provide the draft link, the selected sources, what was verified in the live product, any example-only screens, and any features omitted because access or data was unavailable.

If making a recorded Arcade, follow the repository's [Arcade creation skill](../skills/create-interactive-demo/SKILL.md) and [demo standards](../standards/DEMO_STANDARDS.md) after the live path is verified.

## Decisions to settle before production

1. Who is the primary viewer, and where will they encounter this experience?
2. Is the goal an interactive explanation, a product tour, or a hands-on Arcade recording?
3. Which model in this OpenShift AI 3.5 environment can be shown, and who can confirm the benchmark interpretation?
4. Which one next step should the experience offer?
