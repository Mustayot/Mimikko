"""Candidate-only P3/P4 folder journey on the verified disposable offline replay profile.

No install, role change, consent, login, database reads or resets. The optional
Classic entry explicitly turns down the local candidate reader. See tests/device/README.md.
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
CREATED, RENAMED = "OfflineFolder", "OfflineRenamed"
WELCOME_TITLE, WELCOME_NEXT = "first_run_welcome_title", "first_run_welcome_next"
OFFLINE_EXIT, TERMS_BROWSER = "first_run_offline_exit", "guide_terms_browser"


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


def resolved_home(device):
    output = device.shell(
        "cmd", "package", "resolve-activity", "--brief", "--user", "0",
        "-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME")
    target = output.splitlines()[-1] if output else ""
    require(re.fullmatch(r"[A-Za-z0-9_.]+/[A-Za-z0-9_.$]+", target) is not None,
            "The fallback Home is not uniquely resolved")
    return component(target)


def check_home(device):
    require(resolved_home(device) == HOME, "Set the candidate as Home manually on the disposable profile")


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


def preflight(serial, apk, fixture, *, allow_visible_classic=False):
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
    if not allow_visible_classic:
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


def native_control(root, key, widget, *, description=None, caption=None):
    node = resource(root, key)
    if (not clickable(node) or node.get("class") != widget
            or (description is not None and node.get("content-desc") != description)
            or (caption is not None and node.get("text") != caption)):
        return None
    bounds(node)
    return node


def classic_welcome(root):
    title = resource(root, WELCOME_TITLE)
    return (title is not None and title.get("class") == "android.widget.FrameLayout"
            and resource(root, TERMS_BROWSER) is None and resource(root, "guide_agree") is None
            and resource(root, "guide_disagree") is None)


def classic_welcome_next(root):
    if classic_welcome(root) and resource(root, OFFLINE_EXIT) is None:
        return native_control(root, WELCOME_NEXT, "android.widget.FrameLayout")
    return None


def classic_refusal_exit(root):
    if classic_welcome(root) and native_control(root, WELCOME_NEXT, "android.widget.FrameLayout") is not None:
        return native_control(root, OFFLINE_EXIT, "android.widget.Button", caption="Use Home without agreeing")
    return None


def classic_disagree(root):
    reader = resource(root, TERMS_BROWSER)
    if (reader is None or reader.get("class") != "android.webkit.WebView"
            or any(resource(root, key) is not None for key in (WELCOME_TITLE, WELCOME_NEXT, OFFLINE_EXIT))):
        return None
    bounds(reader)
    disagree = native_control(root, "guide_disagree", "android.widget.Button", description="Disagree")
    agree = native_control(root, "guide_agree", "android.widget.Button", description="Agree")
    if disagree is None or agree is None:
        return None
    # On this fixed English LTR profile the button at left is the refusal. Reject
    # swapped, overlapping or vertically disjoint geometry rather than guessing.
    x1, y1, x2, y2 = bounds(disagree)
    a1, b1, _, b2 = bounds(agree)
    return disagree if x1 < x2 <= a1 and max(y1, b1) < min(y2, b2) else None


def contains(outer, inner):
    return (outer[0] <= inner[0] < inner[2] <= outer[2]
            and outer[1] <= inner[1] < inner[3] <= outer[3])


def classic_rail_letter(root):
    listing = resource(root, "apps_list_view")
    rail = resource(root, "drawer_section_rail")
    header = resource(root, "search_container_all_apps")
    if any(node is None for node in (listing, rail, header)):
        return None
    list_box, rail_box, header_box = map(bounds, (listing, rail, header))
    # Exact API28 LTR profile: the strip is inside the list, on its physical right,
    # bounded below the header and centered within the inset-adjusted content.
    # This observes the overlay shape, not measured font size or pixel equivalence.
    list_height = list_box[3] - list_box[1]
    rail_height = rail_box[3] - rail_box[1]
    if (not contains(list_box, rail_box) or rail_box[2] != list_box[2]
            or rail_box[1] < header_box[3] or rail_height * 2 >= list_height
            or abs(rail_box[1] + rail_box[3] - list_box[1] - list_box[3]) * 4 > list_height):
        return None
    letter = owned(rail, lambda node: node is not rail and clickable(node)
                   and node.get("text") == "A" and node.get("content-desc") == "Jump to A")
    return letter if letter is not None and contains(rail_box, bounds(letter)) else None


def classic_remaining(root):
    def parse(node):
        value = node.get("text", "")
        match = re.fullmatch(r"(0|[1-9][0-9]*) (spaces?) left", value)
        if match is None:
            return None
        number, noun = match.groups()
        return int(number) if (number == "1") == (noun == "space") else None

    count = owned(root, lambda node: parse(node) is not None)
    return parse(count) if count is not None else None


def classic_workspace_slot(root, label):
    workspace = DesktopJourney.workspace_page(root)
    if workspace is None:
        return None
    item = text(workspace, label, clickable_only=True)
    if item is None:
        return None
    box = bounds(item)
    # An edge glimpse of the neighboring home page is not placed on this page.
    if box[2] - box[0] < 32 or box[3] - box[1] < 32 or not contains(bounds(workspace), box):
        return None
    return box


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

    def checked_leaf(self, title, checked):
        def leaf(root):
            row = text(root, title, clickable_only=True)
            return node_if(row, lambda node: node is not None and node.get("checkable") == "true"
                           and node.get("checked") == checked)
        return self.wait_for(leaf)

    def select_leaf(self, title):
        self.tap(self.checked_leaf(title, "false"))
        self.checked_leaf(title, "true")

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

    def classic_workspace(self, root):
        if (self.workspace_page(root) is not None
                and all(resource(root, key) is None for key in (
                    WELCOME_TITLE, WELCOME_NEXT, TERMS_BROWSER, OFFLINE_EXIT, "drawer_batch_action"))
                and text(root, "Apps list", description=True, clickable_only=True) is not None):
            return root
        return None

    def open_classic_add(self):
        button = self.node("drawer_batch_action")
        assert_equal(button.get("content-desc"), "Add apps", "Expected ordinary Add action")
        self.tap(button)
        return self.wait_for(classic_remaining)

    def enter_classic_offline(self):
        self.stage = "classic-refusal-fallback"
        fallback = resolved_home(self.device)
        require(fallback != HOME, "Start with the unrelated fallback launcher, not the candidate Home role")
        self.require_foreground(fallback)
        self.device.act(PACKAGE, ["icon"])
        self.poll_foreground(HOME)
        self.stage = "classic-refusal-before"
        self.tap(self.wait_for(classic_welcome_next, blocked=True))
        self.wait_for(classic_disagree, blocked=True)
        self.stage = "classic-refusal-back-control"
        self.key("KEYCODE_BACK")
        # Initial Back is not a refusal; the only enabled selector here requires
        # the original Welcome frame and the absence of the offline-exit button.
        self.tap(self.wait_for(classic_welcome_next))
        self.stage = "classic-refusal-explicit"
        self.tap(self.wait_for(classic_disagree, blocked=True))
        self.tap(self.wait_for(classic_refusal_exit))
        self.stage = "classic-refusal-workspace"
        self.wait_for(self.classic_workspace, blocked=True)
        assert_equal(resolved_home(self.device), fallback, "Decline changed the Android Home handler")
        return fallback

    def replay_classic(self):
        self.stage = "classic-ordinary-home"
        self.wait_for(self.classic_workspace, blocked=True)
        self.desktop_one()
        root = self.wait_for(self.classic_workspace, blocked=True)
        for label in (ALPHA, BETA):
            require(text(root, label) is None, "Fixture app already visible on Home")
        self.drawer()
        self.stage = "classic-drawer-rail"
        self.tap(self.wait_for(classic_rail_letter))
        self.label(ALPHA)

        self.stage = "classic-empty-capacity"
        capacity = self.open_classic_add()
        require(capacity >= 2, "Use a disposable page with at least two free cells")
        assert_equal(self.node("drawer_batch_action", active=False).get("enabled"), "false",
                     "An empty Add can confirm")
        self.key("KEYCODE_BACK")
        self.wait_for(self.classic_workspace)

        self.stage = "classic-folder-back"
        self.drawer()
        self.tap(self.wait_for(classic_rail_letter))
        self.start_folder()
        self.select_leaf(ALPHA)
        self.checked_leaf(BETA, "false")
        self.key("KEYCODE_BACK")
        root = self.wait_for(self.classic_workspace)
        assert_equal(text(root, ALPHA), None, "Back unexpectedly placed the checked app")

        self.stage = "classic-carry-to-add"
        self.drawer()
        self.tap(self.wait_for(classic_rail_letter))
        assert_equal(self.open_classic_add(), capacity - 1, "Carried Add count is wrong")
        self.checked_leaf(ALPHA, "true")
        self.checked_leaf(BETA, "false")
        self.tap(self.node("drawer_batch_action"))

        self.stage = "classic-one-workspace-slot"
        root = self.wait_for(self.classic_workspace)
        slot = self.wait_for(lambda root: classic_workspace_slot(root, ALPHA)
                             if self.classic_workspace(root) is not None else None)
        assert_equal(text(root, BETA), None, "Unselected fixture app appeared on Home")

        self.stage = "classic-carry-consumed"
        self.drawer()
        self.tap(self.wait_for(classic_rail_letter))
        assert_equal(self.open_classic_add(), capacity - 1, "Capacity did not reflect one placement")
        self.checked_leaf(ALPHA, "false")
        self.checked_leaf(BETA, "false")
        assert_equal(self.node("drawer_batch_action", active=False).get("enabled"), "false",
                     "Consumed selection remained confirmable")
        self.key("KEYCODE_BACK")
        root = self.wait_for(self.classic_workspace)
        assert_equal(classic_workspace_slot(root, ALPHA), slot, "Placed shortcut moved")
        assert_equal(text(root, BETA), None, "Unselected fixture app appeared on Home")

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
        self.node("desktop_create_folder")
        self.stage = "ordinary-search"
        self.filter_key("KEYCODE_A", "a")
        self.back_until_hidden("desktop_create_folder")
        workspace = self.wait_for(lambda root: root if self.workspace_page(root) is not None else None,
                                  blocked=True)
        self.stage = "place-named-folder"
        check_folder_titles(workspace, absent=(CREATED, RENAMED))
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
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--verify-only", action="store_true")
    mode.add_argument("--classic-placement", action="store_true",
                      help="probe overlay and placement carry on a local Classic build")
    parser.add_argument("--from-clean-welcome", action="store_true",
                        help="explicitly refuse the local candidate reader before Classic placement")
    args = parser.parse_args()
    if args.from_clean_welcome and not args.classic_placement:
        parser.error("--from-clean-welcome requires --classic-placement")
    stage = "isolate-and-verify"
    journey = None
    try:
        device = preflight(args.serial, args.apk, args.fixture_apk,
                           allow_visible_classic=args.classic_placement)
        if args.verify_only:
            return 0
        journey = DesktopJourney(device)
        if args.classic_placement:
            fallback = journey.enter_classic_offline() if args.from_clean_welcome else None
            journey.replay_classic()
            if fallback is not None:
                journey.stage = "classic-refusal-fallback-after-placement"
                assert_equal(resolved_home(device), fallback, "Placement changed the Android Home handler")
        else:
            journey.replay()
    except FixtureAssertion:
        print("FAIL candidate desktop fixture at " + journey.stage, file=sys.stderr)
        return 1
    except Exception:
        print("BLOCKED candidate desktop fixture at " + (journey.stage if journey else stage),
              file=sys.stderr)
        return 2
    if args.classic_placement:
        if args.from_clean_welcome:
            print("PASS candidate-only refusal: Back stays on Guide; Disagree opens offline Home without a role change")
        print("PASS candidate-only Classic desktop fixture: rail, folder Back, carried Add, one slot, consumption")
    else:
        print("PASS candidate desktop fixture: batch cancel/back, search, rename, child launch, warm/cold slot and order")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
