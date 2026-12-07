# Interactive demo spec: Run an AI model in a cloud development environment

## Brief for the Arcade creation skill

Create a short, **unpublished interactive Arcade draft** based on the Red Hat Developer learning path [How to run AI models in cloud development environments](https://developers.redhat.com/learn/openshift-ai/how-run-ai-models-cloud-development-environments), especially [How to serve IBM Granite with RamaLama in Red Hat OpenShift Dev Spaces](https://developers.redhat.com/learning/learn:openshift-ai:how-run-ai-models-cloud-development-environments/resource/resources:how-serve-ibm-granite-ramalama-red-hat-openshift-dev-spaces) and [Understanding the Devfile](https://developers.redhat.com/learning/learn:openshift-ai:how-run-ai-models-cloud-development-environments/resource/resources:understanding-devfile). Follow [the Arcade creation skill](../skills/create-interactive-demo/SKILL.md) and [the demo standards](../standards/DEMO_STANDARDS.md).

Use the user's signed-in OpenShift account as the recording environment. **The story is running and using an AI model in a cloud development workspace.** Start at the OpenShift Dev Spaces dashboard; leave account creation, sandbox sign-in, and general sandbox orientation out of the learner path.

**Audience:** Developers who want an AI coding assistant inside a browser-based workspace. **Target:** about 2–3 minutes and 8–10 meaningful interactions. **Learner outcome:** recognize that a devfile starts a RamaLama model service alongside the development container, and use Continue to send a prompt and see the model respond.

## Prepare the live recording

1. Inspect the signed-in [OpenShift Dev Spaces dashboard](https://workspaces.openshift.com) and confirm that the account can create a workspace from [redhat-developer-demos/cde-ramalama-continue](https://github.com/redhat-developer-demos/cde-ramalama-continue). Note any existing workspace so the recording can show a genuine creation or a clearly identified existing one.
2. Check that the workspace can schedule its containers and that the model service reaches a ready state. The repository's [devfile](https://github.com/redhat-developer-demos/cde-ramalama-continue/blob/master/devfile.yaml) requests 8 GiB and limits 12 GiB for the RamaLama sidecar, in addition to the development container. If the available account quota or platform policy prevents startup, do not portray the model as running; capture the usable portion and report the specific gap.
3. Confirm the Continue extension appears and can reach the model. The repository's [Continue configuration](https://github.com/redhat-developer-demos/cde-ramalama-continue/blob/master/continue-config.yaml) points to `http://localhost:8080`; use the actual model label shown by the live UI. Choose a harmless, concise coding prompt whose response is readable in the capture.
4. Start Arcade's **Record Interactive Demo** in Chrome and verify recording **before** creating or changing the workspace. Keep credentials, OAuth details, account IDs, and personal notifications out of the capture.

## Suggested learner path

Use the product's current labels. Each Arcade interaction should ask for one meaningful action; split rows when the live UI requires separate decisions.

| Beat | Learner action and visible evidence | Suggested title or caption |
| --- | --- | --- |
| 1. Open Dev Spaces | Begin on the signed-in Dev Spaces dashboard with **Create Workspace** visible. | **Run a model in your workspace** — “A devfile will start the editor and model service together.” |
| 2. Choose source | Open **Create Workspace** and enter `https://github.com/redhat-developer-demos/cde-ramalama-continue`. | **Choose the workspace source** — “This repository includes the devfile and Continue configuration.” |
| 3. Create | Select **Create & Open** and show the workspace opening. Trim provisioning waits. | **Start the workspace** — “Dev Spaces creates the containers defined by the devfile.” |
| 4. Show model readiness | In the browser-based editor, point to visible evidence that the RamaLama service is running or ready. Use a short video only if the status changes meaningfully. | **Find the model service** — “RamaLama serves Granite inside the cloud workspace.” |
| 5. Open Continue | Select the Continue icon in the editor sidebar. | **Open the AI assistant**. |
| 6. Connect locally | If prompted, choose **Remain local**. Show the model connection or selector that the live UI actually displays. | **Use the workspace model** — “Continue is configured to reach the model service at `localhost:8080`.” |
| 7. Ask the model | Enter a short coding prompt, such as “Write a function that validates a YYYY-MM-DD date,” and submit it. | **Ask a coding question**. |
| 8. Show success | Keep the generated answer visible and readable. Point out the useful code or explanation, not just a loading indicator. | **See the model respond** — “The assistant returns a result inside Dev Spaces.” |
| 9. Explain the mechanism | Open `devfile.yaml` in the workspace and highlight the RamaLama component, its `serve` command, and the model endpoint. End on the result or a compact editor view that shows both the answer and the relevant file if possible. | **See how it runs** — “The devfile defines a separate container for the model.” |

## Editorial guidance and acceptance

- Explain RamaLama and the devfile only where they help the learner understand the action they just took. Keep the main path on workspace creation, model connection, and a successful response.
- The sample devfile uses `ollama://granite-code:latest`, a RamaLama container, and an endpoint on port `8080`. Use exact values only when they are visible and necessary. Do not imply the model is running on the user's laptop or that the demo proves a security property beyond the configuration shown.
- The learning path mentions GitHub OAuth authorization and a workspace trust prompt. Complete them if required, but keep their details out of the final demo unless the learner needs that decision to proceed. Do not display tokens or account information.
- If the live UI, extension name, model label, or repository behavior differs from the 2025 learning path, show the actual UI and disclose the difference at handoff. Do not replace a failed model response with a staged one.
- Edit out idle downloads, loading screens, wrong turns, and repeated clicks. Preview the whole Arcade as a learner. Check every hotspot, the opening, and the final answer. Leave the draft unpublished and provide its link with any material limitations.

## Source anchors

- [Learning path overview](https://developers.redhat.com/learn/openshift-ai/how-run-ai-models-cloud-development-environments)
- [Hands-on Dev Spaces lesson](https://developers.redhat.com/learning/learn:openshift-ai:how-run-ai-models-cloud-development-environments/resource/resources:how-serve-ibm-granite-ramalama-red-hat-openshift-dev-spaces)
- [Devfile explanation](https://developers.redhat.com/learning/learn:openshift-ai:how-run-ai-models-cloud-development-environments/resource/resources:understanding-devfile)
- [Sample workspace repository](https://github.com/redhat-developer-demos/cde-ramalama-continue)
