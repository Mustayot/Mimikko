"""Print a fixed-category Standalone Home failure hint. Never echo tool log content."""

from pathlib import Path
import re
import sys
from urllib.parse import urlsplit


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


# The renderer never uses a matched log substring as output. These names are the
# fixed AGP stages of this standalone debug build; other modules/tasks stay hidden.
DETAIL_APP_TASK_CATEGORIES = {task: f"Android app task ({task})" for task in (
    "checkDebugAarMetadata",
    "processDebugMainManifest",
    "processDebugManifest",
    "processDebugManifestForPackage",
    "compileDebugUnitTestJavaWithJavac",
    "checkDebugDuplicateClasses",
    "desugarDebugFileDependencies",
    "dexBuilderDebug",
    "mergeExtDexDebug",
    "mergeLibDexDebug",
    "mergeProjectDexDebug",
    "lintAnalyzeDebug",
    "lintAnalyzeDebugAndroidTest",
    "lintAnalyzeDebugUnitTest",
    "lintReportDebug",
    "packageDebug",
    "validateSigningDebug",
)}

# These markers only refine the old unknown case. A timeout alone does not
# identify a Gradle request, and the build duration is never a diagnostic.
GRADLE_MARKERS = (
    ("prepared", re.compile(r"^Verified Launcher3 source and generated three nano schemas\.$")),
    ("http", re.compile(r"Could not (?:GET|HEAD) '")),
    ("status", re.compile(r"Received status code [0-9]{3} from server:")),
    ("timeout", re.compile(r"(?:Read|Connect(?:ion)?) timed out|SocketTimeoutException")),
    ("resolve", re.compile(r"Could not resolve all (?:files|dependencies|artifacts) for ")),
    ("plugin", re.compile(r"Plugin \[[^\]]*\] was not found in any of the following sources:")),
    ("daemon", re.compile(r"Gradle build daemon disappeared unexpectedly")),
    ("memory", re.compile(r"java\.lang\.OutOfMemoryError")),
    ("storage", re.compile(r"No space left on device")),
)


# Classify one paired Gradle diagnostic; never relay a URL, path, reason or response.
HTTP_REPLY = re.compile(r"^\s*(?:>\s*)?Could not (?:GET|HEAD) '([^'\r\n]+)'\. "
                        r"Received status code ([45][0-9]{2}) from server:")
HTTP_PROVIDERS = {
    "repo.maven.apache.org": "Maven Central",
    "repo1.maven.org": "Maven Central",
    "maven-central.storage-download.googleapis.com": "Maven Central",
    "maven.google.com": "Google Maven",
    "dl.google.com": "Google Maven",
    "plugins.gradle.org": "Gradle Plugin Portal",
    "services.gradle.org": "Gradle distributions",
    "downloads.gradle.org": "Gradle distributions",
}


def http_detail(url, status):
    try:
        origin = urlsplit(url)
    except ValueError:
        return None
    provider = HTTP_PROVIDERS.get(origin.netloc.lower().removesuffix(":443"))
    if origin.scheme != "https" or not provider:
        return None
    family = "429" if status == "429" else ("4xx" if status.startswith("4") else "5xx")
    return f"{provider}; HTTP {family}"


def gradle_hint(matches, http_details):
    if "storage" in matches:
        return "storage space error"
    if "memory" in matches:
        return "JVM out of memory"
    if "daemon" in matches:
        return "Gradle daemon disappeared"
    if "http" in matches:
        if "status" in matches:
            hint = "Gradle HTTP status failure"
            if len(http_details) == 1:
                detail, = http_details
                if detail:
                    hint += f" ({detail})"
            return hint
        if "timeout" in matches:
            return "Gradle HTTP request failure and timeout markers"
        return "Gradle HTTP request failure"
    if "plugin" in matches:
        return "Gradle plugin resolution"
    if "resolve" in matches:
        return "Gradle dependency resolution"
    if "prepared" in matches:
        return "input preparation completed; no recognized Gradle failure marker"
    return "no recognized failure marker; reproduce locally for the full diagnostic"



# Temporary #161 diagnostic. Every printable symbol/file and category is allowlisted.
BATCH_JAVA_ERROR = re.compile(
    r"^(?:[^\r\n]*[\\/])?app[\\/](?:src[\\/]main[\\/]java|\.launcher3[\\/]src)"
    r"[\\/]com[\\/]android[\\/]launcher3[\\/](?:allapps[\\/])?"
    r"(DrawerBatchAdd|DrawerBatchEntry|DrawerBatchPlan|WorkspaceMenu|Launcher|Workspace|ModelWriter)"
    r"\.java:([1-9][0-9]{0,4}): error: (.+)$"
)
BATCH_JAVA_SYMBOLS = frozenset((
    "makeShortcut", "createShortcut", "createDrawerBatchShortcut", "showWorkspace",
    "drawerBatchScreen", "findViewById", "addItemToDatabase", "addInScreen",
    "editPlacement", "getChildAt", "getCountX", "getCountY", "setMinWidth",
    "setMinimumWidth", "getMarginEnd", "setMarginEnd", "DrawerBatchEntry",
    "DrawerBatchAdd", "search_container_all_apps", "search_box_input", "mHomeResumed",
    "isTouchActive", "isInAccessibleDrag", "drawer_batch_action", "mWorkspaceMenu",
    "isAllAppsVisible", "getScreenIdForPageIndex", "showDrawerBatchAdd",
))
BATCH_SYMBOL_LINE = re.compile(r"^\s{1,24}symbol:\s+(?:method|variable|class)\s+([A-Za-z_]\w*)\b")


def batch_java_kind(message):
    if message.startswith("cannot find symbol"):
        return "unresolved symbol"
    if "has private access" in message or "is not public" in message:
        return "inaccessible API"
    if (message.startswith("incompatible types") or "cannot be applied to given types" in message
            or message.startswith("no suitable method found")):
        return "signature or type mismatch"
    if message.startswith("non-static ") or message.startswith("reference to "):
        return "method resolution"
    return "compiler error"


def batch_java_hint(error):
    cache = ""
    if error is not None:
        file, number, kind, symbol = error
        cache = f" ({file}.java:{int(number)}; {kind}"
        if symbol:
            cache += f"; {symbol}"
        cache += ")"
    return cache

def classify(lines, stage):
    """Classify markers, not root causes. All returned strings are hard-coded."""
    matches = set()
    http_details = set()
    task_category = None
    task_name = None
    conflicting_task_names = False
    fetch_category = None
    batch_java_error = None
    remaining_symbol_lines = 0
    markers = (
        ("prepare", PREPARE), ("inputs", INPUT_VALIDATION), ("patch", PATCH),
        ("network", NETWORK), ("wrapper", WRAPPER), ("deps", DEPENDENCIES), ("sdk", SDK),
        *GRADLE_MARKERS,
    )
    for line in lines:
        if batch_java_error is None:
            found = BATCH_JAVA_ERROR.match(line.rstrip("\r\n"))
            if found:
                file, number, detail = found.groups()
                name = re.match(r"^(?:method |reference to )?([A-Za-z_]\w*)\b", detail)
                symbol = name.group(1) if name and name.group(1) in BATCH_JAVA_SYMBOLS else ""
                batch_java_error = [file, number, batch_java_kind(detail), symbol]
                remaining_symbol_lines = 4 if not symbol else 0
        elif remaining_symbol_lines:
            remaining_symbol_lines -= 1
            symbol = BATCH_SYMBOL_LINE.match(line)
            if symbol:
                if symbol.group(1) in BATCH_JAVA_SYMBOLS:
                    batch_java_error[3] = symbol.group(1)
                remaining_symbol_lines = 0
        matches.update(label for label, pattern in markers if pattern.search(line))
        http = HTTP_REPLY.match(line)
        if http:
            http_details.add(http_detail(*http.groups()))
        fetch = INPUT_FETCH.match(line)
        if fetch:
            fetch_category = INPUT_FETCH_CATEGORIES[fetch.group(1)]
            reason = FETCH_REASON_LABELS.get(fetch.group(2))
            if reason:
                fetch_category += f" (terminal reason: {reason})"
        task = TASK.match(line)
        if task:
            name = task.group(1)
            if task_name is not None and name != task_name:
                conflicting_task_names = True
            task_name = name
            task_category = TASK_CATEGORIES.get(name, "Android app task")

    if stage == "sdk":
        return ("SDK provisioning reported a retrieval or connectivity error"
                if "network" in matches else "SDK provisioning failed")
    if "deps" in matches:
        return "strict dependency verification rejected an input"
    if task_category is not None:
        if task_category == "Android app task" and not conflicting_task_names:
            return DETAIL_APP_TASK_CATEGORIES.get(task_name, task_category)
        if task_category == TASK_CATEGORIES["compileDebugJavaWithJavac"] and not conflicting_task_names:
            return task_category + batch_java_hint(batch_java_error)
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
    return gradle_hint(matches, http_details)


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
