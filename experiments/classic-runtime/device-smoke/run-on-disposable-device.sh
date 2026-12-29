#!/bin/sh
# Explicit opt-in for one operator-selected, disposable single-user Android instance.
set -eu

if [ "${SMOKE_CONFIRM_DISPOSABLE_ANDROID:-}" != 1 ]; then
    echo 'Refusing to touch a device without explicit disposable-instance confirmation.' >&2
    exit 2
fi
serial=${SMOKE_DEVICE_SERIAL:?Set SMOKE_DEVICE_SERIAL to the already selected test instance}
case "$serial" in
    *[!a-zA-Z0-9._:-]* | -*) echo 'Invalid Android serial.' >&2; exit 2 ;;
esac
sdk=${ANDROID_HOME:?Set ANDROID_HOME to an installed Android SDK}
adb="$sdk/platform-tools/adb"
[ -x "$adb" ] || { echo 'Missing Android platform-tools.' >&2; exit 2; }
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
pkg=org.mimikko.classic.smoke

# Build here; do not accept an arbitrary caller-supplied APK.
apk=$(sh "$here/build.sh")
[ -f "$apk" ] && [ -s "$apk" ] || { echo 'Fresh smoke build unavailable.' >&2; exit 2; }

# -u includes retained packages. Any output (including ambiguous/error output) gates all writes.
packages=$("$adb" -s "$serial" shell -T cmd package list packages --user 0 -u "$pkg" 2>&1) || {
    printf 'Package lookup failed; no install: %s\n' "$packages" >&2
    exit 2
}
if [ -n "$packages" ]; then
    printf 'Package already present or lookup ambiguous; no install: %s\n' "$packages" >&2
    exit 2
fi

# The platform install flag -R explicitly denies replacement: merely omitting -r is insufficient.
# Do not retry without -R if it is not supported on the selected instance.
bytes=$(wc -c < "$apk" | tr -d '[:space:]')
install=$("$adb" -s "$serial" shell -T cmd package install -R --user 0 --pkg "$pkg" \
    -S "$bytes" - < "$apk" 2>&1) || {
    printf 'Fresh installation failed; no instrumentation: %s\n' "$install" >&2
    exit 1
}
if [ "$install" != 'Success' ]; then
    printf 'Fresh installation not confirmed; no instrumentation: %s\n' "$install" >&2
    exit 1
fi

# No automatic uninstall or reset. Discard the dedicated snapshot after recording evidence.
receipt=$(mktemp "${TMPDIR:-/tmp}/mimikko-classic-result.XXXXXXXX")
trap 'rm -f "$receipt"' EXIT
if ! "$adb" -s "$serial" shell -T am instrument --user 0 -w -r \
    "$pkg/org.mimikko.launcher.companion.SmokeRunner" > "$receipt"; then
    echo 'Android instrumentation transport failed.' >&2
    exit 1
fi

# TextStatusReporter (-w -r) prints the one stream bundle and its terminal
# result. SmokeRunner starts and ends the stream with a newline, so the
# reporter leaves an empty line before the terminal code. A partial stream,
# reordered or repeated marker, or a second receipt is not evidence.
set -- 'INSTRUMENTATION_RESULT: stream=' \
    'CLASSIC_TEXTURE_EGL_MEDIA=PASS' 'CLASSIC_PRODUCTION_VOICE=PASS' '' \
    'INSTRUMENTATION_CODE: -1'
if ! printf '%s\n' "$@" | cmp -s - "$receipt" &&
    ! printf '%s\r\n' "$@" | cmp -s - "$receipt"; then
    echo 'Incomplete or conflicting Android instrumentation result.' >&2
    exit 1
fi
cat "$receipt"
