# From an architecture repository to an interactive Arcade

The [secure OTA architecture article](https://gitlab.com/osspa/portfolio-architecture-examples/-/blob/main/rhivos-esync-secure-ota.adoc) describes how eSync manages a fleet update campaign and how Red Hat In-Vehicle Operating System (RHIVOS) runs software in the vehicle. Its diagrams cover the business context, logical components, system architecture, OS and application update flows, and chain of trust.

An interactive Arcade can turn those diagrams into a guided explanation. The images remain the visual evidence; short callouts explain what to inspect and why it matters. This is an illustrated architecture walkthrough, not a recording of a live fleet update.

## Find the story

Choose a question that carries the viewer from the first diagram to the outcome. For this source, a useful question is: **What happens when an OEM sends an update, and how can the vehicle recover if it fails?**

The answer provides a natural arc: introduce the campaign, follow delivery into the vehicle, compare the update mechanisms, and close with verification and fleet reporting. A full OS image and a container application share the campaign pipeline but use different execution and recovery paths:

| Path | What the source explains |
| --- | --- |
| Full OS update | `bootc` stages an image on the inactive A/B slot. After reboot, sysboot checks health and ukiboot can return to the previous slot. |
| Container app update | Validator checks the signed package and Quadlets before Podman and systemd install the app. A failed health check can restore the prior signed app without an OS reboot. |

That distinction supports a meaningful viewer choice. Both paths can converge at the chain of trust, where the viewer sees how the outcome is verified and reported.

## Turn diagrams into interactions

Map every included diagram to a purpose, an exact callout, a click target, and a destination before editing. Place a hotspot on the component being explained, such as the update path or gateway, instead of adding a click to empty space. Keep labels readable; dense schematics may need focused zoom or a separate detail step. Use a short transition callout when a title or section page is part of the requested experience.

Keep ownership precise. eSync targets vehicles, delivers campaigns, coordinates updates, and collects results. RHIVOS provides the in-vehicle OS and application execution paths. The illustrations do not prove that a real campaign ran or establish regulatory approval.

## Verify the viewer journey

Preview from the opening context to a closing takeaway. Click every hotspot and callout, test alternate routes, and check that no included diagram is skipped or auto-advanced before it can be read. The [Architecture to Arcade skill](skills/architecture-to-arcade/SKILL.md) and [demo brief template](specs/TEMPLATE.md) provide the reusable workflow and step script.
