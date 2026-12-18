"""Observe the ordinary installed Home grid on one already-isolated disposable AVD."""

import hashlib
from pathlib import Path
import re
import subprocess
import sys
import time
import xml.etree.ElementTree as ET
from zipfile import ZipFile

PACKAGE = "org.mimikko.launcher"
HOME = "com.android.launcher3.Launcher"
ICON = PACKAGE + "/org.mimikko.launcher.SetupActivity"
SERIAL = "emulator-5554"
LAUNCHER = "android.intent.category.LAUNCHER"
MAIN = "android.intent.action.MAIN"
GRID = re.compile(r"([1-9][0-9]*)\s*[x×]\s*([1-9][0-9]*)")
SIGNED_ORDINARY_ASSETS = {"assets/Launcher3-NOTICE", "assets/protobuf-NOTICE"}


class WitnessError(Exception):
    pass


def require(yes, message):
    if not yes:
        raise WitnessError(message)


def digest(path):
    with path.open("rb") as data:
        return hashlib.file_digest(data, "sha256").hexdigest()


def audit(path):
    # The workflow runs the existing manifest/signature/dex audit first. This is
    # an additional allowlist for optional private companion payload categories.
    with ZipFile(path) as apk:
        names = apk.namelist()
        assets = {n for n in names if n.startswith("assets/") and not n.endswith("/")}
        raw = {n for n in names if n.startswith("res/raw") and not n.endswith("/")}
        require(assets == SIGNED_ORDINARY_ASSETS, "BLOCKED unexpected APK assets")
        schema = "res/raw/downgrade_schema.json"
        require(raw == {schema} and apk.read(schema) == (Path("app/.launcher3") / schema).read_bytes(),
                "BLOCKED unexpected raw Android resources")
        require(not any(n.startswith("lib/") or n.lower().endswith(
            (".moc", ".moc3", ".mtn", ".ogg", ".wav", ".mp3", ".so", ".apk", ".zip"))
            for n in names), "BLOCKED unexpected native, motion, voice or embedded payload")
    print(f"ordinary_apk_sha256={digest(path)} bytes={path.stat().st_size} package={PACKAGE}", flush=True)


def command(*args):
    return subprocess.run(["adb", *args], capture_output=True, text=True, timeout=25)


def adb(*args):
    result = command("-s", SERIAL, *args)
    require(result.returncode == 0, f"BLOCKED isolated ADB {args[0]} failed ({result.returncode})")
    return result.stdout.strip()


def shell(*args):
    return adb("shell", *args)


def observe():
    path = "/data/local/tmp/ordinary-grid.xml"
    shell("uiautomator", "dump", path)
    return ET.fromstring(shell("cat", path))


def package_nodes(root):
    return [n for n in root.iter("node") if n.get("package") == PACKAGE]


def nodes_named(root, name):
    return [n for n in package_nodes(root) if n.get("resource-id", "").split(":id/")[-1] == name]


def exact_label(root, label):
    return [n for n in package_nodes(root)
            if n.get("text", "").strip().casefold() == label.casefold()]


def unique(nodes):
    return nodes[0] if len(nodes) == 1 else None


def size(text):
    match = GRID.fullmatch(text.strip())
    return tuple(map(int, match.groups())) if match else None


def format_size(pair):
    return f"{pair[0]}x{pair[1]}"


def grid_row(root):
    candidates = []
    for n in package_nodes(root):
        # The value TextView is explicitly excluded from accessibility. The
        # clickable row publishes the title, description, and current value.
        parts = n.get("content-desc", "").splitlines()
        if (len(parts) == 3 and parts[0] == "Grid size" and size(parts[2])
                and n.get("clickable") == "true"):
            candidates.append(n)
    return unique(candidates)


def grid_size(root):
    node = grid_row(root)
    return size(node.get("content-desc", "").splitlines()[2]) if node is not None else None


def item_for_size(root, target):
    return unique([n for n in package_nodes(root) if size(n.get("text", "")) == target
                   and n.get("checkable") == "true"])


def other_size(root, baseline):
    for n in package_nodes(root):
        value = size(n.get("text", ""))
        if value and value != baseline and n.get("checkable") == "true":
            return value
    return None


def bounds(node):
    rect = re.fullmatch(r"\[([0-9]+),([0-9]+)\]\[([0-9]+),([0-9]+)\]", node.get("bounds", ""))
    require(rect is not None, "NOT_RUN invalid UI bounds")
    a, b, c, d = map(int, rect.groups())
    require(a < c and b < d, "NOT_RUN control is not onscreen")
    return a, b, c, d


def tap(node):
    require(node is not None and node.get("enabled") == "true", "NOT_RUN UI control not usable")
    a, b, c, d = bounds(node)
    shell("input", "tap", str((a + c) // 2), str((b + d) // 2))


def wait_for(predicate, label, seconds=25):
    deadline = time.monotonic() + seconds
    while time.monotonic() < deadline:
        result = predicate()
        if result is not None and result is not False:
            return result
        time.sleep(0.5)
    raise WitnessError(f"NOT_RUN missing observed control/state: {label}")


def wait_node(selector, label):
    return wait_for(lambda: selector(observe()), label)


def home_resumed():
    expected = PACKAGE + "/" + HOME
    return any(expected in line and "mResumedActivity:" in line
               for line in shell("dumpsys", "activity", "activities").splitlines())


def open_home():
    shell("am", "start", "-W", "-a", MAIN, "-c", LAUNCHER, "-n", ICON)
    wait_for(home_resumed, "actual Launcher activity from ordinary icon")
    root = observe()
    skip = unique(exact_label(root, "Use Home without the assistant"))
    if skip is not None:
        tap(skip)
    wait_node(lambda r: unique(nodes_named(r, "workspace")), "uncovered Home workspace")


def open_grid():
    root = observe()
    workspace = unique(nodes_named(root, "workspace"))
    require(workspace is not None, "NOT_RUN cannot identify visible Home workspace")
    a, b, c, d = bounds(workspace)
    controls = []
    for n in package_nodes(root):
        if n.get("clickable") == "true" or n.get("long-clickable") == "true":
            if n.get("resource-id", "").endswith((":id/workspace", ":id/drag_layer")):
                continue
            if len(n) == 0 and n.get("bounds"):
                controls.append(bounds(n))
    pair = next(((int(a + (c-a)*x), int(b + (d-b)*y)) for x, y in
                 [(0.17, 0.53), (0.83, 0.53), (0.17, 0.37), (0.83, 0.37), (0.5, 0.64)]
                 if not any(l <= a + (c-a)*x < r and t <= b + (d-b)*y < bot
                            for l, t, r, bot in controls)), None)
    require(pair is not None, "NOT_RUN cannot identify a clear workspace point")
    x, y = pair
    shell("input", "swipe", str(x), str(y), str(x), str(y), "800")
    tap(wait_node(lambda r: unique(nodes_named(r, "settings_button")), "overview Desktop settings"))
    tap(wait_node(lambda r: unique(nodes_named(r, "launcher_settings_icons")), "Icon layout"))
    return wait_for(lambda: grid_size(observe()), "numeric active grid")


def select_grid(baseline, target=None):
    tap(wait_node(grid_row, "Grid size row"))
    if target is None:
        target = wait_for(lambda: other_size(observe(), baseline), "different available grid")
    tap(wait_node(lambda r: item_for_size(r, target), "selected target numeric grid"))
    title = f"Current desktop grid: {target[0]} × {target[1]} (rows × columns)"
    wait_node(lambda r: unique(exact_label(r, title)), "grid-specific confirmation dialog")
    return target


def pids():
    result = command("-s", SERIAL, "shell", "pidof", PACKAGE)
    output = result.stdout.strip()
    if result.returncode == 1 and not output and not result.stderr.strip():
        return set()
    require(result.returncode == 0 and re.fullmatch(r"[0-9]+(?:\s+[0-9]+)*", output),
            "NOT_RUN PID observation failed")
    return set(output.split())


def default_home():
    output = shell("cmd", "package", "resolve-activity", "--brief", "-a", MAIN,
                   "-c", "android.intent.category.HOME")
    component = output.splitlines()[-1] if output else ""
    require(re.fullmatch(r"[\w.]+/[\w.$]+", component) and not component.startswith(PACKAGE + "/"),
            "BLOCKED no independent system Home fallback")
    return component


def witness(apk):
    devices = command("devices").stdout.strip().splitlines()
    require(devices == ["List of devices attached", f"{SERIAL}\tdevice"], "BLOCKED not one isolated AVD")
    is_emulator = shell("getprop", "ro.kernel.qemu") == "1" or shell("getprop", "ro.boot.qemu") == "1"
    require(is_emulator and
            shell("getprop", "ro.build.version.sdk") == "28" and
            shell("getprop", "ro.product.cpu.abi") == "x86", "BLOCKED unexpected AVD identity")
    require(shell("getprop", "persist.sys.locale") in ("en-US", ""), "NOT_RUN non-English image")
    paths = command("-s", SERIAL, "shell", "pm", "path", PACKAGE)
    require(paths.returncode in (0, 1) and not paths.stdout.strip() and not paths.stderr.strip(),
            "BLOCKED refusing to replace or modify an existing package")
    print(f"witness_apk_sha256={digest(apk)} api=28 abi=x86", flush=True)
    require(adb("install", str(apk)) == "Success", "BLOCKED ordinary APK install failed")
    role = default_home()
    open_home()
    initial = open_grid()
    target = select_grid(initial)
    tap(wait_node(lambda r: unique(exact_label(r, "Cancel")), "cancel confirmation"))
    observed = wait_for(lambda: grid_size(observe()), "grid after cancellation")
    require(observed == initial, f"FAIL cancel changed {format_size(initial)} to {format_size(observed)}")
    print(f"CANCEL {format_size(initial)} -> {format_size(observed)}", flush=True)
    require(select_grid(initial, target) == target, "NOT_RUN cannot reselect the exact target")
    tap(wait_node(lambda r: unique(exact_label(r, "OK")), "confirm grid change"))
    wait_for(lambda: grid_size(observe()) == target, "exact target after application")
    print(f"APPLY {format_size(initial)} -> {format_size(target)}", flush=True)
    for _ in range(2):
        if home_resumed():
            break
        shell("input", "keyevent", "KEYCODE_BACK")
    wait_for(home_resumed, "Home after grid apply")
    old = pids()
    require(old, "NOT_RUN no original Home PID")
    shell("am", "force-stop", PACKAGE)
    wait_for(lambda: not pids(), "old Home PID gone")
    open_home()
    new = pids()
    require(new and old.isdisjoint(new), "NOT_RUN fresh Home process not established")
    observed = open_grid()
    require(observed == target, f"FAIL cold reopen showed {format_size(observed)} not {format_size(target)}")
    require(default_home() == role, "FAIL system default Home resolution changed")
    print(f"COLD pid_changed={','.join(sorted(old))}->{','.join(sorted(new))} grid={format_size(observed)}")
    print("PASS ordinary installed grid; official 2.7.6 comparison NOT_RUN")


def self_test():
    root = ET.fromstring(f'''<hierarchy>
      <node package="other" content-desc="Grid size&#10;Wrong package&#10;9x9" clickable="true"/>
      <node package="{PACKAGE}" content-desc="Grid size&#10;Arrange Home apps&#10;4×5" clickable="true"/>
      <node package="{PACKAGE}" text="4x5" checkable="true"/>
      <node package="{PACKAGE}" text="5x4" checkable="true"/>
      <node package="{PACKAGE}" text="8x8" checkable="false"/>
    </hierarchy>''')
    assert grid_size(root) == (4, 5) and other_size(root, (4, 5)) == (5, 4)
    assert item_for_size(root, (8, 8)) is None and size("grid changed to 5x4") is None
    root.append(root[1])
    assert grid_size(root) is None
    assert grid_size(ET.fromstring('<hierarchy/>')) is None
    print("PASS parser controls: exact size, foreign and non-option rejection, ambiguous or missing control")


if __name__ == "__main__":
    try:
        if sys.argv[1:] == ["--self-test"]:
            self_test()
        elif len(sys.argv) == 3 and sys.argv[1] == "--audit":
            audit(Path(sys.argv[2]))
        elif len(sys.argv) == 2:
            witness(Path(sys.argv[1]).resolve())
        else:
            raise WitnessError("Usage: ordinary_grid.py --self-test | --audit APK | APK")
    except (WitnessError, ET.ParseError, subprocess.TimeoutExpired, OSError) as exc:
        # Never emit raw UI trees, host temporary paths, or ADB responses.
        print(str(exc) if isinstance(exc, WitnessError) else f"NOT_RUN {type(exc).__name__}", file=sys.stderr)
        sys.exit(1)
