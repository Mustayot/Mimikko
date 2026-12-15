#!/usr/bin/env bash
# Candidate-only disposable AVD. Do not sample or install the L1 APK here.
set -euo pipefail
journey=${1:-companion}
case "$journey" in
    companion|first-run|both) ;;
    *) echo "Unsupported candidate journey" >&2; exit 2 ;;
esac
sdk="$ANDROID_HOME"
export PATH="$sdk/platform-tools:$sdk/cmdline-tools/latest/bin:$PATH"
export JAVA_HOME="$JAVA_HOME_21_X64"
export PATH="$JAVA_HOME/bin:$PATH"
image='system-images;android-28;default;x86'
work="$RUNNER_TEMP/companion-fixture"
apk=app/build/outputs/apk/debug/app-debug.apk

mkdir -m 700 "$work"
trap 'rm -rf -- "$work"' EXIT
python3 -m pip install --only-binary=:all: Pillow==12.3.0
sdkmanager "platforms;android-35" "build-tools;35.0.0" "$image" <<< y > "$work/sdk.log"
test -d "$sdk/system-images/android-28/default/x86"
if [[ ! -x "$sdk/emulator/emulator" ]]; then
    sdkmanager emulator > "$work/emulator-sdk.log"
fi
sudo chown "$(id -un)" /dev/kvm
# Validation-only instrumentation. The pinned synthetic tone belongs to the test APK alone.
python3 -B tests/parity/write_platform_tone.py
if ! ./gradlew --no-daemon --dependency-verification strict :app:assembleDebug :app:assembleDebugAndroidTest > "$work/build.log" 2>&1; then
    python3 -B tools/verification/home_failure.py gradle 1 "$work/build.log" || true
    exit 1
fi
export ANDROID_AVD_HOME="$work/avds"
mkdir "$ANDROID_AVD_HOME"
echo no | avdmanager create avd -n companion-fixture -k "$image" > "$work/avd.log"
test -s "$ANDROID_AVD_HOME/companion-fixture.ini"
sudo unshare --net bash -eu -c '
    ip link set lo up
    test "$(ip -o link show | wc -l)" = 1
    exec sudo -u "$1" -H env ANDROID_HOME="$2" PATH="$3" CLASSIC_PLATFORM_PROBE=1 bash tests/parity/offline.sh "$4" companion-fixture "$5" "$6"
' -- "$(id -un)" "$sdk" "$PATH" "$work" "$apk" "$journey"
