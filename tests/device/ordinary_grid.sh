#!/usr/bin/env bash
# Opt-in ordinary application witness, separate from official/paired Classic replay.
set -euo pipefail
sdk="$ANDROID_HOME"
export PATH="$sdk/platform-tools:$sdk/cmdline-tools/latest/bin:$PATH"
image='system-images;android-28;default;x86'
mode=${1:-prepare}
if [[ "$mode" == prepare ]]; then
    hosted=false
    if [[ "${GITHUB_ACTIONS:-}" == true && "${RUNNER_ENVIRONMENT:-}" == github-hosted ]]; then
        if [[ "${GITHUB_EVENT_NAME:-}" == workflow_dispatch &&
              "${GITHUB_REF:-}" == refs/heads/test/ordinary-grid-api28 ]]; then
            hosted=true
        elif [[ "${GITHUB_EVENT_NAME:-}" == push && "${GITHUB_RUN_ATTEMPT:-}" == 1 &&
                "${GITHUB_WORKFLOW_REF:-}" == "$GITHUB_REPOSITORY/.github/workflows/ordinary-grid-witness.yml@$GITHUB_REF" ]]; then
            python3 -B "$(dirname "$0")/ordinary_grid_request.py"
            hosted=true
        fi
    fi
    if [[ "$hosted" != true ]]; then
        echo 'BLOCKED ordinary witness requires its explicitly dispatched disposable hosted runner'
        exit 1
    fi
    work=$(mktemp -d "$RUNNER_TEMP/ordinary-grid.XXXXXX")
    export ANDROID_AVD_HOME="$work/avds"
    mkdir -m 700 "$ANDROID_AVD_HOME"
    sdkmanager "$image" <<< y > "$work/image.log" 2>&1 || {
        echo 'BLOCKED provisioning official API 28 x86 system image'; exit 1;
    }
    if [[ ! -x "$sdk/emulator/emulator" ]]; then
        sdkmanager emulator > "$work/sdk-emulator.log" 2>&1 || {
            echo 'BLOCKED provisioning SDK emulator'; exit 1;
        }
    fi
    test -c /dev/kvm || { echo 'BLOCKED this hosted runner did not expose KVM'; exit 1; }
    sudo chown "$(id -un)" /dev/kvm
    echo no | avdmanager create avd -n ordinary-grid -k "$image" > "$work/avd.log"
    test -s "$ANDROID_AVD_HOME/ordinary-grid.ini"
    apk="$PWD/app/build/outputs/apk/debug/app-debug.apk"
    test -s "$apk"
    sudo unshare --net bash -eu -c '
        ip link set lo up
        test "$(ip -o link show | wc -l)" = 1
        exec sudo -u "$1" -H env ANDROID_HOME="$2" PATH="$3" bash "$4" isolated "$5" "$6"
    ' -- "$(id -un)" "$sdk" "$PATH" "$PWD/tests/device/ordinary_grid.sh" "$work" "$apk"
    exit
fi
[[ "$mode" == isolated && $# == 3 ]]
work=$2
apk=$3
name=ordinary-grid
export ANDROID_SERIAL=emulator-5554 ANDROID_AVD_HOME="$work/avds"
# Measure the host network namespace, not guest Wi-Fi/data radio settings.
test "$(ip -o link show | wc -l)" = 1
ip -o link show lo | grep -q 'LOOPBACK'
echo 'host_runner_network_namespace=loopback_only; guest_radios=NOT_MEASURED'
source "$(dirname "$0")/../parity/emulator_lifecycle.sh"
pid=""
trap cleanup_replay EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
start_adb
"$sdk/emulator/emulator" "@$name" -port 5554 -no-window -no-snapshot -no-audio \
    -no-boot-anim -gpu swiftshader -skin 1080x1920 > "$work/emulator.log" 2>&1 &
pid=$!
wait_for_boot 240
python3 -B "$(dirname "$0")/ordinary_grid.py" "$apk"
