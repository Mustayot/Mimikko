"""Candidate-only P3/P4 folder journey on the verified disposable offline replay profile.

No install, role change, login, database reads or resets. See tests/device/README.md.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import re
import shutil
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
CREATED, RENAMED, EMPTY_DRAFT = "OfflineFolder", "OfflineRenamed", "UnusedEmptyFolder"


def component(value):
    package, activity = value.split("/", 1)
    return package + "/" + (package + activity if activity.startswith(".") else activity)


def foreground(device):
    output = device.shell("dumpsys", "activity", "activities")
    matches = re.findall(
        r"(?:topResumedActivity|mResumedActivity)[:=]\s*ActivityRecord\{\S+\s+u(\d+)\s+(\S+)",
        output)
    if len(matches) != 1 or matches[0][0] != "0":
        raise FixtureBoundaryError("Primary-user foreground is not uniquely observed")
    return component(matches[0][1])


def check_home(device):
    output = device.shell(
        "cmd", "package", "resolve-activity", "--brief", "--user", "0",
        "-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME")
    require(output and component(output.splitlines()[-1]) == HOME,
            "Set the candidate as Home manually on the disposable profile")


def local_preflight(serial):
    require(re.fullmatch(r"emulator-[0-9]+", serial) is not None,
            "Use a local disposable emulator serial")
    # Establish isolation before starting or contacting the standard ADB server.
    links = subprocess.run(["ip", "-o", "link", "show"], capture_output=True,
                           timeout=4, check=True).stdout.splitlines()
    require(len(links) == 1 and re.match(rb"^\d+: lo:", links[0]),
            "Isolated loopback-only namespace required")
    require(not any(key in os.environ for key in (
        "ADB_SERVER_SOCKET", "ANDROID_ADB_SERVER_ADDRESS", "ANDROID_ADB_SERVER_PORT")),
        "Use the default local ADB server, not an address, socket, or port override")
    require(shutil.which("adb") is not None, "Local ADB executable unavailable")


def preflight(serial, apk, fixture):
    local_preflight(serial)
    devices = subprocess.run(
        ["adb", "devices"], capture_output=True, stdin=subprocess.DEVNULL, timeout=8, check=True)
    require(devices.stdout.split() == [b"List", b"of", b"devices", b"attached", serial.encode(), b"device"],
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


def folder_cells(root):
    content = resource(root, "folder_content")
    if content is None:
        return None
    # Include disabled named children and unlabeled actionable cells in the count.
    cells = [node for node in content.iter("node") if node is not content
             and (node.get("clickable") == "true" or node.get("long-clickable") == "true"
                  or (len(node) == 0 and (node.get("text") or node.get("content-desc"))))]
    if len(cells) != 2 or any(node.get("package") != PACKAGE or not clickable(node) for node in cells):
        return None
    if {node.get("text") for node in cells} != {ALPHA, BETA}:
        return None
    slots = [(bounds(node), node) for node in cells]
    if slots[0][0] == slots[1][0]:
        return None
    return tuple(node for _, node in sorted(slots, key=lambda entry: (entry[0][1], entry[0][0])))


def leaf_order(root):
    cells = folder_cells(root)
    return tuple(node.get("text") for node in cells) if cells is not None else None


def folder_icon(root, title):
    return text(root, "Folder: " + title, description=True)


def check_folder_titles(root, *, present=None, absent=()):
    for title in absent:
        assert_equal(folder_icon(root, title), None, "Unexpected pre-existing folder title")
    return folder_icon(root, present) if present is not None else None


def launcher_pid(device):
    pid = device.shell("pidof", PACKAGE)
    if re.fullmatch(r"[1-9][0-9]*", pid) is None:
        raise FixtureBoundaryError("Expected one valid launcher PID")
    return pid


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

    def home_ui(self):
        self.require_foreground(HOME)
        return self.device.ui()

    def wait_for(self, query, attempts=5, blocked=False):
        for _ in range(attempts):
            result = query(self.home_ui())
            if result is not None:
                return result
            self.device.pause()
        if blocked:
            raise FixtureBoundaryError("Required Home page proof unavailable")
        raise FixtureAssertion("Expected state did not settle")

    def return_home(self, *, warm_pid=None):
        check_home(self.device)
        self.key("KEYCODE_HOME", expected=BETA_ACTIVITY)
        self.poll_foreground(HOME)
        pid = launcher_pid(self.device)
        if warm_pid is not None:
            assert_equal(pid, warm_pid, "Launcher restarted during the warm return")
        return pid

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
        return resource(self.home_ui(), key) is not None

    def back_until_hidden(self, key):
        # A focused editor/IME is entitled to handle Back before the containing view.
        for _ in range(3):
            if not self.visible(key):
                return
            self.key("KEYCODE_BACK")
        if self.visible(key):
            raise FixtureAssertion("Expected the surface to close after Back")

    @classmethod
    def drawer_returned_home(cls, root):
        if resource(root, "search_container_all_apps") is not None:
            return None
        return cls.workspace_page(root)

    @staticmethod
    def selection_leaf(root, title, checked):
        row = text(root, title, clickable_only=True)
        return node_if(row, lambda node: node is not None and node.get("checkable") == "true"
                       and node.get("checked") == checked)

    def select_leaf(self, title):
        self.tap(self.wait_for(lambda root: self.selection_leaf(root, title, "false")))
        self.wait_for(lambda root: self.selection_leaf(root, title, "true"))

    def filter_key(self, key, query):
        self.key(key)
        self.wait_for(lambda root: node_if(resource(root, "search_box_input"),
            lambda field: field is not None and field.get("focused") == "true"
            and field.get("text", "").lower() == query.lower()))

    def named_icon(self, title, *, absent=()):
        def icon(root):
            if self.workspace_page(root) is None:
                return None
            return node_if(check_folder_titles(root, present=title, absent=absent), clickable)
        return self.wait_for(icon)

    def stable_folder(self, title, position, *, absent=()):
        icon = self.named_icon(title, absent=absent)
        assert_equal(bounds(icon), position, "Workspace folder slot changed")
        self.tap(icon)
        cells = self.wait_for(folder_cells)
        assert_equal(tuple(node.get("text") for node in cells), (BETA, ALPHA),
                     "Children no longer follow selection order")
        return cells[0]

    def replay(self):
        self.stage = "desktop-page"
        self.desktop_one()
        check_folder_titles(self.home_ui(), absent=(CREATED, RENAMED))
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
        self.wait_for(self.drawer_returned_home, blocked=True)
        self.drawer()
        self.tap(self.node("drawer_batch_action"))
        self.wait_for(lambda root: self.selection_leaf(root, ALPHA, "true"))
        self.tap(self.wait_for(lambda root: owned(root, lambda node:
            clickable(node) and node.get("text", "").lower() == "cancel")))
        self.node("desktop_create_folder")
        self.stage = "ordinary-search"
        self.filter_key("KEYCODE_A", "a")
        self.back_until_hidden("desktop_create_folder")
        workspace = self.wait_for(lambda root: root if self.workspace_page(root) is not None else None,
                                  blocked=True)
        self.stage = "empty-folder-confirm"
        check_folder_titles(workspace, absent=(CREATED, RENAMED, EMPTY_DRAFT))
        self.drawer()
        self.start_folder()
        for app in (ALPHA, BETA):
            self.wait_for(lambda root: self.selection_leaf(root, app, "false"))
        self.tap(self.node("desktop_folder_name"))
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("focused") == "true"))
        self.input("text", EMPTY_DRAFT)
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("text") == EMPTY_DRAFT))
        self.tap(self.node("drawer_batch_action"))
        self.wait_for(self.drawer_returned_home, blocked=True)
        check_folder_titles(self.home_ui(), absent=(CREATED, RENAMED, EMPTY_DRAFT))
        self.stage = "place-named-folder"
        self.drawer()
        self.start_folder()
        self.select_leaf(BETA)
        self.select_leaf(ALPHA)
        self.tap(self.node("desktop_folder_name"))
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("focused") == "true"))
        self.input("text", CREATED)
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("text") == CREATED))
        self.tap(self.node("drawer_batch_action"))
        slot = bounds(self.named_icon(CREATED, absent=(RENAMED,)))

        self.stage = "rename-existing-folder"
        self.stable_folder(CREATED, slot, absent=(RENAMED,))
        self.tap(self.node("folder_name"))
        self.wait_for(lambda root: node_if(resource(root, "folder_name"),
            lambda field: field is not None and field.get("focused") == "true"))
        self.input("text", RENAMED)
        self.wait_for(lambda root: node_if(resource(root, "folder_name"),
            lambda field: field is not None and field.get("text") == RENAMED))
        self.back_until_hidden("folder_content")
        assert_equal(bounds(self.named_icon(RENAMED, absent=(CREATED,))), slot,
                     "Rename moved the folder")

        self.stage = "child-launch"
        child = self.stable_folder(RENAMED, slot, absent=(CREATED,))
        warm_pid = launcher_pid(self.device)
        self.tap(child)
        self.poll_foreground(BETA_ACTIVITY)
        self.stage = "warm-home-return"
        self.return_home(warm_pid=warm_pid)
        child = self.stable_folder(RENAMED, slot, absent=(CREATED,))
        self.stage = "cold-home-return"
        self.tap(child)
        self.poll_foreground(BETA_ACTIVITY)
        self.require_foreground(BETA_ACTIVITY)
        stopped_pid = launcher_pid(self.device)
        # Ordinary background-app stop, not force-stop or data clear. Verify actual absence.
        self.device.shell("am", "kill", PACKAGE)
        for _ in range(8):
            if process_absent(self.device.shell("pidof " + PACKAGE + "; echo result=$?")):
                break
            self.device.pause()
        else:
            raise FixtureBoundaryError("Launcher background process did not exit")
        require(self.return_home() != stopped_pid, "Launcher did not reopen in a new process")
        # A true cold Home can choose the saved default (Companion). Return to the
        # exact same ordinal before checking the visible slot and child order.
        self.desktop_one()
        self.stable_folder(RENAMED, slot, absent=(CREATED,))
        self.key("KEYCODE_BACK")
        assert_equal(bounds(self.named_icon(RENAMED, absent=(CREATED,))), slot,
                     "Folder not retained on Home")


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
    print("PASS candidate desktop fixture: batch cancel/back/empty confirm, search, rename, child launch, warm/cold slot and order")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
