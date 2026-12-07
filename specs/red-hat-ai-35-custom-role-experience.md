# Experience brief: Review access in a shared AI project

## Why this fits the announcement

The [Red Hat AI 3.5 press release](https://www.redhat.com/en/about/press-releases/red-hat-puts-safety-and-observability-core-enterprise-ai-red-hat-ai-35) includes stronger operational control for shared AI infrastructure. The [Red Hat AI 3.5 blog](https://www.redhat.com/en/blog/red-hat-ai-35-scaling-and-governing-ai-agents-production) and [OpenShift AI 3.5 release notes](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/new-features-and-enhancements_relnotes) specifically identify the new visual custom role builder for project access. This experience demonstrates that control theme. It does not demonstrate model safety scoring, inference scheduling, or observability.

## Verified environment

The signed-in OpenShift AI Self-Managed **3.5.4** sandbox was inspected on December 7, 2026. The recording account is a non-administrator with a project that exposes **Roles → Create custom role**. The form offers **Workbench maintainer**, **Workbench reader**, and **Workbench updater** templates; it shows API groups, resource types, and action verbs, plus a read-only YAML view. The template was previewed and discarded. No role or role binding was created.

The built-in **Workbench reader** template includes read operations on supporting resources, including secrets. Review its full rules before creating or assigning it. The [project access documentation](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_on_projects/managing-access-to-projects_projects) explains that a Role defines permissions and a separate RoleBinding grants them to a person or group.

## Concept

**Working title:** “Who can see this AI workbench?”

**Audience:** Platform and AI project administrators who share an OpenShift AI project with other teams.

**Viewer outcome:** Recognize how the visual role builder turns a workbench access goal into explicit resource and action rules, and know to inspect those rules before assigning access.

**Recommended first format:** A 60–90 second, unpublished Arcade using the real sandbox UI. The first draft can end at the **permission review and YAML preview**. If the final experience should show a saved role, first settle the exact permissions and a demo-only role name, then record the creation and return to the Roles list for visible proof. Assigning the role to a user is a separate workflow.

## Proposed learner path

| Beat | Viewer action | What must be visible | Suggested guidance |
| --- | --- | --- | --- |
| 1. Start with the need | Begin on the project's **Roles** tab, showing the existing Admin and Contributor roles. | The gap between broad default access and a tailored workbench role. | “A shared AI project needs access matched to each person's job.” |
| 2. Open the builder | Select **Create custom role**. | Name, description, rules, template selector, and Form/YAML toggle. | “Define a project role in the dashboard.” |
| 3. Choose a starting point | Open **Select role template** and choose **Workbench reader**. | The template fills the name, description, and rules. | “Start from a workbench access pattern.” |
| 4. Inspect permissions | Focus on the Rules table, including the `get`, `list`, and `watch` actions and all supporting resource types. | The viewer can read the resource list; secrets are not hidden or glossed over. | “Review every resource the template allows users to read.” |
| 5. See the control | Open **Add rule** to show API group, resource type, and verb choices; close without saving a rule. | The visual controls for narrowing or expanding permissions. | “Adjust access by resource and action.” |
| 6. Review the result | Switch to the read-only **YAML** preview, then end on the role definition or return to the form. | The role's explicit scope and permissions are readable. | “Check the resulting role before assigning it to anyone.” |

Keep one meaningful action per Arcade step. Use the actual UI labels. The opening can quote the release's control theme in a sentence, but the body should explain the permissions the viewer is seeing.

## Before recording or saving a role

1. Confirm the intended audience and whether the draft should stop at review or include creating a demo-only role.
2. Have a product or platform owner review the template's full rule set, especially read access to secrets, and decide whether to adjust it.
3. Choose a role name that is clearly for the demo and confirm whether the project can hold that resource. Do not assign it to a person as part of this short tour.
4. Start Arcade recording before the first product action. Capture the finished role in the Roles list if creation is included, then edit and preview the full interactive sequence.
5. Remove account identifiers and any private project details from the finished capture. Leave the Arcade draft unpublished until it is reviewed.

Follow the repository's [Arcade creation skill](../skills/create-interactive-demo/SKILL.md) and [demo standards](../standards/DEMO_STANDARDS.md) for a recorded draft.
