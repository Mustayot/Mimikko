#!/usr/bin/env bash
# Called only inside offline.sh's isolated, unrooted, radio-disabled AVD.
set -euo pipefail
apk=${1:?expected standalone APK}
pkg=org.mimikko.classicvisualprobe
component="$pkg/org.mimikko.launcher.companion.VisualProbeRunner"
blocked() { echo "BLOCKED synthetic Android: $1" >&2; exit 2; }
[[ ${ANDROID_SERIAL:-} == emulator-5554 && -s "$apk" ]] || blocked target
links=$(ip -o link show) || blocked isolation
[[ "$links" != *$'\n'* && "$links" == *": lo:"* ]] || blocked isolation
target() { timeout --kill-after=2s 60s adb -s "$ANDROID_SERIAL" "$@"; }
packages=$(target shell pm list packages -u "$pkg") || blocked package-query
[[ -z "$packages" ]] || blocked existing-package
size=$(stat -c '%s' "$apk")
# API 28's -R disables replacement even if a conflicting install races the query.
result=$(target shell -T cmd package install -R --pkg "$pkg" -S "$size" < "$apk") || blocked install
[[ "${result%$'\r'}" == Success ]] || blocked install-response
echo 'Starting isolated synthetic EGL and TextureView check'
status=0
timeout --kill-after=2s 90s adb -s "$ANDROID_SERIAL" shell -T am instrument -w -r \
    -e classic_visual_mode synthetic "$component" > "${apk%/*}/result.txt" || status=$?
python3 -B tests/parity/classic-visual-result.py "$status" "${apk%/*}/result.txt"
