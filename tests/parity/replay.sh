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
        exec sudo -u "$1" -H env ANDROID_HOME="$2" PATH="$3" MIMIKKO_PAIRED_READER="$7" bash tests/parity/offline.sh "$4" "$5" "$6"
    ' -- "$(id -un)" "$sdk" "$PATH" "$work" "$1" "$2" "${MIMIKKO_PAIRED_READER:-false}"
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
git archive HEAD^1 -- archived/decoded/assets/china_cities.db $(cat app/guide-inputs.txt) app gradle gradlew gradlew.bat settings.gradle gradle.properties \
    tools/build tools/verification tests/device experiments/launcher3 experiments/gradle-recovery/scripts | tar -x -C "$base"
sdkmanager "platforms;android-35" "build-tools;35.0.0" > "$work/build-sdk.log"
df -h --output=avail "$work" 2>/dev/null || true
for source in "$PWD" "$base"; do
    if [[ "$source" == "$base" ]]; then
        echo "Assembling base"
        mkdir -p "$base/.gradle"
        cp -R .gradle/home-inputs "$base/.gradle/"
        cp gradle/wrapper/gradle-wrapper.jar "$base/gradle/wrapper/"
    else
        echo "Assembling candidate"
    fi
    (cd "$source" && ./gradlew --no-daemon --dependency-verification strict :app:assembleDebug) \
        > "$work/build.log" 2>&1 || {
        status=$?
        python3 -B tools/verification/home_failure.py gradle "$status" "$work/build.log"
        grep -oE '(OSError|PermissionError|FileNotFoundError|ValueError|CalledProcessError|HTTPError|PinnedInputFetchError|No space left on device|Permission denied|No such file or directory|[Ee]rror [0-9]{3}|prepare_home.py", line [0-9]+)' "$work/build.log" | tail -8 || true
        exit "$status"
    }
done
replay base "$base/$apk"
replay candidate "$apk"
python3 -B tools/verification/classic_parity.py gate "$work"
if [[ "${MIMIKKO_PAIRED_READER:-false}" == true ]]; then
    python3 -B tools/verification/paired_guide_reader.py compare "$work"
fi
