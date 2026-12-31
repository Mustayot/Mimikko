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
# Isolated candidate experiment only; never change the official replay backend.
graphics=swiftshader
if [[ "${4:-}" == p1-native-synthetic ]]; then
    graphics=lavapipe
    sed -n '/^Pkg.Revision=/p' "$ANDROID_HOME/emulator/source.properties"
fi
"$ANDROID_HOME/emulator/emulator" "@$name" -port 5554 -no-window -no-snapshot -no-audio \
    -no-boot-anim -gpu "$graphics" -skin 1080x1920 \
    > "$work/emulator.log" 2>&1 &
pid=$!
if ! wait_for_boot 240; then
    if [[ "$graphics" == lavapipe ]]; then
        grep -Eim 4 'Invalid GPU mode|Unknown GPU mode|not a valid GPU mode|Valid modes|Unsupported GPU|GPU emulation is disabled|Failed to initialize (EGL|GL)' "$work/emulator.log" || :
    fi
    exit 2
fi

# Bound subsequent guest setup and installation commands as well.
profile_phase=
adb() {
    local status
    if timeout --kill-after=2s 60s adb -s "$ANDROID_SERIAL" "$@" 2>> "$work/$name-adb.log"; then
        return 0
    else
        status=$?
        if [[ -n "$profile_phase" ]]; then
            echo "Isolated ADB profile phase: $profile_phase" >&2
        fi
        echo "BLOCKED isolated ADB operation failed (exit $status)" >&2
        return "$status"
    fi
}
# adbd can drop its transport around a privilege change. Stay on this exact
# serial in the already isolated namespace; never restart the emulator or adb.
guest_adb() {
    timeout --kill-after=1s 4s adb -s "$ANDROID_SERIAL" "$@"
}

transport_closed() {
    case "$1" in
        'error: closed'|'adb: device offline'|'error: device offline'|'offline'|\
        "adb: unable to connect for $2: closed"|"adb: unable to connect for $2: device offline")
            return 0 ;;
        *) return 1 ;;
    esac
}

probing_transport() {
    transport_closed "$1" probe ||
        [[ "$1" == "error: device '$ANDROID_SERIAL' not found" ||
           "$1" == "adb: device '$ANDROID_SERIAL' not found" ]]
}

probe_guest() {
    local result
    kill -0 "$pid" 2>/dev/null || return 2
    if ! result=$(guest_adb get-state 2>&1); then
        if probing_transport "$result"; then return 1; else return 2; fi
    fi
    if [[ "$result" == offline ]]; then return 1; fi
    [[ "$result" == device ]] || return 2
    if ! result=$(guest_adb get-serialno 2>&1); then
        if probing_transport "$result"; then return 1; else return 2; fi
    fi
    [[ "$result" == "$ANDROID_SERIAL" ]] || return 2
    if ! result=$(guest_adb shell id -u 2>&1); then
        if probing_transport "$result"; then return 1; else return 2; fi
    fi
    guest_uid=${result//$'\r'/}
    [[ "$guest_uid" == 0 || "$guest_uid" == 2000 ]] || return 2
}

wait_for_guest() {
    local expected=$1 attempt
    for attempt in {1..8}; do
        if probe_guest; then
            if [[ -z "$expected" || "$guest_uid" == "$expected" ]]; then return 0; fi
        elif [[ "$?" == 2 ]]; then
            return 1
        fi
        sleep 1
    done
    return 1
}

transition_adbd() {
    local action=$1 expected=$2 output
    wait_for_guest "" || return 1
    if [[ "$guest_uid" == "$expected" ]]; then return 0; fi
    if ! output=$(guest_adb "$action" 2>&1); then
        transport_closed "$output" "$action" || return 1
        wait_for_guest "" || return 1
        # The first request may have taken effect just before adb disconnected.
        if [[ "$guest_uid" != "$expected" ]]; then
            echo "Reissuing isolated adb $action transition once"
            if ! output=$(guest_adb "$action" 2>&1); then
                transport_closed "$output" "$action" || return 1
            fi
        fi
    fi
    wait_for_guest "$expected"
}

guest_has_no_default_route() {
    local bytes errors line family=$3 status file="$work/$name-route-query.log"
    local sentinel='^unreachable[[:blank:]]+(default|::/0)[[:blank:]]+dev[[:blank:]]+lo([[:blank:]]+table[[:blank:]]+(unspec|0))?[[:blank:]]+proto[[:blank:]]+kernel[[:blank:]]+metric[[:blank:]]+4294967295[[:blank:]]+error[[:blank:]]+-101([[:blank:]]+pref[[:blank:]]+medium)?[[:blank:]]*$'
    # Check both streams independently. No warning or extra output is accepted.
    if ! guest_adb shell ip "$1" route show table all exact "$2" > "$file" 2> "$file.err"; then
        offline_failure=$family-query-error
        return 1
    fi
    if ! bytes=$(LC_ALL=C wc -c < "$file" 2>/dev/null) ||
       ! errors=$(LC_ALL=C wc -c < "$file.err" 2>/dev/null) ||
       [[ ! "$bytes" =~ ^(0|[1-9][0-9]*)$ || ! "$errors" =~ ^(0|[1-9][0-9]*)$ ]]; then
        offline_failure=$family-counter-error
        return 1
    fi
    if [[ "$errors" != 0 ]]; then
        offline_failure=$family-nonempty-output
        offline_detail=unclassified-output
        return 1
    fi
    if [[ "$bytes" == 0 ]]; then return 0; fi
    # Legacy IPv6 kernels can emit a reject/null entry for each routing table.
    # Every complete line must describe that exact nonforwarding kernel entry.
    # Count original bytes too: Bash read can silently discard NUL bytes.
    if [[ "$family" == ipv6 ]]; then
        local LC_ALL=C count=0 matched=0 valid=1
        while IFS= read -r line; do
            if [[ ! "${line%$'\r'}" =~ $sentinel ]]; then
                valid=0
                break
            fi
            count=$((count + ${#line} + 1))
            matched=$((matched + 1))
        done < "$file"
        if (( valid && matched > 0 && count == bytes )); then
            echo "Isolated IPv6 kernel reject sentinel verified (entries=$matched)"
            return 0
        fi
    fi
    status=nonempty-output
    if grep -Eq '^[[:space:]]*(unreachable|blackhole|prohibit|throw)[[:space:]]+(default|::/0|0\.0\.0\.0/0)([[:space:]]|$)' "$file"; then
        offline_detail=nonforwarding-default-present
    elif grep -Eq '^[[:space:]]*(unicast[[:space:]]+)?(default|::/0|0\.0\.0\.0/0)([[:space:]]|$)' "$file"; then
        offline_detail=default-prefix-present
    elif grep -q '[^[:space:]]' "$file"; then
        offline_detail=unclassified-output
    else
        offline_detail=whitespace-only
    fi
    offline_failure=$family-$status
    return 1
}

report_offline_failure() {
    echo "BLOCKED guest radios or routes before $1 (offline-check=$offline_failure)"
    if [[ -n "$offline_detail" ]]; then
        echo "Isolated route query detail: $offline_detail"
    fi
}

guest_offline() {
    local airplane mobile wifi
    offline_detail=
    guest_has_no_default_route -4 0.0.0.0/0 ipv4 || return 1
    guest_has_no_default_route -6 ::/0 ipv6 || return 1
    airplane=$(guest_adb shell settings get global airplane_mode_on 2>/dev/null) ||
        { offline_failure=airplane-read-error; return 1; }
    mobile=$(guest_adb shell settings get global mobile_data 2>/dev/null) ||
        { offline_failure=mobile-read-error; return 1; }
    wifi=$(guest_adb shell settings get global wifi_on 2>/dev/null) ||
        { offline_failure=wifi-read-error; return 1; }
    [[ "${airplane//$'\r'/}" == 1 ]] || { offline_failure=airplane-state-unconfirmed; return 1; }
    [[ "${mobile//$'\r'/}" == 0 ]] || { offline_failure=mobile-state-unconfirmed; return 1; }
    [[ "${wifi//$'\r'/}" == 0 ]] || { offline_failure=wifi-state-unconfirmed; return 1; }
}

echo "Disabling guest radios"
wait_for_guest "" || { echo "BLOCKED isolated guest identity before modem setup"; exit 1; }
# Telephony can come up after sys.boot_completed. Disconnect the virtual
# modem first, then wait for Android to remove both families of routes.
adb emu gsm data off > "$work/modem.log"
# Only the disposable AOSP guest is affected. adb uses the emulator
# transport, independent of the virtual Ethernet link.
transition_adbd root 0 || { echo "BLOCKED adb root transition"; exit 1; }
adb shell settings put global airplane_mode_on 1
adb shell am broadcast -a android.intent.action.AIRPLANE_MODE --ez state true > "$work/airplane.log"
for attempt in {1..12}; do
    adb shell svc wifi disable
    adb shell svc data disable
    adb shell 'for nic in eth0 eth1 wlan0 radio0 rmnet0; do
        if [ -d /sys/class/net/$nic ]; then ip link set dev "$nic" down; fi
    done'
    sleep 2
    if guest_offline; then break; fi
done
guest_offline || { report_offline_failure unroot; exit 1; }
transition_adbd unroot 2000 || { echo "BLOCKED adb unroot transition"; exit 1; }
profile_phase=display-size
adb shell wm size 1080x1920
profile_phase=display-density
adb shell wm density 420
profile_phase=font-scale
adb shell settings put system font_scale 1.0
for setting in window_animation_scale transition_animation_scale animator_duration_scale; do
    profile_phase="$setting"
    adb shell settings put global "$setting" 1.0
done
profile_phase=wake
adb shell input keyevent KEYCODE_WAKEUP
profile_phase=dismiss-keyguard
adb shell wm dismiss-keyguard
profile_phase=home
adb shell input keyevent KEYCODE_HOME
sleep 3
profile_phase=locale
adb shell am get-config | head -1 | grep -o "en-rUS"
profile_phase=
guest_offline || { report_offline_failure install; exit 1; }
# This mode never enters the ordinary install, UI automation or replay paths.
if [[ "${4:-}" == classic-visual-synthetic ]]; then
    [[ "$name" == companion-fixture && "$apk" == "$work/visual/classic-visual-probe.apk" ]] ||
        { echo 'BLOCKED unexpected synthetic target'; exit 2; }
    bash tests/parity/classic-visual-synthetic.sh "$apk"
    exit
fi
if [[ "${4:-}" == p1-native-synthetic ]]; then
    [[ "$name" == companion-fixture && "$apk" == "$work/placement/A.apk" ]] ||
        { echo 'BLOCKED unexpected placement target'; exit 2; }
    # Verify the actual active GLES renderer after boot. A command-line selection,
    # SwiftShader fallback, empty identity or generic emulator banner is not evidence.
    gl_line=$(adb shell dumpsys SurfaceFlinger | tr -d '\r' | grep -iE '^\s*GLES:' || :)
    if [[ -z "$gl_line" || "$gl_line" == *$'\n'* ]] ||
       ! grep -Eiq '(llvmpipe|lavapipe)' <<< "$gl_line" ||
       grep -Eiq 'swiftshader' <<< "$gl_line"; then
        printf 'BLOCKED: unqualified independent GLES renderer: %.350s\n' "$gl_line"
        exit 2
    fi
    printf 'Independent guest GLES renderer: %.350s\n' "$gl_line"
    bash tests/parity/p1-native-synthetic.sh "$work/placement"
    exit
fi
echo "Installing single track"
track=candidate
args=(--apk "$apk")
if [[ "$name" == official ]]; then
    track=l1
    args=()
    python3 -B -c 'import sys; sys.path.insert(0,"tools/verification"); import classic_parity as p; p.require(p.digest(p.Path(sys.argv[1]).read_bytes()) == p.L1,"L1 pin mismatch")' "$apk"
fi
adb install "$apk" > "$work/install.log" 2>&1
if [[ "$name" == companion-fixture ]]; then
    source "$(dirname "$0")/candidate_fixture_cases.sh"
    run_candidate_fixture "${4:-companion}" "$apk"
    exit
fi
python3 -B tools/verification/classic_parity.py capture "$track" "${args[@]}" \
    --serial "$ANDROID_SERIAL" --isolated --out "$work/$name"
