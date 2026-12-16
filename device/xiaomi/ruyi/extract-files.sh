#!/bin/bash
# Extract proprietary blobs for ruyi from a connected device or firmware dump.
# Skeleton: requires the LineageOS extract-utils helper in a full source tree.
set -euo pipefail

DEVICE=ruyi
VENDOR=xiaomi

# shellcheck disable=SC1091
source "$(dirname "${BASH_SOURCE[0]}")/../../../tools/extract-utils/extract_utils.sh" 2>/dev/null || {
  echo "extract-utils not found. Run this inside a LineageOS source tree." >&2
  echo "See docs/extract-blobs.md for the manual firmware-dump method." >&2
  exit 1
}

setup_vendor "${DEVICE}" "${VENDOR}" "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
extract "$(dirname "${BASH_SOURCE[0]}")/proprietary-files.txt" "${1:-adb}"
"$(dirname "${BASH_SOURCE[0]}")/setup-makefiles.sh"
