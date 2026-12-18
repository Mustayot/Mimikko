"""Observe the ordinary installed Home grid on one already-isolated disposable AVD."""

import hashlib
from pathlib import Path
import re
import subprocess
import sys
import time
import xml.etree.ElementTree as ET
from uuid import uuid4
from zipfile import ZipFile

PACKAGE = "org.mimikko.launcher"
HOME = "com.android.launcher3.Launcher"
SETTINGS = "com.android.launcher3.DesktopTools"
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


def observe(run=command, sample_id=None):
    """Read only an XML file confirmed written by this very Android 9 dump."""
    path = f"/data/local/tmp/ordinary-grid-{sample_id or uuid4().hex}.xml"
    def device(*args):
        return run("-s", SERIAL, "shell", *args)

    probe = device("test", "-e", path)
    require(probe.returncode == 1 and not probe.stdout.strip() and not probe.stderr.strip(),
            "NOT_RUN sample path was not demonstrably fresh")
    try:
        created = device("uiautomator", "dump", path)
        expected = f"UI hierchary dumped to: {path}"
        if created.returncode != 0 or created.stderr.strip() or created.stdout.strip() != expected:
            # API 28 reports idle/root failures on stderr and can exit zero.
            # Do not read any XML after such a failed observation.
            return None
        sample = device("cat", path)
        require(sample.returncode == 0 and not sample.stderr.strip(), "NOT_RUN fresh UI XML unavailable")
        root = ET.fromstring(sample.stdout)
        require(root.tag == "hierarchy" and root.find("node") is not None,
                "NOT_RUN fresh UI hierarchy missing")
        return root
    finally:
        # This path is uniquely generated, checked absent above, and lives on
        # this disposable AVD only. Keep raw UI files out of artifacts/logs.
        device("rm", "-f", path)


def package_nodes(root):
    return [] if root is None else [n for n in root.iter("node") if n.get("package") == PACKAGE]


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


def modal_present(root):
    if root is None:
        return False
    dialog_ids = {"alertTitle", "parentPanel", "buttonPanel", "select_dialog_listview"}
    return any(n.get("resource-id", "").split(":id/")[-1] in dialog_ids
               or n.get("text", "").startswith("Current desktop grid:")
               for n in root.iter("node"))


def grid_settings(root):
    heading = unique(nodes_named(root, "launcher_settings_heading"))
    return (heading is not None and heading.get("text") == "Icon layout"
            and not modal_present(root) and grid_row(root) is not None)


def grid_checkpoint(root, settings_resumed):
    return grid_size(root) if settings_resumed and grid_settings(root) else None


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


def resumed(activity):
    component = re.escape(PACKAGE + "/" + activity)
    return any(re.search(r"(?:mResumedActivity|topResumedActivity):.*\s" + component + r"(?=\s|})", line)
               for line in shell("dumpsys", "activity", "activities").splitlines())


def home_resumed():
    return resumed(HOME)


def current_grid():
    if not resumed(SETTINGS):
        return None
    root = observe()
    return grid_checkpoint(root, resumed(SETTINGS))


def open_home():
    shell("am", "start", "-W", "-a", MAIN, "-c", LAUNCHER, "-n", ICON)
    wait_for(home_resumed, "actual Launcher activity from ordinary icon")
    def first_surface():
        if not home_resumed():
            return None
        root = observe()
        skip = unique(exact_label(root, "Use Home without the assistant"))
        return ("skip", skip) if skip is not None else (
            ("home", None) if unique(nodes_named(root, "workspace")) is not None and not modal_present(root)
            else None)

    state, skip = wait_for(first_surface, "first-run skip or actual workspace")
    if state == "skip":
        tap(skip)
        wait_for(lambda: (surface := first_surface()) and surface[0] == "home", "uncovered Home workspace")


def open_grid():
    require(home_resumed(), "NOT_RUN ordinary Launcher not foreground")
    root = wait_for(observe, "fresh Home UI")
    workspace = unique(nodes_named(root, "workspace"))
    require(workspace is not None and not modal_present(root) and home_resumed(),
            "NOT_RUN cannot positively identify unobscured foreground Home workspace")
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
    return wait_for(current_grid, "numeric active grid on foreground Icon layout")


def confirmation_title(target):
    return f"Current desktop grid: {target[0]} × {target[1]} (rows × columns)"


def confirmation_button(root, target, label):
    if not resumed(SETTINGS) or unique(exact_label(root, confirmation_title(target))) is None:
        return None
    return unique(exact_label(root, label))


def select_grid(baseline, target=None):
    require(resumed(SETTINGS), "NOT_RUN Icon layout not foreground before selection")
    tap(wait_node(lambda r: grid_row(r) if grid_settings(r) else None, "Grid size row"))
    if target is None:
        target = wait_for(lambda: other_size(observe(), baseline), "different available grid")
    tap(wait_node(lambda r: item_for_size(r, target), "selected target numeric grid"))
    wait_node(lambda r: confirmation_button(r, target, "Cancel"), "grid-specific confirmation dialog")
    return target


def pids():
    result = command("-s", SERIAL, "shell", "pidof", PACKAGE)
    output = result.stdout.strip()
    if result.returncode == 1 and not output and not result.stderr.strip():
        return set()
    require(result.returncode == 0 and re.fullmatch(r"[0-9]+(?:\s+[0-9]+)*", output),
            "NOT_RUN PID observation failed")
    return set(output.split())


def home_component(output):
    component = output.splitlines()[-1] if output else ""
    if (not re.fullmatch(r"[\w.]+/[\w.$]+", component) or component.startswith(PACKAGE + "/")
            or component.rsplit(".", 1)[-1] in ("ResolverActivity", "ChooserActivity")):
        return None
    return component


def default_home():
    component = home_component(shell("cmd", "package", "resolve-activity", "--brief", "-a", MAIN,
                                     "-c", "android.intent.category.HOME"))
    require(component, "BLOCKED resolved HOME is not a concrete independent fallback")
    return component


def install_result_ok(result):
    # Modern platform-tools prepend this progress banner on a normal success.
    lines = tuple(line.strip() for line in result.stdout.splitlines() if line.strip())
    known = (("Success",), ("Performing Streamed Install", "Success"),
             ("Performing Push Install", "Success"))
    transport_error = re.search(r"\b(?:failed|failure|error)\b", result.stderr, re.IGNORECASE)
    return result.returncode == 0 and lines in known and transport_error is None


def installed_base_ok(result):
    prefix = re.escape(PACKAGE)
    return (result.returncode == 0 and not result.stderr.strip() and
            re.fullmatch(r"package:/data/app/(?:[A-Za-z0-9_~=-]+/)?" + prefix +
                         r"-[A-Za-z0-9_~=-]+/base\.apk", result.stdout.strip()) is not None)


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
    role = default_home()
    install = command("-s", SERIAL, "install", str(apk))
    require(install_result_ok(install), f"BLOCKED ordinary APK install did not report exact success ({install.returncode})")
    package_path = command("-s", SERIAL, "shell", "pm", "path", PACKAGE)
    require(installed_base_ok(package_path), "BLOCKED ordinary package base APK not positively identified")
    print(f"INSTALLED package={PACKAGE} base_apk_verified=true", flush=True)
    require(default_home() == role, "BLOCKED installing introduced a different HOME resolver")
    open_home()
    initial = open_grid()
    target = select_grid(initial)
    tap(wait_node(lambda r: confirmation_button(r, target, "Cancel"), "cancel exact confirmation"))
    observed = wait_for(current_grid, "foreground Icon layout grid after confirmation closes")
    require(observed == initial, f"FAIL cancel changed {format_size(initial)} to {format_size(observed)}")
    print(f"CANCEL {format_size(initial)} -> {format_size(observed)}", flush=True)
    require(select_grid(initial, target) == target, "NOT_RUN cannot reselect the exact target")
    tap(wait_node(lambda r: confirmation_button(r, target, "OK"), "confirm exact grid change"))
    wait_for(lambda: current_grid() == target, "exact target after confirmation closes")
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
      <node package="{PACKAGE}" resource-id="{PACKAGE}:id/launcher_settings_heading" text="Icon layout"/>
      <node package="{PACKAGE}" content-desc="Grid size&#10;Arrange Home apps&#10;4×5" clickable="true"/>
      <node package="{PACKAGE}" text="4x5" checkable="true"/>
      <node package="{PACKAGE}" text="5x4" checkable="true"/>
      <node package="{PACKAGE}" text="8x8" checkable="false"/>
    </hierarchy>''')
    assert grid_size(root) == (4, 5) and other_size(root, (4, 5)) == (5, 4)
    assert item_for_size(root, (8, 8)) is None and size("grid changed to 5x4") is None
    assert grid_checkpoint(root, True) == (4, 5) and grid_checkpoint(root, False) is None
    assert home_component("com.android.launcher3/.Launcher") == "com.android.launcher3/.Launcher"
    assert home_component("android/com.android.internal.app.ResolverActivity") is None
    assert home_component(f"{PACKAGE}/{HOME}") is None
    def result(code, out, err=""):
        return subprocess.CompletedProcess([], code, out, err)
    assert install_result_ok(result(0, "Success\r\n"))
    assert install_result_ok(result(0, "Performing Streamed Install\nSuccess\n"))
    assert install_result_ok(result(0, "Performing Push Install\nSuccess\n"))
    for failure in (result(1, "Performing Streamed Install\nSuccess\n"),
                    result(0, "Performing Streamed Install\nFailure [not installed]"),
                    result(0, "Failure [refused]\nSuccess\n"), result(0, "Not Success"),
                    result(0, "Success\nFailure [late]"), result(0, "Success", "adb: failed to install")):
        assert not install_result_ok(failure)
    assert installed_base_ok(result(0, f"package:/data/app/{PACKAGE}-gVxdVMnQ==/base.apk\n"))
    for wrong in (f"package:/tmp/{PACKAGE}-gVxdVMnQ==/base.apk",
                  "package:/data/app/com.android.launcher3-gVxdVMnQ==/base.apk",
                  f"package:/data/app/{PACKAGE}-gVxdVMnQ==/split_config.en.apk"):
        assert not installed_base_ok(result(0, wrong))
    assert not installed_base_ok(result(1, f"package:/data/app/{PACKAGE}-gVxdVMnQ==/base.apk"))
    heading = unique(nodes_named(root, "launcher_settings_heading"))
    root.remove(heading)
    assert grid_checkpoint(root, True) is None
    root.append(heading)
    dialog = ET.SubElement(root, "node", {"resource-id": "android:id/alertTitle",
                                          "text": confirmation_title((5, 4))})
    assert grid_size(root) == (4, 5) and grid_checkpoint(root, True) is None
    root.remove(dialog)
    assert grid_checkpoint(root, True) == (4, 5)
    root.append(unique([n for n in package_nodes(root) if n.get("content-desc", "").startswith("Grid size")]))
    assert grid_size(root) is None
    assert grid_size(ET.fromstring('<hierarchy/>')) is None

    def fake_dump(test_result=1, dump_status=0, stdout=None, stderr="", xml='<hierarchy><node/></hierarchy>'):
        seen = []
        def run(*args):
            mode, *rest = args[3:]
            seen.append(mode)
            path = rest[-1]
            result = {"test": (test_result, "", ""),
                      "uiautomator": (dump_status, f"UI hierchary dumped to: {path}" if stdout is None else stdout,
                                      stderr), "cat": (0, xml, ""), "rm": (0, "", "")}[mode]
            return subprocess.CompletedProcess(args, *result)
        return run, seen

    fresh, calls = fake_dump()
    assert observe(fresh, "fresh").tag == "hierarchy" and calls == ["test", "uiautomator", "cat", "rm"]
    for params in ({"stderr":"ERROR: could not get idle state."}, {"stdout":""}, {"dump_status":1},
                   {"stdout":"UI hierchary dumped to: /data/local/tmp/prior.xml"}):
        failed, calls = fake_dump(**params)
        assert observe(failed, "failed") is None and calls == ["test", "uiautomator", "rm"]
    stale, calls = fake_dump(test_result=0)
    try:
        observe(stale, "stale")
    except WitnessError:
        assert calls == ["test"]
    else:
        raise AssertionError("existing/stale XML was accepted")
    print("PASS exact ADB install/package checks, numeric grid, foreground/modal exclusion, and stale/failure controls")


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
