#!/usr/bin/env bash
# Start QZ headless, then Zwift; stop QZ when Zwift exits
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"
qz="${root}/qdomyos-zwift/src/qdomyos-zwift"

if [[ ! -x ${qz} ]]; then
    echo "QZ not built, run scripts/build-qz.sh first" >&2
    exit 1
fi

if pgrep -x qdomyos-zwift > /dev/null; then
    echo "QZ already running, reusing it"
else
    # QZ writes files to its working directory
    state="${XDG_STATE_HOME:-${HOME}/.local/state}/qdomyos-zwift"
    mkdir -p "${state}"
    (cd "${state}" && exec "${qz}" -no-gui -no-virtual-device-bluetooth -no-log) &
    qz_pid=$!
    trap 'kill -INT "${qz_pid}" 2> /dev/null; wait "${qz_pid}" 2> /dev/null' EXIT
    echo "QZ started (pid ${qz_pid}), wake the trainer"
fi

ZWIFT_FG=1 zwift
