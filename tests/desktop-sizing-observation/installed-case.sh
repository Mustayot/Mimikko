# Sourced by the unmodified offline.sh only after installing the candidate.
run_candidate_fixture() {
    local journey=$1 apk=$2 probe_path observed expected phase code
    [[ "$journey" == desktop-sizing-observation && "$name" == companion-fixture && "$ANDROID_SERIAL" == emulator-5554 ]] || return 2
    guest_offline || { report_offline_failure notebook-instrument; return 2; }
    python3 -B tools/verification/companion_fixture.py --serial "$ANDROID_SERIAL" --apk "$apk" --verify-only || return 2
    adb install "$work/probe.apk" > "$work/probe-install.log" || return 2
    probe_path=$(adb shell pm path org.mimikko.observation | tr -d '\r') || return 2
    [[ "$probe_path" =~ ^package:/data/app/[^[:space:]]+/base\.apk$ ]] || return 2
    observed=$(adb exec-out cat "${probe_path#package:}" | sha256sum | cut -d' ' -f1) || return 2
    expected=$(sha256sum "$work/probe.apk" | cut -d' ' -f1) || return 2
    [[ "$observed" == "$expected" ]] || return 2
    # Exercise private synthetic notes without any permission grant.
    local expected_grid="none"
    for phase in author cold; do
        guest_offline || { report_offline_failure notebook-phase; return 2; }
        if [[ "$phase" == cold ]]; then adb shell am force-stop org.mimikko.launcher || return 2; fi
        adb shell am instrument -w -r -e phase "$phase" -e grid_expected "$expected_grid" org.mimikko.observation/.SizingProbe > "$work/$phase.log" || return 2
        # Print only fixed test stages and counts. Never output raw Android logs, DB or hierarchy.
        tr -d '\r' < "$work/$phase.log" > "$work/$phase.result"
        grep -E '^INSTRUMENTATION_RESULT: (probe=(PASS_(author|cold)|FAIL_[a-z-]+)|(checks|line)=[0-9]+)$' "$work/$phase.result" || true
        grep -E '^INSTRUMENTATION_RESULT: (grid=(PASS_APPLIED|BLOCKED_PROFILE|BLOCKED_PENDING_OR_OWNER|BLOCKED_WORKER_UNCHANGED|COLD_VERIFIED)|grid_expected=[456]x[45]|guard=(FRESH_UNSEEDED_STALE_PROFILE|FRESH_MISSING_COMPANION_PAGE|STALE_PROFILE|MISSING_COMPANION_PAGE|PRECONDITIONS_PRESENT|NOT_RUN))$' "$work/$phase.result" || true
        if [[ "$phase" == author ]]; then
            expected_grid=$(sed -n 's/^INSTRUMENTATION_RESULT: grid_expected=\([456]x[45]\)$/\1/p' "$work/$phase.result")
            [[ -z "$expected_grid" || "$expected_grid" =~ ^[456]x[45]$ ]] || return 1
            expected_grid=${expected_grid:-none}
        fi
        grep -Fqx "INSTRUMENTATION_RESULT: probe=PASS_$phase" "$work/$phase.result" &&
            grep -Fqx 'INSTRUMENTATION_CODE: -1' "$work/$phase.result" || return 1
    done
    echo 'PASS: installed candidate grid guard observation and cold reopening; official comparison NOT_RUN.'
}
