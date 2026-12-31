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
        companion|first-run|companion-missing-renderer|native-wallpaper) cases=("$journey") ;;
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
            native-wallpaper)
                python3 -B tools/verification/companion_fixture.py --serial "$ANDROID_SERIAL" --apk "$apk" --verify-only || return 2
                test_apk=app/build/outputs/apk/androidTest/debug/app-debug-androidTest.apk
                [[ -s "$test_apk" ]] || return 2
                [[ $(adb shell pm list packages -u org.mimikko.launcher.test | tr -d '\r') == "" ]] || return 2
                adb install -t "$test_apk" || return 2
                result="$work/m234-native-result.txt"
                adb shell -T am instrument -w -r org.mimikko.launcher.test/com.android.launcher3.WallpaperNativeRunner > "$result" || return 2
                tr -d '\r' < "$result" > "$result.clean"
                grep -E '^INSTRUMENTATION_(RESULT: m234_native=|CODE:)' "$result.clean" || true
                grep -qx 'INSTRUMENTATION_RESULT: m234_native=PASS api=30 candidate-only lossless-pixels=9607' "$result.clean" || status=1
                grep -qx 'INSTRUMENTATION_CODE: -1' "$result.clean" || status=1
                ;;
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
