# Share and version the guide

## Share a copy

Share the reusable guide as a ZIP or through a separate Git repository. The working checkout includes project briefs and Git history tied to specific demos. The export copies only the reusable files listed in the script.

From the repo root, run the following command with a new destination directory.

```sh
sh scripts/export-guide.sh ../arcade-guide-share
```

Review the export for your intended audience. For a one-time handoff, zip the folder and share it with those recipients. If people want to clone it and pull updates, initialize a fresh repository from the export and grant access to the intended audience.

## Mark a version

In the shared repository, commit the reviewed files and tag that commit `v0.1.0`. The tag gives readers a version they can keep using. Use the [changelog entry](CHANGELOG.md#v010) as release notes if you also create a GitHub release.

```sh
git tag -a v0.1.0 -m "Release v0.1.0"
git push origin v0.1.0
```

## Later releases

1. Export the guide to a fresh staging directory. Apply the changes to a branch in the shared repository. Review any removed or moved files and preserve any existing license and attribution.
2. Check compatibility with previous releases. Keep existing workflow paths and required brief fields when practical. If an update requires work from readers, give the old and new instructions in the changelog.
3. Choose a version. Use a patch release such as `v0.1.1` for fixes that preserve existing use. Use a minor release such as `v0.2.0` for new workflows or changes to how readers use the guide. While the guide is on `0.x`, flag breaking changes in the minor release notes. After `v1.0.0`, use a major version for breaking changes.
4. Move the relevant **Unreleased** notes to the new version on the release branch. Review and merge it, then tag the final release commit and publish the notes from that tag. Leave existing tags in place so readers can keep using the version they pinned.

When adding a reusable file to the guide, update the file list in `scripts/export-guide.sh` and verify that the export includes every local file linked by the guide.

## If you decide to publish for public reuse

Confirm which files can be shared publicly, who can license them, and what terms apply. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) is an option for the Markdown guide. Add the approved license and attribution before publishing.
