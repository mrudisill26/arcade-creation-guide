#!/bin/sh
set -eu

if [ "$#" -ne 1 ] || [ -z "$1" ]; then
    printf 'Usage: sh scripts/export-guide.sh NEW_DIRECTORY\n' >&2
    exit 2
fi

case "$1" in
    /*) destination=$1 ;;
    *) destination=./$1 ;;
esac

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)

# List individual files so new project material stays outside the export.
set -- \
    .gitignore \
    README.md \
    AGENTS.md \
    CONTRIBUTING.md \
    examples/notification-settings.md \
    messaging/README.md \
    messaging/ai.md \
    messaging/ansible.md \
    messaging/cross-platform.md \
    messaging/lightwell.md \
    messaging/openshift.md \
    messaging/rhel.md \
    skills/analyze-arcades/SKILL.md \
    skills/architecture-to-arcade/SKILL.md \
    skills/create-interactive-demo/SKILL.md \
    skills/video-to-arcade/SKILL.md \
    skills/write-callouts/SKILL.md \
    specs/TEMPLATE.md \
    specs/press-release-to-interactive-experience.md \
    standards/DEMO_STANDARDS.md

for file do
    if [ ! -f "$repo_root/$file" ] || [ -L "$repo_root/$file" ]; then
        printf 'Expected a regular guide file: %s\n' "$file" >&2
        exit 1
    fi
done

mkdir -- "$destination"
for file do
    mkdir -p -- "$destination/$(dirname -- "$file")"
    cp -- "$repo_root/$file" "$destination/$file"
done
