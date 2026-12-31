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
    local journey=$1 apk=$2 status aggregate=0 previous= current blocked=
    local -a cases
    case "$journey" in
        companion|first-run|offline-assistant|companion-missing-renderer) cases=("$journey") ;;
        both) cases=(companion first-run) ;;
        all) cases=(companion first-run companion-missing-renderer) ;;
        *) echo "Unsupported candidate journey" >&2; return 2 ;;
    esac
    for current in "${cases[@]}"; do
        if [[ -n "$previous" && -z "$blocked" ]]; then
            if (( status > 1 )); then
                blocked="$previous environment or foreground"
            elif ! reset_candidate_fixture "$apk"; then
                blocked="clean isolated reset not verified"
                if (( aggregate == 0 )); then aggregate=2; fi
            fi
        fi
        if [[ -n "$blocked" ]]; then
            echo "Candidate $current result: BLOCKED ($blocked)"
            continue
        fi
        status=0
        case "$current" in
            companion)
                python3 -B tools/verification/companion_fixture.py \
                    --serial "$ANDROID_SERIAL" --apk "$apk" || status=$?
                ;;
            first-run)
                python3 -B tools/verification/first_run_fixture.py \
                    --serial "$ANDROID_SERIAL" --apk "$apk" || status=$?
                ;;
            offline-assistant)
                python3 -B tools/verification/first_run_fixture.py \
                    --serial "$ANDROID_SERIAL" --apk "$apk" --offline-assistant || status=$?
                ;;
            companion-missing-renderer)
                python3 -B tools/verification/companion_fixture.py \
                    --serial "$ANDROID_SERIAL" --apk "$apk" --case companion-missing-renderer || status=$?
                ;;
        esac
        candidate_result "$current" "$status"
        if (( aggregate == 0 )); then aggregate=$status; fi
        previous="$current"
    done
    return "$aggregate"
}
