#!/usr/bin/env bash
# One observation branch. Do not upload the private work directory.
set -euo pipefail
umask 077
test "$GITHUB_EVENT_NAME" = push
test "$GITHUB_REF" = "refs/heads/observe/40-paired-home-reentry"
test "$(git rev-parse HEAD)" = "$GITHUB_SHA"
printf 'Observation SHA: %s\n' "$GITHUB_SHA"

sdk="$ANDROID_HOME"
export PATH="$sdk/platform-tools:$sdk/cmdline-tools/latest/bin:$PATH"
export JAVA_HOME="$JAVA_HOME_21_X64"
export PATH="$JAVA_HOME/bin:$PATH"
image='system-images;android-28;default;x86'
work="$RUNNER_TEMP/paired-first-run-reentry"
mkdir -m 700 "$work"

blocked() {
    printf 'BLOCKED paired preparation [%s]\n' "$1" >&2
    exit 1
}

# Same authorized image, KVM and network isolation as Classic, never a fallback image.
sdkmanager "$image" <<< y > "$work/sdk-image.log" 2>&1 || blocked sdk-image
test -d "$sdk/system-images/android-28/default/x86" || blocked sdk-image
if [[ ! -x "$sdk/emulator/emulator" ]]; then
    sdkmanager "emulator" > "$work/sdk-emulator.log" 2>&1 || blocked sdk-emulator
fi
test -c /dev/kvm || blocked kvm
sudo chown "$(id -un)" /dev/kvm > "$work/kvm.log" 2>&1 || blocked kvm
sdkmanager "platforms;android-35" "build-tools;35.0.0" > "$work/sdk-build.log" 2>&1 ||
    blocked sdk-build
python3 -B tools/build/ci_compiler.py > "$work/compiler.log" 2>&1 || blocked compiler
./gradlew --no-daemon --dependency-verification strict :app:assembleDebug \
    > "$work/candidate-build.log" 2>&1 || blocked candidate-build

replay_one() {
    local track=$1
    export ANDROID_AVD_HOME="$work/avds"
    mkdir -p "$ANDROID_AVD_HOME"
    if ! echo no | avdmanager create avd -n "$track" -k "$image" > "$work/$track-avd.log" 2>&1 ||
            [[ ! -s "$ANDROID_AVD_HOME/$track.ini" ]]; then
        return 1
    fi
    sudo unshare --net bash -eu -c '
        ip link set lo up
        test "$(ip -o link show | wc -l)" = 1
        exec sudo -u "$1" -H env ANDROID_HOME="$2" PATH="$3" bash tests/parity/offline.sh "$4" "$5" "$6" paired-first-run-reentry
    ' -- "$(id -un)" "$sdk" "$PATH" "$work" "$track" "$2" > "$work/$track-private.log" 2>&1
}

official=0
if replay_one official upstream/official-2.7.6.apk; then official=1; fi
candidate=skip
if [[ "$official" = 1 ]]; then
    candidate=0
    if replay_one candidate app/build/outputs/apk/debug/app-debug.apk; then candidate=1; fi
fi
python3 -B tools/verification/paired_first_run_observation.py summary "$work" "$official" "$candidate"
