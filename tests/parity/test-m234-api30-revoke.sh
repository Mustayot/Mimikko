#!/usr/bin/env bash
# Pure host checks: no actual adb, ip route operation or emulator.
set -euo pipefail
source tests/parity/m234-api30-offline-revocation.sh
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mode=ok
name=companion-fixture
ANDROID_SERIAL=emulator-5554
offline_failure=ipv4-nonempty-output
offline_detail=default-prefix-present
ip() {
    [[ "$*" == '-o link show' ]] || return 97
    printf '%s\n' '1: lo: fixture'
    [[ "$mode" != outside-namespace ]] || printf '%s\n' '2: other: fixture'
}
probe_guest() {
    guest_uid=0
    [[ "$mode" != unrooted ]] || guest_uid=2000
    [[ "$mode" != missing-guest ]]
}
guest_adb() {
    case "$*" in
        'shell getprop ro.build.version.sdk')
            [[ "$mode" == old-api ]] && echo 28 || echo 30 ;;
        'shell settings get global airplane_mode_on') echo 1 ;;
        'shell settings get global mobile_data')
            [[ "$mode" == radio-on ]] && echo 1 || echo 0 ;;
        'shell settings get global wifi_on') echo 0 ;;
        *) return 97 ;;
    esac
}
guest_has_no_default_route() {
    [[ "$*" == '-6 ::/0 ipv6' && "$mode" != ipv6-route ]]
}
adb() {
    [[ "$*" == 'shell ip -4 route flush table all exact 0.0.0.0/0' ]] || return 97
    printf 'exact flush\n' >> "$work/operations"
    [[ "$mode" != flush-error ]]
}
guest_offline() {
    printf 'strict gate\n' >> "$work/operations"
    [[ "$mode" != still-routed ]]
}
run() {
    local case_name=$1 want=$2 operations=$3 status=0 journey=native-wallpaper
    mode=$case_name
    name=companion-fixture
    ANDROID_SERIAL=emulator-5554
    offline_failure=ipv4-nonempty-output
    offline_detail=default-prefix-present
    [[ "$mode" != wrong-name ]] || name=official
    [[ "$mode" != wrong-journey ]] || journey=companion
    [[ "$mode" != wrong-serial ]] || ANDROID_SERIAL=other
    [[ "$mode" != wrong-failure ]] || offline_failure=ipv4-query-error
    [[ "$mode" != wrong-detail ]] || offline_detail=unclassified-output
    : > "$work/operations"
    revoke_native_wallpaper_ipv4 "$journey" > /dev/null || status=$?
    [[ "$status" == "$want" ]]
    [[ $(cat "$work/operations") == "$operations" ]]
}
run ok 0 $'exact flush\nstrict gate'
run still-routed 1 $'exact flush\nstrict gate'
run flush-error 1 'exact flush'
for denied in wrong-name wrong-journey wrong-serial wrong-failure wrong-detail outside-namespace unrooted missing-guest old-api radio-on ipv6-route; do
    run "$denied" 1 ''
done
echo 'M234 revocation controls: 14 PASS (no real networking operations)'
