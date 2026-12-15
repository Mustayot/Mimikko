# Sourced only after installing the exact debug candidate on the disposable offline AVD.

reset_candidate_fixture() {
    local apk=$1 reset
    if ! guest_offline; then
        report_offline_failure fixture-reset
        return 2
    fi
    # Never clear anything until the same isolated guest, package and APK digest are rechecked.
    if ! python3 -B tools/verification/companion_fixture.py --serial "$ANDROID_SERIAL" \
            --apk "$apk" --verify-only; then
        return 2
    fi
    if ! reset=$(adb shell pm clear org.mimikko.launcher | tr -d '\r'); then
        return 2
    fi
    [[ "$reset" == Success ]]
}

candidate_result() {
    if (( $2 == 0 )); then
        echo "Candidate $1 result: PASS"
    else
        echo "Candidate $1 result: FAIL (exit $2)"
    fi
}

run_candidate_fixture() {
    local journey=$1 apk=$2 companion_status=0 first_run_status=0
    if [[ "$journey" == home-cancellation ]]; then
        local cancellation_status=0
        python3 -B tools/verification/guide_settings_cancellation.py --serial "$ANDROID_SERIAL" --apk "$apk" \
            || cancellation_status=$?
        candidate_result home-cancellation "$cancellation_status"
        return "$cancellation_status"
    fi
    case "$journey" in
        companion|first-run|both) ;;
        *) echo "Unsupported candidate journey" >&2; return 2 ;;
    esac
    if [[ "$journey" == companion || "$journey" == both ]]; then
        python3 -B tools/verification/companion_fixture.py --serial "$ANDROID_SERIAL" --apk "$apk" \
            || companion_status=$?
        candidate_result companion "$companion_status"
    fi
    if [[ "$journey" == both ]]; then
        if (( companion_status > 1 )); then
            echo "Candidate first-run result: BLOCKED (companion environment or foreground)"
            return "$companion_status"
        fi
        if ! reset_candidate_fixture "$apk"; then
            echo "Candidate first-run result: BLOCKED (clean isolated reset not verified)"
            if (( companion_status != 0 )); then return "$companion_status"; fi
            return 2
        fi
    fi
    if [[ "$journey" == first-run || "$journey" == both ]]; then
        python3 -B tools/verification/first_run_fixture.py --serial "$ANDROID_SERIAL" --apk "$apk" \
            || first_run_status=$?
        candidate_result first-run "$first_run_status"
    fi
    if (( companion_status != 0 )); then return "$companion_status"; fi
    return "$first_run_status"
}
