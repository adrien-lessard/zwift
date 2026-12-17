#!/usr/bin/env bash
# Re-pin both submodules to the latest commit of their upstream default branch
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "${root}"

for sub in netbrain-zwift qdomyos-zwift; do
    # Drop applied patches so the checkout can move
    if [[ -e "${sub}/.git" ]]; then git -C "${sub}" checkout -- .; fi
    git submodule update --init --remote --recursive "${sub}"
    echo "${sub}: $(git -C "${sub}" log -1 --format='%h %cs %s')"
done

for patch in patches/qdomyos-zwift-*.patch; do
    if ! git -C qdomyos-zwift apply --check "../${patch}" 2> /dev/null; then
        echo "WARNING: ${patch} no longer applies, refresh it" >&2
    fi
done

git add netbrain-zwift qdomyos-zwift
git status --short
echo "Review, then commit the new pins"
