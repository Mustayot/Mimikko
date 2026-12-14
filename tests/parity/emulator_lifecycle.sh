# Emulator lifecycle for one isolated Classic replay pass (Bash).

start_adb() {
    if ! timeout --kill-after=2s 15s adb start-server > "$work/$name-adb.log" 2>&1; then
        echo "BLOCKED isolated ADB server startup failed"
        return 1
    fi
}

wait_for_boot() {
    local deadline=$((SECONDS + $1)) remaining limit status timeouts=0
    echo "Waiting for isolated boot"
    while (( SECONDS < deadline )); do
        if ! kill -0 "$pid" 2>/dev/null; then
            echo "BLOCKED emulator exited before boot"
            return 1
        fi
        remaining=$((deadline - SECONDS))
        if (( remaining <= 0 )); then break; fi
        limit=$((remaining < 8 ? remaining : 8))
        # A blocked ADB transport must not defeat the overall boot deadline.
        # Use a private file, not a pipe that a spawned server could keep open.
        if timeout --kill-after=2s "$limit"s adb shell getprop sys.boot_completed \
                > "$work/$name-boot.log" 2>&1; then
            if [[ "$(tr -d '\r' < "$work/$name-boot.log")" == 1 ]]; then
                echo "Isolated boot completed"
                return 0
            fi
        else
            status=$?
            if (( status == 124 || status == 137 )); then
                timeouts=$((timeouts + 1))
                if (( timeouts == 1 )); then echo "Isolated ADB boot probe timed out"; fi
            fi
        fi
        sleep 2
    done
    echo "BLOCKED emulator boot deadline; timed-out ADB probes: $timeouts"
    return 1
}

stop_emulator() {
    local attempt
    if [[ -z "$pid" ]]; then return 0; fi
    if kill -0 "$pid" 2>/dev/null; then
        kill "$pid" 2>/dev/null || true
        for attempt in {1..10}; do
            if ! kill -0 "$pid" 2>/dev/null; then break; fi
            sleep 1
        done
    fi
    if kill -0 "$pid" 2>/dev/null; then
        echo "Emulator termination escalated"
        kill -KILL "$pid" 2>/dev/null || true
        for attempt in {1..5}; do
            if ! kill -0 "$pid" 2>/dev/null; then break; fi
            sleep 1
        done
    fi
    if kill -0 "$pid" 2>/dev/null; then
        echo "BLOCKED emulator did not terminate"
        return 1
    fi
    wait "$pid" 2>/dev/null || true
}

cleanup_replay() {
    local status=$?
    trap - EXIT
    if ! stop_emulator; then
        if (( status == 0 )); then status=1; fi
    fi
    if ! timeout --kill-after=2s 10s adb kill-server > "$work/$name-adb-stop.log" 2>&1; then
        echo "BLOCKED isolated ADB server shutdown failed"
        if (( status == 0 )); then status=1; fi
    fi
    exit "$status"
}
