#!/usr/bin/env bash
# Hosted candidate only. No original APK, personal profile or artifact upload.
set -euo pipefail
sdk="$ANDROID_HOME"
export PATH="$sdk/platform-tools:$sdk/cmdline-tools/latest/bin:$PATH"
image='system-images;android-28;default;x86'
python3 -m pip install --only-binary=:all: Pillow==12.3.0
sdkmanager "emulator" "platform-tools" "$image" > "$RUNNER_TEMP/parity-sdk.log" 2>&1
echo no | avdmanager create avd -n classic -k "$image" > "$RUNNER_TEMP/parity-avd.log" 2>&1
sudo setfacl -m "u:$(id -un):rw" /dev/kvm
serial=emulator-5554
export ANDROID_SERIAL="$serial"
"$sdk/emulator/emulator" @classic -port 5554 -no-window -no-snapshot -no-audio -no-boot-anim \
    -gpu swiftshader_indirect -skin 1080x1920 -prop persist.sys.locale=zh-CN \
    > "$RUNNER_TEMP/parity-emulator.log" 2>&1 &
pid=$!
trap 'kill "$pid" 2>/dev/null || true' EXIT
timeout 240 bash -c 'until [[ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d "\r")" == 1 ]]; do sleep 2; done'
adb shell svc wifi disable
adb shell svc data disable
adb shell wm size 1080x1920
adb shell wm density 420
adb shell settings put system font_scale 1.0
for setting in window_animation_scale transition_animation_scale animator_duration_scale; do
    adb shell settings put global "$setting" 1.0
done
adb shell input keyevent KEYCODE_WAKEUP
adb shell wm dismiss-keyguard
apk=app/build/outputs/apk/debug/app-debug.apk
adb install "$apk" > "$RUNNER_TEMP/parity-install.log" 2>&1
python3 -B tools/verification/classic_parity.py capture candidate --apk "$apk" \
    --serial "$serial" --isolated --out "$RUNNER_TEMP/parity-candidate"
