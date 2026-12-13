#!/usr/bin/env bash
# Every track gets a fresh AVD and a separate loopback-only network namespace.
set -euo pipefail
sdk="$ANDROID_HOME"
export PATH="$sdk/platform-tools:$sdk/cmdline-tools/latest/bin:$PATH"
export JAVA_HOME="$JAVA_HOME_21_X64"
export PATH="$JAVA_HOME/bin:$PATH"
image='system-images;android-28;default;x86'
work="$RUNNER_TEMP/classic"
apk=app/build/outputs/apk/debug/app-debug.apk

replay() {
    echo "Starting isolated $1 pass"
    export ANDROID_AVD_HOME="$work/avds"
    mkdir -p "$ANDROID_AVD_HOME"
    echo no | avdmanager create avd -n "$1" -k "$image" > "$work/avd.log"
    test -s "$ANDROID_AVD_HOME/$1.ini"
    sudo unshare --net bash -eu -c '
        ip link set lo up
        test "$(ip -o link show | wc -l)" = 1
        exec sudo -u "$1" -H env ANDROID_HOME="$2" PATH="$3" bash tests/parity/offline.sh "$4" "$5" "$6"
    ' -- "$(id -un)" "$sdk" "$PATH" "$work" "$1" "$2"
}

if [[ "$1" == reference ]]; then
    mkdir -m 700 "$work"
    python3 -m pip install --only-binary=:all: Pillow==12.3.0
    echo "Preparing Android SDK"
    # Accept the SDK license for this named API 28 test image only.
    sdkmanager "$image" <<< y | tr '\r' '\n' | tail -12
    test -d "$sdk/system-images/android-28/default/x86"
    if [[ ! -x "$sdk/emulator/emulator" ]]; then
        sdkmanager "emulator" | tr '\r' '\n' | tail -8
    fi
    echo "Enabling KVM"
    sudo chown "$(id -un)" /dev/kvm
    replay official upstream/official-2.7.6.apk
    exit
fi

base="$work/base-source"
mkdir "$base"
git archive HEAD^1 -- app gradle gradlew gradlew.bat settings.gradle gradle.properties \
    tools/build tools/verification tests/device experiments/launcher3 experiments/gradle-recovery/scripts | tar -x -C "$base"
sdkmanager "platforms;android-35" "build-tools;35.0.0" > "$work/build-sdk.log"
for source in "$base" "$PWD"; do
    echo "Assembling clean debug target"
    (cd "$source" && ./gradlew --no-daemon --dependency-verification strict :app:assembleDebug) \
        > "$work/build.log" 2>&1 || { echo "Debug assembly failed"; exit 1; }
done
replay base "$base/$apk"
replay candidate "$apk"
python3 -B tools/verification/classic_parity.py gate "$work"
