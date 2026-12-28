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

run_hosted_p3() {
    local apk=$1 fixture=tests/device/build/outputs/apk/debug/deviceFixture-debug.apk
    if [[ "${name:-}" != companion-fixture ]] || ! guest_offline || [[ ! -f "$fixture" ]]; then
        echo "BLOCKED candidate P3 disposable setup or fixture APK missing" >&2
        return 2
    fi
    # This entry is never part of all/both or any PR-triggered default.
    adb install "$fixture" >/dev/null || return 2
    local -a input=(--serial "$ANDROID_SERIAL" --apk "$apk" --fixture-apk "$fixture")
    python3 -B tools/verification/hosted_p3_consent.py "${input[@]}" || return 2
    python3 -B tools/verification/desktop_fixture.py "${input[@]}" --verify-only || return 2
    python3 -B tools/verification/folder_boundary.py "${input[@]}"
}

run_candidate_fixture() {
    local journey=$1 apk=$2 status aggregate=0 previous= current blocked=
    local -a cases
    case "$journey" in
        companion|first-run|companion-missing-renderer) cases=("$journey") ;;
        desktop-folder-boundary) run_hosted_p3 "$apk"; return $? ;;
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
