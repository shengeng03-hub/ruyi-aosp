#!/bin/bash
# Generate vendor makefiles for ruyi from proprietary-files.txt.
set -euo pipefail

DEVICE=ruyi
VENDOR=xiaomi

# shellcheck disable=SC1091
source "$(dirname "${BASH_SOURCE[0]}")/../../../tools/extract-utils/extract_utils.sh" 2>/dev/null || {
  echo "extract-utils not found. Run this inside a LineageOS source tree." >&2
  exit 1
}

setup_vendor "${DEVICE}" "${VENDOR}" "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
write_headers
write_makefiles "$(dirname "${BASH_SOURCE[0]}")/proprietary-files.txt" true
write_footers
