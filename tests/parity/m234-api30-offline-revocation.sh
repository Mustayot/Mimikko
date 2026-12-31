# Test-only one-shot revocation for the isolated API30 M234 verification guest.
# Android 11 iproute2 supports table all/exact prefix selection for route flush.
# https://android.googlesource.com/platform/external/iproute2/+/refs/tags/android-11.0.0_r1/ip/iproute.c
revoke_native_wallpaper_ipv4() {
    local links sdk setting expected observed
    # No normal replay, real device, other namespace, or unrelated failure.
    [[ ${name:-} == companion-fixture && ${1:-} == native-wallpaper &&
        ${ANDROID_SERIAL:-} == emulator-5554 &&
        ${offline_failure:-} == ipv4-nonempty-output &&
        ${offline_detail:-} == default-prefix-present ]] || return 1
    links=$(ip -o link show) || return 1
    [[ "$links" != *$'\n'* && "$links" == *": lo:"* ]] || return 1
    probe_guest && [[ "$guest_uid" == 0 ]] || return 1
    sdk=$(guest_adb shell getprop ro.build.version.sdk) || return 1
    [[ "${sdk//$'\r'/}" == 30 ]] || return 1
    # Require the unrelated radio/IPv6 criteria before making any correction.
    for setting in airplane_mode_on mobile_data wifi_on; do
        expected=0
        [[ "$setting" != airplane_mode_on ]] || expected=1
        observed=$(guest_adb shell settings get global "$setting") || return 1
        [[ "${observed//$'\r'/}" == "$expected" ]] || return 1
    done
    guest_has_no_default_route -6 ::/0 ipv6 || return 1
    echo "Revoking remaining exact IPv4 default routes in disposable API30 guest"
    # Only the guest is mutated. Never print route tables or raw command output.
    adb shell ip -4 route flush table all exact 0.0.0.0/0 > "$work/m234-ipv4-revoke.log" || return 1
    guest_offline || return 1
    echo "Unchanged strict isolated offline gate passed after route revocation"
}
