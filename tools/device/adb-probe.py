#!/usr/bin/env python3
"""Drive a single Android device over adb for install / launch / diagnose workflows.

Consolidates the one-shot device scripts used during this project
(`ui.py`, `verify_device.py`, `install_v19.py`, `nav.py`, `go.py`, `go2.py`,
`shot.py`, `probe.py`, `probe_cache.py`, `verify2.py`, `smoke_test.ps1`).
Every canned command became a subcommand; nothing is hardcoded to one APK,
one package or one screenshot path.

The adb executable is resolved in this order: `--adb`, `$ADB`, `$ANDROID_HOME`/
`$ANDROID_SDK_ROOT` + platform-tools, then `adb` on PATH. No drive letters.

Requires:
    Python 3.9+
    Android platform-tools (adb) on PATH or passed with --adb
    a device or emulator visible to `adb devices`

Usage:
    python adb-probe.py devices
    python adb-probe.py info --serial emulator-5554
    python adb-probe.py install --apk build/app.apk --reinstall
    python adb-probe.py launch  --package com.mimikko.mimikkoui
    python adb-probe.py logcat  --package com.mimikko.mimikkoui --lines 200 --crash
    python adb-probe.py screenshot --out evidence/home.png
    python adb-probe.py dump-ui --out evidence/ui.xml --print-nodes
    python adb-probe.py tap --text "Sign in"      # regex over text and content-desc
    python adb-probe.py tap --xy 540 1600
    python adb-probe.py wait  --package com.mimikko.mimikkoui --seconds 20

Exit codes: 0 success, 1 command/device failure, 2 bad input.
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
import xml.etree.ElementTree as ET

DEFAULT_TIMEOUT = 180


class AdbError(RuntimeError):
    """Raised when adb cannot be found or a command fails."""


def resolve_adb(explicit: str | None) -> str:
    candidates: list[str] = []
    if explicit:
        candidates.append(explicit)
    if os.environ.get("ADB"):
        candidates.append(os.environ["ADB"])
    for var in ("ANDROID_HOME", "ANDROID_SDK_ROOT"):
        root = os.environ.get(var)
        if root:
            candidates.append(os.path.join(root, "platform-tools",
                                           "adb.exe" if os.name == "nt" else "adb"))
    on_path = shutil.which("adb")
    if on_path:
        candidates.append(on_path)
    for candidate in candidates:
        if candidate and os.path.isfile(candidate):
            return candidate
    raise AdbError(
        "adb not found. Install Android platform-tools and put adb on PATH, or "
        "pass --adb /path/to/adb (or set ANDROID_HOME).")


class Adb:
    def __init__(self, path: str, serial: str | None, timeout: int = DEFAULT_TIMEOUT) -> None:
        self.path = path
        self.serial = serial
        self.timeout = timeout

    def _prefix(self) -> list[str]:
        return [self.path] + (["-s", self.serial] if self.serial else [])

    def run(self, *args: str, binary: bool = False, check: bool = True):
        cmd = self._prefix() + list(args)
        try:
            proc = subprocess.run(cmd, capture_output=True, timeout=self.timeout)
        except subprocess.TimeoutExpired:
            raise AdbError(f"timeout after {self.timeout}s: {' '.join(cmd[1:])}")
        if check and proc.returncode != 0:
            message = (proc.stderr or proc.stdout).decode("utf-8", "replace").strip()
            raise AdbError(f"adb {' '.join(args)} failed (rc={proc.returncode}): {message}")
        if binary:
            return proc.returncode, proc.stdout
        return proc.returncode, proc.stdout.decode("utf-8", "replace")

    def text(self, *args: str) -> str:
        return self.run(*args)[1].strip()


def build_adb(args) -> Adb:
    return Adb(resolve_adb(args.adb), args.serial, args.timeout)


# ---------------------------------------------------------------------------
# subcommands
# ---------------------------------------------------------------------------
def cmd_devices(args) -> int:
    adb = Adb(resolve_adb(args.adb), None, args.timeout)
    output = adb.text("devices", "-l")
    print(output)
    ready = [line for line in output.splitlines()
             if line.strip() and not line.startswith("List of devices")
             and "\tdevice" in line]
    if not ready:
        print("error: no device in 'device' state", file=sys.stderr)
        return 1
    print(f"\n# {len(ready)} device(s) ready", file=sys.stderr)
    return 0


def cmd_info(args) -> int:
    adb = build_adb(args)
    props = [
        ("model", "ro.product.model"),
        ("device", "ro.product.device"),
        ("android", "ro.build.version.release"),
        ("sdk", "ro.build.version.sdk"),
        ("abis", "ro.product.cpu.abilist"),
        ("fingerprint", "ro.build.fingerprint"),
    ]
    print(f"# adb={adb.path} serial={adb.serial or '(default)'}")
    for label, key in props:
        try:
            print(f"{label:<12} {adb.text('shell', 'getprop', key)}")
        except AdbError as exc:
            print(f"{label:<12} <error: {exc}>")
    if args.package:
        try:
            dump = adb.text("shell", "dumpsys", "package", args.package)
            for pattern, label in (
                (r"versionName=(\S+)", "versionName"),
                (r"versionCode=(\d+)", "versionCode"),
                (r"firstInstallTime=(.+)", "installed"),
            ):
                match = re.search(pattern, dump)
                if match:
                    print(f"{label:<12} {match.group(1).strip()}")
            granted = re.findall(r"(android\.permission\.[A-Z_]+): granted=true", dump)
            print(f"granted      {', '.join(sorted(set(granted))) or '(none)'}")
            pid = adb.text("shell", "pidof", args.package)
            print(f"pid          {pid or '(not running)'}")
        except AdbError as exc:
            print(f"package      <error: {exc}>")
    return 0


def cmd_install(args) -> int:
    adb = build_adb(args)
    if not os.path.isfile(args.apk):
        print(f"error: no such APK: {args.apk}", file=sys.stderr)
        return 2
    flags = ["-r"] if args.reinstall else []
    flags += ["-g"] if args.grant else []
    flags += ["-d"] if args.downgrade else []
    output = adb.text("install", *flags, os.path.abspath(args.apk))
    print(output)
    if "Success" not in output:
        print("error: install did not report Success", file=sys.stderr)
        return 1
    return 0


def resolve_launcher(adb: Adb, package: str, activity: str | None) -> str | None:
    if activity:
        return activity if "/" in activity else f"{package}/{activity}"
    try:
        resolved = adb.text("shell", "cmd", "package", "resolve-activity", "--brief",
                            package)
        for line in reversed(resolved.splitlines()):
            if "/" in line:
                return line.strip()
    except AdbError:
        pass
    try:
        dump = adb.text("shell", "dumpsys", "package", package)
        match = re.search(r"android\.intent\.action\.MAIN:.{0,400}?("
                          + re.escape(package) + r"/[\w.$]+)", dump, re.S)
        if match:
            return match.group(1)
    except AdbError:
        pass
    return None


def cmd_launch(args) -> int:
    adb = build_adb(args)
    if args.clear_log:
        adb.run("logcat", "-c", check=False)
    adb.run("shell", "am", "force-stop", args.package, check=False)
    time.sleep(args.settle)
    component = resolve_launcher(adb, args.package, args.activity)
    if not component:
        print("error: could not resolve a launcher activity; pass --activity", file=sys.stderr)
        return 1
    output = adb.text("shell", "am", "start", "-W", "-n", component)
    print(output)
    print(f"# component {component}")
    if args.wait:
        deadline = time.time() + args.wait
        while time.time() < deadline:
            pid = adb.text("shell", "pidof", args.package)
            if pid:
                print(f"# pid {pid}")
                return 0
            time.sleep(1.0)
        print("error: process not alive after launch", file=sys.stderr)
        return 1
    pid = adb.text("shell", "pidof", args.package)
    print(f"# pid {pid or '(not running)'}")
    return 0 if pid else 1


def cmd_stop(args) -> int:
    adb = build_adb(args)
    adb.run("shell", "am", "force-stop", args.package, check=False)
    print(f"# force-stopped {args.package}")
    return 0


def cmd_logcat(args) -> int:
    adb = build_adb(args)
    if args.clear:
        adb.run("logcat", "-c", check=False)
        print("# logcat cleared")
        return 0
    cmd = ["logcat", "-d", "-v", "time"]
    try:
        raw = adb.text(*cmd)
    except AdbError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1
    lines = raw.splitlines()
    if args.package:
        pid = adb.text("shell", "pidof", args.package)
        if pid:
            pid = pid.split()[0]
            lines = [line for line in lines if f"( {pid})" in line or f" {pid} " in line]
            print(f"# filtered to pid {pid}", file=sys.stderr)
        else:
            print(f"# warning: {args.package} has no pid, log not filtered", file=sys.stderr)
    if args.crash:
        keys = ("FATAL EXCEPTION", "AndroidRuntime", "VerifyError", "ClassNotFound",
                "NoSuchMethod", "NoClassDefFound", "SIGSEGV", "ANR in")
        lines = [line for line in lines if any(k in line for k in keys)]
    for key in args.filter or []:
        lines = [line for line in lines if key in line]
    if args.lines:
        lines = lines[-args.lines:]
    print("\n".join(lines))
    print(f"\n# {len(lines)} line(s)", file=sys.stderr)
    return 0


def cmd_screenshot(args) -> int:
    adb = build_adb(args)
    target = os.path.abspath(args.out)
    os.makedirs(os.path.dirname(target) or ".", exist_ok=True)
    _rc, payload = adb.run("exec-out", "screencap", "-p", binary=True)
    if not payload.startswith(b"\x89PNG"):
        print("error: screencap did not return a PNG", file=sys.stderr)
        return 1
    with open(target, "wb") as handle:
        handle.write(payload)
    print(f"# wrote {target} ({len(payload)} bytes)")
    return 0


def dump_ui(adb: Adb, remote: str = "/sdcard/window_dump.xml") -> ET.Element:
    adb.run("shell", "uiautomator", "dump", remote, check=False)
    with tempfile.TemporaryDirectory() as tmp:
        local = os.path.join(tmp, "ui.xml")
        adb.run("pull", remote, local, check=False)
        try:
            return ET.parse(local).getroot()
        except ET.ParseError as exc:
            raise AdbError(f"uiautomator dump could not be parsed: {exc}")


def iter_nodes(root: ET.Element):
    for node in root.iter("node"):
        yield node


def describe(node: ET.Element) -> tuple[str, str, str]:
    return (node.get("text") or "", node.get("content-desc") or "",
            node.get("bounds") or "")


def cmd_dump_ui(args) -> int:
    adb = build_adb(args)
    root = dump_ui(adb)
    nodes = list(iter_nodes(root))
    if args.out:
        target = os.path.abspath(args.out)
        os.makedirs(os.path.dirname(target) or ".", exist_ok=True)
        ET.ElementTree(root).write(target, encoding="utf-8", xml_declaration=True)
        print(f"# wrote {target} ({len(nodes)} nodes)")
    if args.print_nodes:
        for node in nodes:
            text, desc, bounds = describe(node)
            if text or desc:
                print(f"  {text!r} | {desc!r} | {bounds}")
    print(f"# {len(nodes)} nodes", file=sys.stderr)
    return 0


def parse_bounds(value: str) -> tuple[int, int, int, int] | None:
    match = re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", value or "")
    if not match:
        return None
    return tuple(int(g) for g in match.groups())  # type: ignore[return-value]


def cmd_tap(args) -> int:
    adb = build_adb(args)
    if args.text:
        pattern = re.compile(args.text)
        root = dump_ui(adb)
        found = None
        for node in iter_nodes(root):
            text, desc, bounds = describe(node)
            if pattern.search(text) or pattern.search(desc):
                box = parse_bounds(bounds)
                if box:
                    found = box
                    print(f"# matched {text!r}{desc!r} bounds={bounds}")
                    break
        if not found:
            print(f"error: no node matching {args.text!r}", file=sys.stderr)
            return 1
        left, top, right, bottom = found
        x, y = (left + right) // 2, (top + bottom) // 2
    else:
        if args.xy is None or len(args.xy) != 2:
            print("error: give either --text REGEX or --xy X Y", file=sys.stderr)
            return 2
        x, y = args.xy
    adb.run("shell", "input", "tap", str(x), str(y))
    print(f"# tapped {x},{y}")
    return 0


def cmd_text(args) -> int:
    adb = build_adb(args)
    escaped = args.value.replace(" ", "%s")
    adb.run("shell", "input", "text", escaped)
    print(f"# typed {len(args.value)} characters")
    return 0


def cmd_wait(args) -> int:
    adb = build_adb(args)
    deadline = time.time() + args.seconds
    while time.time() < deadline:
        pid = adb.text("shell", "pidof", args.package)
        if pid:
            print(f"# {args.package} running, pid {pid}")
            return 0
        time.sleep(1.0)
    print(f"error: {args.package} not running after {args.seconds}s", file=sys.stderr)
    return 1


def build_parser() -> argparse.ArgumentParser:
    common = argparse.ArgumentParser(add_help=False)
    common.add_argument("--adb", help="path to the adb executable")
    common.add_argument("--serial", help="device serial (-s); omit for the only device")
    common.add_argument("--timeout", type=int, default=DEFAULT_TIMEOUT,
                        help=f"per-command timeout in seconds (default {DEFAULT_TIMEOUT})")

    parser = argparse.ArgumentParser(
        prog="adb-probe.py",
        description="Install, launch and diagnose an app on one Android device over adb.",
        epilog="Requires: python 3.9+, Android platform-tools (adb), a connected device.",
    )
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("devices", parents=[common], help="list attached devices")
    p.set_defaults(func=cmd_devices)

    p = sub.add_parser("info", parents=[common], help="device properties and package state")
    p.add_argument("--package", help="also report version, granted permissions and pid")
    p.set_defaults(func=cmd_info)

    p = sub.add_parser("install", parents=[common], help="install an APK")
    p.add_argument("--apk", required=True)
    p.add_argument("--reinstall", action="store_true", help="-r")
    p.add_argument("--grant", action="store_true", help="-g (grant runtime permissions)")
    p.add_argument("--downgrade", action="store_true", help="-d")
    p.set_defaults(func=cmd_install)

    p = sub.add_parser("launch", parents=[common], help="force-stop then cold start the app")
    p.add_argument("--package", required=True)
    p.add_argument("--activity", help="explicit activity; resolved automatically if omitted")
    p.add_argument("--wait", type=int, default=0, help="seconds to wait for the pid")
    p.add_argument("--settle", type=float, default=2.0, help="seconds between stop and start")
    p.add_argument("--clear-log", action="store_true", help="clear logcat before starting")
    p.set_defaults(func=cmd_launch)

    p = sub.add_parser("stop", parents=[common], help="force-stop a package")
    p.add_argument("--package", required=True)
    p.set_defaults(func=cmd_stop)

    p = sub.add_parser("logcat", parents=[common], help="dump and filter logcat")
    p.add_argument("--package", help="filter to the pid of this package")
    p.add_argument("--lines", type=int, default=200, help="keep the last N lines")
    p.add_argument("--crash", action="store_true", help="keep crash/verify-error lines only")
    p.add_argument("--filter", action="append", help="keep lines containing this string")
    p.add_argument("--clear", action="store_true", help="clear the buffer and exit")
    p.set_defaults(func=cmd_logcat)

    p = sub.add_parser("screenshot", parents=[common], help="save a PNG screenshot")
    p.add_argument("--out", required=True)
    p.set_defaults(func=cmd_screenshot)

    p = sub.add_parser("dump-ui", parents=[common], help="dump the uiautomator hierarchy")
    p.add_argument("--out", help="write the XML here")
    p.add_argument("--print-nodes", action="store_true", help="print text/desc/bounds")
    p.set_defaults(func=cmd_dump_ui)

    p = sub.add_parser("tap", parents=[common], help="tap a node matching a regex, or x y")
    p.add_argument("--text", help="regex matched against text and content-desc")
    p.add_argument("--xy", nargs=2, type=int, metavar=("X", "Y"))
    p.set_defaults(func=cmd_tap)

    p = sub.add_parser("text", parents=[common], help="type text into the focused field")
    p.add_argument("value")
    p.set_defaults(func=cmd_text)

    p = sub.add_parser("wait", parents=[common], help="wait until a package is running")
    p.add_argument("--package", required=True)
    p.add_argument("--seconds", type=int, default=30)
    p.set_defaults(func=cmd_wait)
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        return args.func(args)
    except AdbError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1
    except KeyboardInterrupt:
        return 1


if __name__ == "__main__":
    sys.exit(main())
