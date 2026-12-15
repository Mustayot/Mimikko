"""Host-only #173 desktop controls. No ADB subprocess or Android runtime."""
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase, main, mock
from xml.etree.ElementTree import fromstring

import ordinary_desktop_replay as replay


class Blocked(ValueError):
    pass


class Mismatch(AssertionError):
    pass


class Scenario:
    Blocked = Blocked
    Mismatch = Mismatch

    def __init__(self, snapshots):
        self.snapshots = iter(snapshots)
        self.events = []

    def desktop_one(self):
        self.events.append("desktop-1")

    def pages(self):
        self.events.append("pages")
        return next(self.snapshots)

    def add_page(self):
        self.events.append("add")

    def cold_via_fixture(self):
        self.events.append("cold")


class Controls(TestCase):
    def test_visible_complete_ordinal_proof(self):
        self.assertEqual(replay.visible_page_ordinals(["Companion", "Desktop 1", "Desktop 2"]), (1, 2))
        for rows in ([], ["Desktop 2"], ["Desktop 1", "Desktop 1"], ["Desktop 2", "Desktop 1"]):
            self.assertIsNone(replay.visible_page_ordinals(rows))
        with self.assertRaises(ValueError):
            replay.visible_page_ordinals(["Desktop 1", "ADD BLANK PAGE"])

    def test_empty_sample_skips_reported_cells(self):
        self.assertEqual(replay.blank_sample((0, 0, 300, 500), [(35, 50, 135, 470)]), (210, 150))
        self.assertIsNone(replay.blank_sample((0, 0, 300, 500), [(0, 0, 300, 500)]))
        self.assertIsNone(replay.blank_sample((0, 0, 159, 220), []))

    def test_overview_add_and_cold_prune_chain(self):
        model = Scenario([(1,), (1, 2), (1,)])
        replay.overview_add_and_prune(model)
        self.assertEqual(model.events, ["desktop-1", "pages", "add", "pages", "desktop-1", "cold",
                                        "pages", "desktop-1"])

    def test_different_baseline_cannot_pass(self):
        model = Scenario([(1, 2)])
        with self.assertRaises(Blocked):
            replay.overview_add_and_prune(model)
        self.assertNotIn("add", model.events)

    def test_never_added_cannot_be_reported_as_pruned(self):
        model = Scenario([(1,), (1,)])
        with self.assertRaises(Mismatch):
            replay.overview_add_and_prune(model)
        self.assertNotIn("cold", model.events)

    def test_observed_added_page_retained_is_mismatch(self):
        model = Scenario([(1,), (1, 2), (1, 2)])
        with self.assertRaises(Mismatch):
            replay.overview_add_and_prune(model)
        self.assertEqual(model.stage, "overview-empty-prune")

    def test_unapproved_product_revision_never_calls_other_gates(self):
        with mock.patch.object(replay.pins, "source_ok") as gate:
            with self.assertRaises(replay.pins.BoundaryError):
                replay.run(SimpleNamespace(commit="0" * 40, tree=replay.PRODUCT_TREE))
            gate.assert_not_called()

    def test_artifact_failure_never_imports_desktop(self):
        args = SimpleNamespace(commit=replay.PRODUCT_COMMIT, tree=replay.PRODUCT_TREE, checkout=Path("/synthetic"),
                               apk=Path("candidate.apk"), fixture_apk=Path("fixture.apk"),
                               apk_sha256="1" * 64, fixture_sha256="2" * 64, aapt2="fake")
        with (mock.patch.object(replay.pins, "source_ok"),
              mock.patch.object(replay.pins, "apk_ok", side_effect=replay.pins.BoundaryError),
              mock.patch.object(replay.sys, "path", list(replay.sys.path))):
            baseline = replay.sys.path.copy()
            with self.assertRaises(replay.pins.BoundaryError):
                replay.run(args)
            self.assertEqual(replay.sys.path, baseline)

    def test_menu_requires_unique_complete_owned_list(self):
        package = "org.mimikko.launcher"

        def fixture(xml):
            class Base:
                def label(self, *args, **kwargs):
                    return "apps"

                def input(self, *args, **kwargs):
                    pass

                def menu_row(self, value):
                    self.menu = value

                def key(self, value):
                    self.back = value

                def workspace_page(self, root):
                    return True

                def wait_for(self, predicate, *, blocked=False):
                    value = predicate(fromstring(xml))
                    if value is None:
                        raise Blocked
                    return value

            desktop = SimpleNamespace(DesktopJourney=Base, FixtureBoundaryError=Blocked,
                                      FixtureAssertion=Mismatch, PACKAGE=package,
                                      bounds=lambda item: (10, 10, 50, 50))
            return replay.make_overview(desktop)()

        def xml(scrollable, *labels):
            rows = "".join(f'<node package="{package}" text="{label}"/>' for label in labels)
            return (f'<hierarchy><node class="android.widget.ListView" package="{package}" '
                    f'scrollable="{scrollable}">{rows}</node></hierarchy>')

        good = fixture(xml("false", "Companion", "Desktop 1", "Desktop 2"))
        self.assertEqual(good.pages(), (1, 2))
        self.assertEqual((good.menu, good.back), ("Go to page", "KEYCODE_BACK"))
        with self.assertRaises(Blocked):
            fixture(xml("true", "Desktop 1")).pages()
        with self.assertRaises(Mismatch):
            fixture(xml("false", "Desktop 1", "Add blank page")).pages()

    def test_add_requires_centered_stable_action_then_nondefault_destination(self):
        package = "org.mimikko.launcher"
        trace = []
        workspace = fromstring('<node bounds="[0,0][1080,1720]"/>')

        def overview(center, state, selected="false"):
            return fromstring(f'<hierarchy><node resource-id="{package}:id/overview_home_screen" '
                              f'enabled="{state}" selected="{selected}"/>'
                              f'<node content-desc="Add blank page" enabled="true" clickable="true" '
                              f'package="{package}" bounds="[{center-100},400][{center+100},950]"/>'
                              '</hierarchy>')

        class Base:
            def __init__(self):
                self.device = SimpleNamespace(pause=lambda: None)
                self.roots = iter([fromstring("<hierarchy/>"), overview(940, "true"),
                                   overview(540, "false"), overview(540, "false"),
                                   overview(940, "true")])

            def home_ui(self):
                return next(self.roots)

            def workspace_page(self, root):
                return workspace

            def input(self, *event):
                trace.append(("input", event))

            def tap(self, action):
                trace.append(("add", action.get("bounds")))

            def key(self, value):
                trace.append(("key", value))

            def wait_for(self, check, *, blocked=False):
                result = check(overview(940, "true"))
                if result is None:
                    raise Blocked
                return result

        def bounds(node):
            return tuple(int(value) for value in replay.re.findall(r"\d+", node.get("bounds")))

        def resource(root, key):
            return next((n for n in root.iter("node") if n.get("resource-id") == package + ":id/" + key), None)

        desktop = SimpleNamespace(DesktopJourney=Base, FixtureBoundaryError=Blocked, FixtureAssertion=Mismatch,
                                  PACKAGE=package, bounds=bounds, resource=resource,
                                  clickable=lambda n: n.get("clickable") == "true")
        replay.make_overview(desktop)().add_page()
        self.assertEqual([category for category, _ in trace], ["input", "input", "add", "key"])
        self.assertEqual(trace[2], ("add", "[440,400][640,950]"))

    def test_foreground_failure_is_blocked_before_add(self):
        class Base:
            def home_ui(self):
                calls.append("foreground-check")
                raise Blocked

            def input(self, *args, **kwargs):
                calls.append("input")

        calls = []
        desktop = SimpleNamespace(DesktopJourney=Base, FixtureBoundaryError=Blocked, FixtureAssertion=Mismatch)
        with self.assertRaises(Blocked):
            replay.make_overview(desktop)().add_page()
        self.assertEqual(calls, ["foreground-check"])


if __name__ == "__main__":
    main()

