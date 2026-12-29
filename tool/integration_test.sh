#!/usr/bin/env bash
#
# Runs the journeys in integration_test/ on the one connected Android device.
#
# Needs: one device in `adb devices`.

set -euo pipefail

cd "$(dirname "$0")/.."

failed=()

for test in integration_test/*_test.dart; do
  # a failed journey never exits on its own, so ci stops it.
  # flutter also lists desktop and web targets, so name the adb device
  ${CI:+timeout 6m} flutter test "$test" \
    -r github \
    -d "$(adb get-serialno)" \
    --flavor dev \
    --dart-define-from-file=dart_define/dev.json || failed+=("$test")
done

if [ ${#failed[@]} -gt 0 ]; then
  printf 'failed: %s\n' "${failed[@]}"
  exit 1
fi
