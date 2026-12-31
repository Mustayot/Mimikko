#!/bin/bash
# The existing isolated offline.sh route checks unrooted guest, radios and default routes.
set -euo pipefail
work=${1:?placement APK directory}
pkg=org.mimikko.classicplacementprobe
component="$pkg/org.mimikko.launcher.companion.PlacementRunner"
[[ ${ANDROID_SERIAL:-} == emulator-5554 ]] || exit 2
links=$(ip -o link show)
[[ "$links" != *$'\n'* && "$links" == *": lo:"* ]] || exit 2
target() { timeout --kill-after=2s 60s adb -s "$ANDROID_SERIAL" "$@"; }
for variant in A B bad; do
    apk="$work/$variant.apk"
    test -s "$apk"
    [[ -z "$(target shell pm list packages -u "$pkg")" ]]
    size=$(stat -c '%s' "$apk")
    result=$(target shell -T cmd package install -R --pkg "$pkg" -S "$size" < "$apk")
    [[ "${result%$'\r'}" == Success ]]
    status=0
    timeout --kill-after=2s 100s adb -s "$ANDROID_SERIAL" shell -T am instrument -w -r \
        -e variant "$variant" "$component" > "$work/$variant.txt" || status=$?
    # Public output contains only authored synthetic fixture coordinate receipts and stages.
    python3 -B tests/parity/p1-native-result.py "$variant" "$status" "$work/$variant.txt"
    [[ "$(target shell pm uninstall "$pkg" | tr -d '\r')" == Success ]]
done
