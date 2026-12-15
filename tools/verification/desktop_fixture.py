"""Candidate-only P3/P4 folder journey on the verified disposable offline replay profile.

No install, role change, login, database reads or resets. See tests/device/README.md.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import re
import subprocess
import sys

from classic_parity import digest, require
from companion_fixture import (
    FixtureAssertion, FixtureBoundaryError, Journey, PACKAGE, bounds, clickable, owned, resource,
    verified_device,
)

DEVICE_FIXTURE = "org.mimikko.fixture"
HOME = PACKAGE + "/com.android.launcher3.Launcher"
ALPHA, BETA = "AA Fixture Alpha", "AB Fixture Beta"
BETA_ACTIVITY = DEVICE_FIXTURE + "/.FolderBeta"
CREATED, RENAMED = "OfflineFolder", "OfflineRenamed"


def component(value):
    package, activity = value.split("/", 1)
    return package + "/" + (package + activity if activity.startswith(".") else activity)


def foreground(device):
    output = device.shell("dumpsys", "activity", "activities")
    matches = re.findall(
        r"(?:topResumedActivity|mResumedActivity)[:=]\s*ActivityRecord\{\S+\s+u0\s+(\S+)",
        output)
    if len(matches) != 1:
        raise FixtureBoundaryError("Foreground is not uniquely observed")
    return component(matches[0])


def check_home(device):
    output = device.shell(
        "cmd", "package", "resolve-activity", "--brief", "--user", "0",
        "-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME")
    require(output and component(output.splitlines()[-1]) == HOME,
            "Set the candidate as Home manually on the disposable profile")


def preflight(serial, apk, fixture):
    devices = subprocess.run(
        ["adb", "devices"], capture_output=True, stdin=subprocess.DEVNULL, timeout=8, check=True)
    require(re.fullmatch(rb"emulator-[0-9]+", serial.encode()) is not None
            and devices.stdout.split() == [b"List", b"of", b"devices", b"attached", serial.encode(), b"device"],
            "Connect exactly one authorized disposable emulator")
    device = verified_device(serial, apk)
    require(device.shell("am", "get-current-user") == "0", "Use the primary test user")
    path = device.shell("pm", "path", DEVICE_FIXTURE)
    require(re.fullmatch(r"package:/data/app/[a-zA-Z0-9._=+/-]+/base\.apk", path)
            and digest(device.run("exec-out", "cat", path[8:])) == digest(fixture.read_bytes()),
            "Installed fixture must match the supplied APK")
    check_home(device)
    require(foreground(device) == HOME, "Finish the setup and start on Home manually")
    return device


def text(root, value, *, description=False, clickable_only=False):
    attribute = "content-desc" if description else "text"
    return owned(root, lambda node: node.get(attribute) == value
                 and (not clickable_only or clickable(node)))


def leaf_order(root):
    content = resource(root, "folder_content")
    if content is None:
        return None
    nodes = [text(content, label, clickable_only=True) for label in (ALPHA, BETA)]
    if any(node is None for node in nodes):
        return None
    positions = {node.get("text"): bounds(node) for node in nodes}
    ordered = tuple(sorted(positions, key=lambda name: (positions[name][1], positions[name][0])))
    return ordered if len(set(positions.values())) == 2 else None


class DesktopJourney(Journey):
    def require_foreground(self, expected):
        if foreground(self.device) != component(expected):
            raise FixtureBoundaryError("Unexpected foreground; stop before input")

    def poll_foreground(self, expected):
        for _ in range(8):
            if foreground(self.device) == component(expected):
                return
            self.device.pause()
        raise FixtureBoundaryError("Expected activity did not become foreground")

    def input(self, *args, expected=HOME):
        self.require_foreground(expected)
        self.device.shell("input", *args)

    def tap(self, node):
        self.require_foreground(HOME)
        super().tap(node)

    def key(self, *codes, expected=HOME):
        self.input("keyevent", *codes, expected=expected)

    def node(self, key, *, active=True):
        return self.wait_for(lambda root: node_if(
            resource(root, key), clickable if active else lambda node: node is not None))

    def label(self, value, *, description=False):
        return self.wait_for(lambda root: text(root, value, description=description, clickable_only=True))

    def desktop_one(self):
        apps = self.label("Apps list", description=True)
        left, top, right, bottom = bounds(apps)
        x, y = str((left + right) // 2), str((top + bottom) // 2)
        self.input("swipe", x, y, x, y, "700")
        # AlertDialog rows often expose text on the nonclickable child, not on the row.
        self.menu_row("Go to page")
        self.menu_row("Desktop 1")
        self.wait_for(self.workspace_page, blocked=True)

    def menu_row(self, title):
        def row(root):
            menu = owned(root, lambda node: node.get("class") == "android.widget.ListView")
            label = text(menu, title) if menu is not None else None
            return label if label is not None and label.get("enabled") == "true" else None
        # Framework AlertDialog list items delegate touch to ListView even when
        # their text view doesn't expose a click action.
        left, top, right, bottom = bounds(self.wait_for(row))
        self.input("tap", str((left + right) // 2), str((top + bottom) // 2))

    def drawer(self):
        self.tap(self.label("Apps list", description=True))
        self.node("desktop_create_folder")

    def start_folder(self):
        self.tap(self.node("desktop_create_folder"))
        self.node("desktop_folder_name")

    def visible(self, key):
        return resource(self.device.ui(), key) is not None

    def back_until_hidden(self, key):
        # A focused editor/IME is entitled to handle Back before the containing view.
        for _ in range(3):
            if not self.visible(key):
                return
            self.key("KEYCODE_BACK")
        if self.visible(key):
            raise FixtureAssertion("Expected the surface to close after Back")

    def select_leaf(self, title):
        def leaf(root, checked):
            row = text(root, title, clickable_only=True)
            return node_if(row, lambda node: node is not None and node.get("checkable") == "true"
                           and node.get("checked") == checked)
        self.tap(self.wait_for(lambda root: leaf(root, "false")))
        self.wait_for(lambda root: leaf(root, "true"))

    def filter_key(self, key, query):
        self.key(key)
        self.wait_for(lambda root: node_if(resource(root, "search_box_input"),
            lambda field: field is not None and field.get("focused") == "true"
            and field.get("text", "").lower() == query.lower()))

    def named_icon(self, title):
        return self.label("Folder: " + title, description=True)

    def stable_folder(self, title, position):
        assert_equal(bounds(self.named_icon(title)), position, "Workspace folder slot changed")
        self.tap(self.named_icon(title))
        order = self.wait_for(leaf_order)
        assert_equal(order, (BETA, ALPHA), "Children no longer follow selection order")

    def replay(self):
        self.stage = "desktop-page"
        self.desktop_one()
        self.drawer()
        self.stage = "batch-cancel"
        self.start_folder()
        self.select_leaf(BETA)
        # An unhandled printable key must leave the batch editor and its name alone.
        editor = self.node("desktop_folder_name")
        assert_equal(editor.get("focused"), "false", "Expected no editor focus before typing")
        original = editor.get("text")
        self.key("KEYCODE_Q")
        assert_equal(self.node("desktop_folder_name").get("text"), original,
                     "Name changed without editor focus")
        self.tap(self.wait_for(lambda root: owned(root, lambda node:
            clickable(node) and node.get("text", "").lower() == "cancel")))
        self.node("desktop_create_folder")
        self.stage = "batch-back"
        self.start_folder()
        self.select_leaf(ALPHA)
        self.key("KEYCODE_BACK")
        self.node("desktop_create_folder")
        self.stage = "ordinary-search"
        self.filter_key("KEYCODE_A", "a")
        self.back_until_hidden("desktop_create_folder")
        self.wait_for(self.workspace_page, blocked=True)
        self.stage = "place-named-folder"
        self.drawer()
        self.start_folder()
        confirm = self.node("drawer_batch_action", active=False)
        assert_equal(confirm.get("enabled"), "false", "Canceled selection leaked into a new batch")
        self.select_leaf(BETA)
        self.select_leaf(ALPHA)
        self.tap(self.node("desktop_folder_name"))
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("focused") == "true"))
        self.input("text", CREATED)
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("text") == CREATED))
        self.tap(self.node("drawer_batch_action"))
        slot = bounds(self.named_icon(CREATED))

        self.stage = "rename-existing-folder"
        self.stable_folder(CREATED, slot)
        self.tap(self.node("folder_name"))
        self.wait_for(lambda root: node_if(resource(root, "folder_name"),
            lambda field: field is not None and field.get("focused") == "true"))
        self.input("text", RENAMED)
        self.wait_for(lambda root: node_if(resource(root, "folder_name"),
            lambda field: field is not None and field.get("text") == RENAMED))
        self.back_until_hidden("folder_content")
        assert_equal(bounds(self.named_icon(RENAMED)), slot, "Rename moved the folder")

        self.stage = "child-launch"
        self.stable_folder(RENAMED, slot)
        self.tap(self.label(BETA))
        self.poll_foreground(BETA_ACTIVITY)
        self.stage = "warm-home-return"
        check_home(self.device)
        self.key("KEYCODE_HOME", expected=BETA_ACTIVITY)
        self.poll_foreground(HOME)
        self.stable_folder(RENAMED, slot)
        self.stage = "cold-home-return"
        self.tap(self.label(BETA))
        self.poll_foreground(BETA_ACTIVITY)
        self.require_foreground(BETA_ACTIVITY)
        require(re.fullmatch(r"[0-9]+", self.device.shell("pidof", PACKAGE)),
                "Launcher process not observed before cold exit")
        # Ordinary background-app stop, not force-stop or data clear. Verify actual absence.
        self.device.shell("am", "kill", PACKAGE)
        for _ in range(8):
            if process_absent(self.device.shell("pidof " + PACKAGE + "; echo result=$?")):
                break
            self.device.pause()
        else:
            raise FixtureBoundaryError("Launcher background process did not exit")
        check_home(self.device)
        self.key("KEYCODE_HOME", expected=BETA_ACTIVITY)
        self.poll_foreground(HOME)
        require(re.fullmatch(r"[0-9]+", self.device.shell("pidof", PACKAGE)),
                "Launcher did not reopen in a new process")
        # A true cold Home can choose the saved default (Companion). Return to the
        # exact same ordinal before checking the visible slot and child order.
        self.desktop_one()
        self.stable_folder(RENAMED, slot)
        self.key("KEYCODE_BACK")
        assert_equal(bounds(self.named_icon(RENAMED)), slot, "Folder not retained on Home")


def node_if(node, predicate):
    return node if predicate(node) else None


def assert_equal(actual, expected, message):
    if actual != expected:
        raise FixtureAssertion(message)


def process_absent(output):
    return output == "result=1"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", required=True, type=Path)
    parser.add_argument("--fixture-apk", required=True, type=Path)
    parser.add_argument("--verify-only", action="store_true")
    args = parser.parse_args()
    stage = "isolate-and-verify"
    journey = None
    try:
        device = preflight(args.serial, args.apk, args.fixture_apk)
        if args.verify_only:
            return 0
        journey = DesktopJourney(device)
        journey.replay()
    except FixtureAssertion:
        print("FAIL candidate desktop fixture at " + journey.stage, file=sys.stderr)
        return 1
    except Exception:
        print("BLOCKED candidate desktop fixture at " + (journey.stage if journey else stage),
              file=sys.stderr)
        return 2
    print("PASS candidate desktop fixture: batch cancel/back, search, rename, child launch, warm/cold slot and order")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
