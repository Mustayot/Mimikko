#!/usr/bin/env bash
set -euo pipefail
work=$1
name=$2
apk=$3
test "$(ip -o link show | wc -l)" = 1
export ANDROID_SERIAL=emulator-5554
export ANDROID_AVD_HOME="$work/avds"
source "$(dirname "$0")/emulator_lifecycle.sh"
pid=""
trap cleanup_replay EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
start_adb
"$ANDROID_HOME/emulator/emulator" "@$name" -port 5554 -no-window -no-snapshot -no-audio \
    -no-boot-anim -gpu swiftshader -skin 1080x1920 \
    > "$work/emulator.log" 2>&1 &
pid=$!
wait_for_boot 240

# Bound subsequent guest setup and installation commands as well.
adb() {
    local status
    if timeout --kill-after=2s 60s adb "$@" 2>> "$work/$name-adb.log"; then
        return 0
    else
        status=$?
        echo "BLOCKED isolated ADB operation failed (exit $status)" >&2
        return "$status"
    fi
}
echo "Disabling guest radios"
# Telephony can come up after sys.boot_completed. Disconnect the virtual
# modem first, then wait for Android to remove both families of routes.
adb emu gsm data off > "$work/modem.log"
# Only the disposable AOSP guest is affected. adb uses the emulator
# transport, independent of the virtual Ethernet link.
adb root > "$work/guest.log"
adb wait-for-device
adb shell settings put global airplane_mode_on 1
adb shell am broadcast -a android.intent.action.AIRPLANE_MODE --ez state true > "$work/airplane.log"
for attempt in {1..12}; do
    adb shell svc wifi disable
    adb shell svc data disable
    adb shell 'for nic in eth0 eth1 wlan0 radio0 rmnet0; do
        if [ -d /sys/class/net/$nic ]; then ip link set dev "$nic" down; fi
    done'
    sleep 2
    routes=$(adb shell ip -4 route show table all && adb shell ip -6 route show table all)
    if ! grep -q '^default ' <<< "$routes" &&
        [[ "$(adb shell settings get global mobile_data | tr -d '\r')" == 0 ]] &&
        [[ "$(adb shell settings get global wifi_on | tr -d '\r')" == 0 ]]; then
        break
    fi
done
if grep -q '^default ' <<< "$routes"; then
    echo "BLOCKED guest still has a default route"
    awk '/^default / {for(i=1;i<NF;i++) if ($i=="dev" && $(i+1) ~ /^[a-z]+[0-9]+$/) print $(i+1)}' <<< "$routes"
    exit 1
fi
adb unroot > "$work/guest.log"
adb wait-for-device
adb shell wm size 1080x1920
adb shell wm density 420
adb shell settings put system font_scale 1.0
for setting in window_animation_scale transition_animation_scale animator_duration_scale; do
    adb shell settings put global "$setting" 1.0
done
adb shell input keyevent KEYCODE_WAKEUP
adb shell wm dismiss-keyguard
adb shell input keyevent KEYCODE_HOME
sleep 3
adb shell am get-config | head -1 | grep -o "en-rUS"
echo "Installing single track"
track=candidate
args=(--apk "$apk")
if [[ "$name" == official ]]; then
    track=l1
    args=()
    python3 -B -c 'import sys; sys.path.insert(0,"tools/verification"); import classic_parity as p; p.require(p.digest(p.Path(sys.argv[1]).read_bytes()) == p.L1,"L1 pin mismatch")' "$apk"
fi
adb install "$apk" > "$work/install.log" 2>&1
python3 -B tools/verification/classic_parity.py capture "$track" "${args[@]}" \
    --serial "$ANDROID_SERIAL" --isolated --out "$work/$name"
