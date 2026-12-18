# Prepare a public release

This checkout includes project briefs and Git history tied to specific demos. Start a public repository from a fresh export of the guide.

From the repo root, run the following command with a new destination directory.

```sh
sh scripts/export-guide.sh ../arcade-guide-public
```

1. Review the exported files for material cleared for public sharing. Check links and attribution, including the product profiles. Keep project sources and drafts in their authorized workspaces.
2. Confirm who can license the guide. For this Markdown guide, consider [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/), which allows sharing and adaptation with attribution. If you also publish software, choose an [OSI-approved software license](https://opensource.org/licenses) for that code and document which license applies to each part. [Creative Commons explains the distinction for software and documentation](https://creativecommons.org/faq/#can-i-apply-a-creative-commons-license-to-software).
3. Once approved, add the license and attribution details to the export, and link the license from its README. Identify any third-party material whose terms need to be listed separately.
4. Initialize a new repository in the export directory. Review the first commit, then publish it to the intended public repository.

When adding a reusable file to the guide, update the file list in `scripts/export-guide.sh` and verify that the export includes every local file linked by the guide.
