#!/usr/bin/env bash
# Install the apt packages needed to build qdomyos-zwift
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
mapfile -t packages < "${root}/deps.txt"
sudo apt install "${packages[@]}"
