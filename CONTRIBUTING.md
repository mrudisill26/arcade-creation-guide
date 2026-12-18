# Contribute to the Arcade creation guide

Fix unclear instructions, share a reproducible example, or suggest a workflow the guide should cover. For a small edit, open a pull request. For a new workflow or a change that affects several workflows, open an issue so we can discuss the audience and expected result.

- Use plain language. Give each step one action, use the labels people see on screen, and describe how to recognize the result.
- Edit the relevant `SKILL.md` for workflow changes. When you add or rename a workflow, update the links in the README and `AGENTS.md`.
- Update the [demo standards](standards/DEMO_STANDARDS.md) for guidance that applies across workflows. Put product-specific naming, claims, and brand guidance in `standards/products/`.
- When a change affects existing users, add a note under **Unreleased** in the [changelog](CHANGELOG.md). Include migration instructions if a workflow path, agent instruction, or required brief field changes.
- Put exercises in `examples/` and include enough source material for readers to try them. Use fictional data or material cleared for public sharing.
- Add live examples to [Published Arcade demos](examples/published-demos.md). Include the learner outcome, the result viewers can see, and a public viewer link.
- Before opening a pull request, follow the changed instructions from the perspective of a first-time reader and check any links you added. In the pull request, explain what changed and how you verified it.

Keep customer material, private links, and workspace exports out of issues, pull requests, and examples.
