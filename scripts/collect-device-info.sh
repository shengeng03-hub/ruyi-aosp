#!/bin/bash
# Collect read-only device info from a MIX Flip (ruyi) over adb.
# No root required. Output: device-info-<date>.txt in the current directory.
set -euo pipefail

OUT="device-info-$(date +%Y%m%d-%H%M%S).txt"

if ! command -v adb >/dev/null 2>&1; then
  echo "adb not found. Install Android platform-tools first." >&2
  exit 1
fi

{
  echo "== adb devices =="
  adb devices
  echo
  echo "== getprop (selected) =="
  adb shell getprop | grep -E \
    'ro\.product\.|ro\.build\.|ro\.boot\.|ro\.treble\.|ro\.vndk\.|ro\.virtual_ab\.|ro\.hardware|ro\.board\.platform|ro\.soc\.' || true
  echo
  echo "== partitions =="
  adb shell ls -l /dev/block/by-name || true
  echo
  echo "== display =="
  adb shell dumpsys display | head -n 200 || true
  echo
  echo "== window displays =="
  adb shell dumpsys window displays | head -n 100 || true
  echo
  echo "== sensors =="
  adb shell dumpsys sensorservice | head -n 100 || true
  echo
  echo "== packages (xiaomi/miui/hyperos related) =="
  adb shell pm list packages | grep -iE 'xiaomi|miui|hyperos|fold|cover' || true
} | tee "${OUT}"

echo
echo "Saved to ${OUT}. Review it before committing (remove serial numbers)."
