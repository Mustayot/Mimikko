"""Print a fixed-category Standalone Home failure hint. Never echo tool log content."""

from pathlib import Path
import re
import sys


PREPARE = re.compile(r"\bprepare_home\.py\b")
FETCH_REASON_LABELS = {
    "timeout": "timeout",
    "dns": "name resolution",
    "http-retryable": "retry-eligible HTTP status",
    "http-other": "other HTTP status",
    "tls": "TLS failure",
    "incomplete-response": "incomplete response",
    "connection": "connection failure",
    "unclassified": "unclassified retrieval failure",
}
INPUT_FETCH = re.compile(r"^(?:[a-zA-Z_]\w*\.)*PinnedInputFetchError: "
                         r"(Gradle wrapper JAR|nano compiler|Launcher3 source archive)"
                         rf"(?:; reason=({'|'.join(FETCH_REASON_LABELS)}))?\s*$")
INPUT_FETCH_CATEGORIES = {
    "Gradle wrapper JAR": "pinned Gradle wrapper JAR retrieval",
    "nano compiler": "pinned nano compiler retrieval",
    "Launcher3 source archive": "pinned Launcher3 source archive retrieval",
}
INPUT_VALIDATION = re.compile(r"Unexpected (?:input|download|Launcher3 archive entry)"
                              r"|Launcher3 input mismatch")
PATCH = re.compile(r"patch (?:does not apply|failed)|git', 'apply'")
NETWORK = re.compile(r"HTTP Error \d{3}|(?:Connect|Socket)?Timeout(?:Error|Exception)"
                     r"|URLError|Connection (?:timed out|reset)|UnknownHostException")
WRAPPER = re.compile(r"org\.gradle\.wrapper\.|Could not install Gradle distribution")
DEPENDENCIES = re.compile(r"Dependency verification failed")
SDK = re.compile(r"SDK location not found|install.*Android SDK package|Failed to find target"
                 r"|Failed to find Build Tools", re.IGNORECASE)
TASK = re.compile(r"^> Task :app:(\w+) FAILED\s*$")

TASK_CATEGORIES = {
    "compileDebugJavaWithJavac": "Android Java compilation",
    "processDebugResources": "Android resource processing",
    "mergeDebugResources": "Android resource processing",
    "testDebugUnitTest": "standalone unit tests",
    "lintDebug": "Android lint",
}


def classify(lines, stage):
    """Classify markers, not root causes. All returned strings are hard-coded."""
    matches = set()
    task_category = None
    fetch_category = None
    markers = (
        ("prepare", PREPARE), ("inputs", INPUT_VALIDATION), ("patch", PATCH),
        ("network", NETWORK), ("wrapper", WRAPPER), ("deps", DEPENDENCIES), ("sdk", SDK),
    )
    for line in lines:
        matches.update(label for label, pattern in markers if pattern.search(line))
        fetch = INPUT_FETCH.match(line)
        if fetch:
            fetch_category = INPUT_FETCH_CATEGORIES[fetch.group(1)]
            reason = FETCH_REASON_LABELS.get(fetch.group(2))
            if reason:
                fetch_category += f" (terminal reason: {reason})"
        task = TASK.match(line)
        if task:
            task_category = TASK_CATEGORIES.get(task.group(1), "Android app task")

    if stage == "sdk":
        return ("SDK provisioning reported a retrieval or connectivity error"
                if "network" in matches else "SDK provisioning failed")
    if "deps" in matches:
        return "strict dependency verification rejected an input"
    if task_category is not None:
        return task_category
    if "prepare" in matches:
        if fetch_category is not None:
            return fetch_category
        if "patch" in matches:
            return "Launcher3 patch application"
        if "inputs" in matches:
            return "pinned Launcher3 or wrapper input validation"
        if "network" in matches:
            return "pinned input preparation reported a retrieval or connectivity error"
        return "Launcher3 source/tool preparation"
    if "wrapper" in matches:
        return ("Gradle wrapper distribution retrieval"
                if "network" in matches else "Gradle wrapper bootstrap")
    if "sdk" in matches:
        return "Android SDK prerequisites"
    return "no recognized failure marker; reproduce locally for the full diagnostic"


def main(args):
    if len(args) != 3 or args[0] not in ("sdk", "gradle"):
        print("Standalone Home failure summary unavailable.")
        return 2

    stage, status, file = args
    if not re.fullmatch(r"[1-9][0-9]{0,2}", status) or int(status) > 255:
        status = "unknown"
    try:
        with Path(file).open(encoding="utf-8", errors="replace") as log:
            reason = classify(log, stage)
    except OSError:
        reason = "local runner log unavailable"

    phase = "SDK setup" if stage == "sdk" else "Gradle wrapper/build"
    print(f"Standalone Home: {phase}; exit {status}; category: {reason}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
