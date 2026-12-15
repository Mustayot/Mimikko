#!/usr/bin/env python3
"""Candidate-only P4 folder and P3 Overview Add/prune replay, after ordinary setup."""
from __future__ import annotations

from pathlib import Path
import re
import sys

import ordinary_replay_gate as pins


# Only the single qualified #173 app source is run. The test-only harness
# is checked out separately and never built into either APK.
PRODUCT_COMMIT = "f60029548b15ab76d47528de6c29a502c13d4796"
PRODUCT_TREE = "8d23e629cad77e2de257cc43d2c9765aa36aee16"
HOME = "org.mimikko.launcher/com.android.launcher3.Launcher"
TARGET = "org.mimikko.fixture/.Target"
ADD = "Add blank page"
DESKTOP = re.compile(r"Desktop ([1-9][0-9]*)")


def visible_page_ordinals(labels):
    """Return a complete contiguous visible ordinal list or no usable evidence."""
    if any(label.casefold() == ADD.casefold() for label in labels):
        raise ValueError("edit-only page in normal navigation")
    order = tuple(int(hit[1]) for label in labels if (hit := DESKTOP.fullmatch(label)))
    return order if order and order == tuple(range(1, len(order) + 1)) else None


def blank_sample(rect, occupied):
    x0, y0, x1, y1 = rect
    if x1 - x0 < 160 or y1 - y0 < 240:
        return None
    for y in (3, 5, 7):
        for x in (3, 5, 7):
            cx = x0 + (x1 - x0) * x // 10
            cy = y0 + (y1 - y0) * y // 10
            if not any(l - 24 <= cx <= r + 24 and t - 24 <= cy <= b + 24
                       for l, t, r, b in occupied):
                return cx, cy
    return None


def overview_add_and_prune(journey):
    journey.stage = "overview-baseline"
    journey.desktop_one()
    if journey.pages() != (1,):
        raise journey.Blocked("Overview replay requires exactly one occupied ordinary page")
    journey.stage = "overview-add"
    journey.add_page()
    journey.stage = "overview-navigation"
    if journey.pages() != (1, 2):
        raise journey.Mismatch("one added ordinary destination was not observed")
    # The existing P4 scenario left its folder on Desktop 1. Return there
    # before the cold reload so only the newly added empty page is eligible.
    journey.desktop_one()
    journey.stage = "overview-cold-return"
    journey.cold_via_fixture()
    journey.stage = "overview-empty-prune"
    if journey.pages() != (1,):
        raise journey.Mismatch("the observed new empty destination survived cold reload")
    journey.desktop_one()


def make_overview(desktop):
    class Overview(desktop.DesktopJourney):
        Blocked = desktop.FixtureBoundaryError
        Mismatch = desktop.FixtureAssertion

        def pages(self):
            apps = self.label("Apps list", description=True)
            l, t, r, b = desktop.bounds(apps)
            x, y = str((l + r) // 2), str((t + b) // 2)
            self.input("swipe", x, y, x, y, "700")
            self.menu_row("Go to page")

            def ordinals(root):
                lists = [n for n in root.iter("node") if n.get("package") == desktop.PACKAGE
                         and n.get("class") == "android.widget.ListView"]
                if len(lists) != 1 or lists[0].get("scrollable") != "false":
                    return None
                labels = [n.get("text", "") for n in lists[0].iter("node")
                          if n.get("package") == desktop.PACKAGE]
                try:
                    return visible_page_ordinals(labels)
                except ValueError:
                    raise self.Mismatch("edit-only page in normal navigation") from None

            result = self.wait_for(ordinals, blocked=True)
            self.key("KEYCODE_BACK")
            self.wait_for(self.workspace_page, blocked=True)
            return result

        def add_page(self):
            root = self.home_ui()
            workspace = self.workspace_page(root)
            if workspace is None:
                raise self.Blocked("ordinary workspace not confirmed")
            occupied = []
            for item in workspace.iter("node"):
                if item is workspace:
                    continue
                if (item.get("clickable") == "true" or item.get("long-clickable") == "true"
                        or (len(item) == 0 and (item.get("text") or item.get("content-desc")))):
                    occupied.append(desktop.bounds(item))
            left, top, right, bottom = desktop.bounds(workspace)
            point = blank_sample((left, top, right, bottom), occupied)
            if point is None:
                raise self.Blocked("no blank workspace cell evidenced")
            x, y = map(str, point)
            self.input("swipe", x, y, x, y, "700")
            self.wait_for(lambda root: desktop.resource(root, "overview_home_screen"), blocked=True)
            current = None
            for _ in range(5):
                root = self.home_ui()
                home_button = desktop.resource(root, "overview_home_screen")
                if home_button is None:
                    raise self.Blocked("Overview lost before Add")
                actions = [n for n in root.iter("node") if n.get("package") == desktop.PACKAGE
                           and n.get("content-desc") == ADD and desktop.clickable(n)]
                if len(actions) > 1:
                    raise self.Blocked("ambiguous Add page action")
                if actions and home_button.get("enabled") == "false":
                    action_rect = desktop.bounds(actions[0])
                    a, _, b, _ = action_rect
                    centered = abs((a + b) - (left + right)) * 4 <= right - left
                    if centered:
                        if current == action_rect:
                            self.tap(actions[0])

                            def ordinary_selected(root):
                                control = desktop.resource(root, "overview_home_screen")
                                return control if control is not None and control.get("enabled") == "true" else None

                            selected = self.wait_for(ordinary_selected)
                            if selected.get("selected") != "false":
                                raise self.Blocked("new ordinary page is not proven non-default")
                            self.key("KEYCODE_BACK")
                            self.wait_for(self.workspace_page, blocked=True)
                            return
                        current = action_rect
                        self.device.pause()
                        continue
                current = None
                # API 28, known English LTR replay profile, swipe toward trailing page.
                self.input("swipe", "830", "780", "240", "780", "350")
                self.device.pause()
            raise self.Blocked("Overview Add action not visible")

        def cold_via_fixture(self):
            self.drawer()
            self.tap(self.label("Offline fixture"))
            self.poll_foreground(TARGET)
            self.require_foreground(TARGET)
            old = desktop.launcher_pid(self.device)
            self.device.shell("am", "kill", desktop.PACKAGE)
            for _ in range(8):
                if desktop.process_absent(self.device.shell("pidof " + desktop.PACKAGE + "; echo result=$?")):
                    break
                self.device.pause()
            else:
                raise self.Blocked("launcher did not exit in fixture foreground")
            desktop.check_home(self.device)
            self.key("KEYCODE_HOME", expected=TARGET)
            self.poll_foreground(HOME)
            if desktop.launcher_pid(self.device) == old:
                raise self.Blocked("cold launcher replacement not established")
            def ready(root):
                skip = self.offline_button(root)
                return skip if skip is not None else self.workspace_page(root)

            node = self.wait_for(ready, blocked=True)
            if node.get("resource-id") != desktop.PACKAGE + ":id/workspace":
                self.tap(node)
            self.wait_for(self.workspace_page, blocked=True)

    return Overview


def run(args):
    # All source, package, hash and packaging checks come before the first
    # desktop module import or device operation. A tests-only head is not a
    # substitute for the actual app checkout.
    if args.commit != PRODUCT_COMMIT or args.tree != PRODUCT_TREE:
        raise pins.BoundaryError("this prototype qualifies only the exact #173 checkout")
    pins.source_ok(args.checkout.resolve(), args.commit, args.tree)
    if args.apk.resolve() == args.fixture_apk.resolve():
        raise pins.BoundaryError("APK files must be separate")
    pins.apk_ok(args.apk, args.apk_sha256, pins.PRODUCT, args.aapt2)
    pins.apk_ok(args.fixture_apk, args.fixture_sha256, pins.FIXTURE, args.aapt2)
    sys.path.insert(0, str(args.checkout.resolve() / "tools/verification"))
    import desktop_fixture as desktop

    print("Build checkout", args.commit, args.tree, flush=True)
    device = desktop.preflight(args.serial, args.apk, args.fixture_apk)
    if (pins.digest(args.apk), pins.digest(args.fixture_apk)) != (args.apk_sha256, args.fixture_sha256):
        raise pins.BoundaryError("artifact changed during installed-identity check")
    print("Verified installed SHA-256", args.apk_sha256, args.fixture_sha256, flush=True)
    p4 = desktop.DesktopJourney(device)
    p3 = make_overview(desktop)(device)
    for feature, replay in (("P4 folder", p4.replay), ("P3 Overview Add/prune", lambda: overview_add_and_prune(p3))):
        try:
            replay()
        except desktop.FixtureAssertion:
            print("FAIL", feature, "at", p4.stage if feature.startswith("P4") else p3.stage)
            return 1
        except Exception:
            print("BLOCKED", feature, "at", p4.stage if feature.startswith("P4") else p3.stage)
            return 2
        print("PASS", feature, flush=True)
    print("NOT_RUN P4 direct Add/work-profile; P3 filled-page retention; P9; P7; paired official 2.7.6")
    return 0


def main(argv=None):
    parser = pins.parser()
    parser.add_argument("--serial", required=True)
    args = parser.parse_args(argv)
    try:
        return run(args)
    except Exception:
        print("BLOCKED candidate-only desktop qualification at source, APK or device preflight", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())

