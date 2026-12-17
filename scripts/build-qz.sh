#!/usr/bin/env bash
# Build qdomyos-zwift with the patches from patches/ applied
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
qz="${root}/qdomyos-zwift"

git -C "${root}" submodule update --init --recursive qdomyos-zwift

for patch in "${root}"/patches/qdomyos-zwift-*.patch; do
    if git -C "${qz}" apply --reverse --check "${patch}" 2> /dev/null; then
        echo "Already applied: $(basename "${patch}")"
    else
        git -C "${qz}" apply "${patch}"
        echo "Applied: $(basename "${patch}")"
    fi
done

cd "${qz}/src"
nice -n 19 qmake qdomyos-zwift.pro
nice -n 19 make -j"$(nproc)"

# Keep the binary, drop the object files
nice -n 19 make clean > /dev/null

echo "Built ${qz}/src/qdomyos-zwift"
