# Sourced by the unmodified offline.sh only after installing the candidate.
run_candidate_fixture() {
    local journey=$1 apk=$2 probe_path observed expected phase code
    [[ "$journey" == eye-comfort-observation && "$name" == companion-fixture && "$ANDROID_SERIAL" == emulator-5554 ]] || return 2
    guest_offline || { report_offline_failure notebook-instrument; return 2; }
    python3 -B tools/verification/companion_fixture.py --serial "$ANDROID_SERIAL" --apk "$apk" --verify-only || return 2
    adb install "$work/probe.apk" > "$work/probe-install.log" || return 2
    probe_path=$(adb shell pm path org.mimikko.observation | tr -d '\r') || return 2
    [[ "$probe_path" =~ ^package:/data/app/[^[:space:]]+/base\.apk$ ]] || return 2
    observed=$(adb exec-out cat "${probe_path#package:}" | sha256sum | cut -d' ' -f1) || return 2
    expected=$(sha256sum "$work/probe.apk" | cut -d' ' -f1) || return 2
    [[ "$observed" == "$expected" ]] || return 2
    # Exercise private synthetic notes without any permission grant.
    for phase in author cold; do
        guest_offline || { report_offline_failure notebook-phase; return 2; }
        if [[ "$phase" == cold ]]; then adb shell am force-stop org.mimikko.launcher || return 2; fi
        adb shell am instrument -w -r -e phase "$phase" org.mimikko.observation/.EyeComfortProbe > "$work/$phase.log" || return 2
        # Print only fixed test stages and counts. Never output raw Android logs, DB or hierarchy.
        tr -d '\r' < "$work/$phase.log" > "$work/$phase.result"
        grep -E '^INSTRUMENTATION_RESULT: (probe=(PASS_(author|cold)|FAIL_[a-z-]+)|(checks|line)=[0-9]+|warm=(INITIAL_ON|INITIAL_OFF|COLD_ON|NOT_RUN))$' "$work/$phase.result" || true
        grep -Fqx "INSTRUMENTATION_RESULT: probe=PASS_$phase" "$work/$phase.result" &&
            grep -Fqx 'INSTRUMENTATION_CODE: -1' "$work/$phase.result" || return 1
    done
    echo 'PASS: installed candidate Eye comfort controls and scoped preview and cold reopening; official comparison NOT_RUN.'
}
