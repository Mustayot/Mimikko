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
    local journey=$1 apk=$2 companion_status=0 first_run_status=0 probe_status=0
    case "$journey" in
        companion|first-run|both) ;;
        *) echo "Unsupported candidate journey" >&2; return 2 ;;
    esac
    # Run the isolated platform probe independently of user-visible assertions.
    if [[ "$journey" == both && ${CLASSIC_PLATFORM_PROBE:-} == 1 ]]; then
        run_platform_probe "$apk" || probe_status=$?
        candidate_result platform-probe "$probe_status"
        if (( probe_status > 1 )); then return "$probe_status"; fi
    fi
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
    if (( first_run_status == 0 )); then return "$probe_status"; fi
    return "$first_run_status"
}

# Validation-only: only the verified installed candidate in the isolated guest.
run_platform_probe() {
    guest_offline || { report_offline_failure platform-probe; return 2; }
    python3 -B tools/verification/companion_fixture.py --serial "$ANDROID_SERIAL" \
        --apk "$1" --verify-only || return 2
    local probe=app/build/outputs/apk/androidTest/debug/app-debug-androidTest.apk
    local runner=org.mimikko.launcher.test/org.mimikko.launcher.companion.ClassicPlatformProbe
    test -s "$probe" || { echo 'Probe APK not built'; return 2; }
    adb install -t "$probe" > "$work/probe-install.log" || return 2
    guest_offline || { report_offline_failure platform-instrumentation; return 2; }
    adb shell am instrument -w -r "$runner" > "$work/probe.log" || return 2
    tr -d '\r' < "$work/probe.log" | grep -E '^INSTRUMENTATION_RESULT: (gles1|vorbis)=[a-zA-Z0-9_]+$|^INSTRUMENTATION_CODE: -?[0-9]+$' > "$work/probe.result" \
        || { echo 'No platform probe verdict'; return 2; }
    cat "$work/probe.result"
    grep -Fxq 'INSTRUMENTATION_RESULT: gles1=PASS' "$work/probe.result" || return 1
    grep -Fxq 'INSTRUMENTATION_RESULT: vorbis=PASS' "$work/probe.result" || return 1
    grep -Fxq 'INSTRUMENTATION_CODE: -1' "$work/probe.result" || return 1
}
