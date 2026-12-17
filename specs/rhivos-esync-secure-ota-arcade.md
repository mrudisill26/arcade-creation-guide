# Demo brief: Secure OTA for software-defined vehicles

## Brief

- **Status:** Built and previewed as an 18-slide Arcade draft. The viewer link is set to **Only those invited** because the supplied deck includes internal-only pages.
- **Requested deliverable:** Interactive architecture walkthrough using every page of the supplied slide deck.
- **Audience:** Automotive architects, OEM platform teams, and technical sellers explaining the RHIVOS and eSync responsibility boundary.
- **Outcome:** Viewers can inspect the complete deck, trace an OTA campaign from cloud to vehicle, choose an OS or container app update, and compare the recovery paths and shared chain of trust.
- **Visual source:** `/Users/mrudisill/Desktop/(Internal only) Red Hat Architecture - RHIVOS ESOTA.pdf`, all 18 pages, in their original order. The [Google Slides deck](https://docs.google.com/presentation/d/1tDes0rV2TW5dBxcaD9YpZLh0jn3gV4uE25gHOTeF0TI/edit) is a related source.
- **Technical source:** [Secure OTA for Software-Defined Vehicles](https://gitlab.com/osspa/portfolio-architecture-examples/-/blob/main/rhivos-esync-secure-ota.adoc), inspected at commit `3760bb21ccc6dee1241e0ee2d0940203b0b8c866` on 2026-12-10.
- **Arcade draft:** [Secure OTA: Follow an Update from Cloud to Vehicle](https://app.arcade.software/flows/7hFAFSSQ33KKPwfGcoEB/edit). [Preview](https://app.arcade.software/flows/7hFAFSSQ33KKPwfGcoEB/view) requires an invited viewer.
- **Technical guardrails:** eSync handles campaign targeting, delivery, multi-ECU coordination, and fleet reporting. RHIVOS handles OS and application execution on the vehicle. OS updates use bootc A/B with sysboot/ukiboot recovery; app updates use Validator and Podman/systemd with app-level rollback. The diagrams describe an architecture, not an executed campaign or certification result.

## Experience design

Each page of the PDF is the visual for the matching Arcade step. Slides 1–8 establish the platform, ecosystem, and OTA architecture. Slides 9–14 carry the guided technical story. Slide 11 offers two visible hotspots: the full OS update on slide 12 and the container app update on slide 13. Both routes rejoin at the chain of trust on slide 14. Slides 15–18 preserve the rest of the deck, including the public-section marker, internal-only marker, resources, and customer opportunities page.

Every page offers a meaningful click or callout. The title and section pages use visible callouts. The dense diagrams use small hotspots with their explanations open by default, so viewers can read the guidance before clicking. Autoplay is disabled so the diagrams can be read. The two branch hotspots on slide 11 remain open by default, and all callout text remains editable.

## Step script and slide inventory

| # | PDF page and visible evidence | Viewer action or pause | Callout copy / interaction target | Route |
| --- | --- | --- | --- | --- |
| 1 | Title: Secure OTA for Software-defined Vehicles | Click opening callout | “Follow a secure update from cloud campaign to vehicle, then compare the OS and app paths.” | 2 |
| 2 | Red Hat In-Vehicle Operating System: open, ASIL-B, secure | Click the hotspot on the central ASIL-B card | “RHIVOS is the Linux-based in-vehicle foundation. The design centers on openness, functional safety, and security.” | 3 |
| 3 | Red Hat + eSync complementary foundations | Click the hotspot on the central eSync card | “OpenShift runs cloud workloads, eSync connects and updates, and RHIVOS runs software in the vehicle.” | 4 |
| 4 | Enabling the SDV ecosystem section title | Click transition callout | “Now follow the architecture from backend services into the vehicle and its target ECUs.” | 5 |
| 5 | High-level system architecture | Click the hotspot on Gateway ECU | “The OEM cloud builds and signs artifacts, eSync schedules delivery, and the gateway coordinates updates to RHIVOS and other ECUs.” | 6 |
| 6 | OTA integration architecture | Click the central hotspot in the RHIVOS domain | “eSync manages the campaign. Its client on RHIVOS authenticates and orchestrates delivery to target ECUs, then reports status to the server.” | 7 |
| 7 | Secure OTA updates: three-column explanation | Click the central hotspot in the vehicle gateway column | “Read left to right: cloud campaign and security, vehicle orchestration and A/B updates, then target-device flashing and verification.” | 8 |
| 8 | Red Hat Architecture section title | Click transition callout | “Next, inspect the generic architecture and the separate OS and application update paths.” | 9 |
| 9 | Secure OTA overview and business drivers | Select callout arrow | “Follow an update from campaign to vehicle—and see how each path recovers from failure.” | 10 |
| 10 | Logical diagram and responsibility boundary | Select callout arrow | “eSync targets vehicles and delivers the campaign. RHIVOS applies the update on the vehicle. Follow the handoff between them.” | 11 |
| 11 | Schematic system architecture; bootc/OSTree and Podman/systemd | Select one visible hotspot | “Explore the full OS update” / “Explore the container app update” | 12 / 13 |
| 12 · OS | OS update flow; A/B slots and health check | Select callout arrow | “For an OS update, bootc stages the image on the inactive A/B slot. After reboot, sysboot checks health; ukiboot can return to the previous slot.” | 14 |
| 13 · app | Container workload update; Validator, Quadlets, Podman/systemd | Select callout arrow | “For an app update, Validator checks the signed package and Quadlets before Podman and systemd install it. A failed health check restores the prior signed app—no OS reboot.” | 14 |
| 14 · shared | End-to-end chain of trust | Select callout arrow | “Trust is checked across the chain: signed artifacts, authenticated delivery, vehicle verification, secure boot, and runtime controls. The vehicle reports the outcome to eSync for fleet evidence.” | 15 |
| 15 | Thank You / end of public section | Click section-ending callout | “The public architecture walkthrough ends here. Continue to the internal resources and discussion pages.” | 16 |
| 16 | Internal Only marker | Click internal-use callout | “The remaining pages are internal-only. Keep this walkthrough with the intended Red Hat audience.” | 17 |
| 17 | Resources: architecture, repository, demo, video, blog, contacts | Click the hotspot beside Resources | “Use the listed architecture, repository, demo, video, blog, and team contacts for follow-up.” | 18 |
| 18 | Customer Opportunities/Wins? | Read the closing callout | “Which customer opportunity would benefit from staged, verifiable OTA updates? Use this slide to guide the next discussion.” | End |

## Production and review

- **Build method:** Continued the existing signed-in Arcade draft. Rendered all 18 PDF pages as slide images, inserted pages 1–8 before the six existing technical scenes, and inserted pages 15–18 after them. Added on-slide callouts or hotspots to every imported page and kept the technical callouts, branch hotspots, and convergence at the trust slide. The final callout has no advance button.
- **Changes from source:** None of the 18 pages was omitted or reordered. The branch on page 11 lets viewers choose a route, so a single playthrough visits either page 12 or page 13; the other remains available through the alternate hotspot.
- **Access:** Set the external viewer link to **Only those invited** after finding that the deck includes internal-only pages. The draft is unpublished.
- **Verification:** In the Arcade editor, observed 18 nodes and the edges through the OS and app branches. In the player, clicked each interaction from pages 1–11, selected the app route on page 11, and continued through page 18. The OS route to page 14 was verified in an earlier player pass. Confirmed that the imported pages pause for manual navigation and that the hotspot explanations are open before the viewer clicks. The final frame shows the closing prompt without a replay arrow.
- **Readability:** Dense architecture labels remain small at normal player size because the original slide is shown in full. Review on the intended display size if focused zoom scenes are needed.
- **Handoff:** Review the [Arcade draft](https://app.arcade.software/flows/7hFAFSSQ33KKPwfGcoEB/edit) and invite the intended internal audience before sharing the [preview](https://app.arcade.software/flows/7hFAFSSQ33KKPwfGcoEB/view).
