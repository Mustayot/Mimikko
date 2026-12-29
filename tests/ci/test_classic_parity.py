"""Host-only negative controls. No device evidence or connections."""

from contextlib import redirect_stdout
import copy
from io import StringIO
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
from xml.etree import ElementTree as ET

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import classic_parity as parity


class Policy(unittest.TestCase):
    def test_plan(self):
        raw = (parity.ci.ROOT / parity.PLAN).read_bytes()
        plan = parity.load_plan(raw)
        if os.environ.get("GITHUB_EVENT_NAME") == "pull_request":
            parent = subprocess.check_output(["git", "rev-parse", "HEAD^1"], text=True).strip()
            event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_bytes())
            # A concurrent merge can advance main between webhook and merge creation.
            head = subprocess.check_output(["git", "rev-parse", "HEAD^2"], text=True).strip()
            self.assertEqual(head, event["pull_request"]["head"]["sha"])
            if subprocess.check_output(["git", "ls-tree", parent, "--", parity.PLAN]):
                old = subprocess.check_output(["git", "show", parent + ":" + parity.PLAN])
                parity.unchanged(parity.load_plan(old), plan)
        if plan["reference"] is None:
            print("Fixed trace absent. Classic replay compares against fresh L1.")

    def test_individual_control_survives_a_different_screen(self):
        button = ["app", ["Button", "Save", "", "bounds", "true", "true"], []]
        changed = copy.deepcopy(button)
        changed[1][4] = "false"
        self.assertTrue(parity.lost_controls(button, button, changed))
        self.assertFalse(parity.lost_controls(button, changed, button))

    def test_pixel_loss_on_partially_matching_screens(self):
        from PIL import Image

        before = Image.new("L", (128, 256))
        before.putpixel((0, 64), 255)
        after = before.copy()
        after.putpixel((100, 64), 255)
        self.assertEqual(parity.lost_regions(before, after), 1)
        self.assertEqual(parity.lost_regions(after, before), 0)

    def test_existing_difference_does_not_authorize_a_third_result(self):
        from PIL import Image

        old = Image.new("RGB", (64, 256))
        original = old.copy()
        original.putpixel((1, 100), (8, 9, 10))
        other = old.copy()
        other.putpixel((1, 100), (4, 5, 6))
        states = [["app", label] for label in ("original", "old", "old")]
        self.assertIsNone(parity.unexplained_change(states, [original, old, old]))
        self.assertIsNone(parity.unexplained_change(states, [original, old, original]))
        self.assertTrue(parity.unexplained_change(states, [original, old, other]))
        states[2] = ["app", "other"]
        self.assertTrue(parity.unexplained_change(states, [original, old, old]))

    def test_no_shell_or_out_of_bounds_input(self):
        for step in (["shell"], ["tap", -1, 4], ["tap", True, 4], ["swipe", 0, 0, 1, 1, 3001]):
            with self.assertRaises(ValueError):
                parity.load_plan(json.dumps(dict(version=1, steps=[["icon"], step], reference=None)))
        with self.assertRaises(ValueError):
            parity.Emulator("physical")

    def test_reject_substitution(self):
        with self.assertRaises(ValueError):
            parity.unchanged({"steps": [], "reference": "locked"}, {"steps": [], "reference": None})
        with self.assertRaises(ValueError):
            parity.unchanged({"steps": [["icon"]]}, {"steps": []})
        with self.assertRaises(ValueError):
            parity.projection(b"<hierarchy/>", "candidate", "icon")

    def test_check_installed_bytes(self):
        device = parity.Emulator("emulator-5554")
        package = parity.PACKAGES["l1"]
        with patch.object(device, "shell", side_effect=["package:" + package,
                                                      "package:/data/app/demo/base.apk"]), \
                patch.object(device, "run", return_value=b"substitute"), self.assertRaises(ValueError):
            device.installed("l1", parity.L1)

    def test_action_mapping(self):
        device = parity.Emulator("emulator-5554")
        with patch.object(device, "shell", return_value="Status: ok") as shell:
            for step in (["cold"], ["back"], ["tap", 2, 3], ["swipe", 1, 2, 3, 4, 500]):
                device.act("demo", step)
            self.assertEqual(shell.call_args_list[0].args, ("am", "force-stop", "demo"))
            self.assertIn("android.intent.category.LAUNCHER", shell.call_args_list[1].args)
            self.assertEqual(shell.call_args_list[1].args[-2:], ("-n", "demo/.SetupActivity"))
            self.assertEqual(shell.call_args_list[2].args, ("input", "keyevent", "KEYCODE_BACK"))
            self.assertEqual(shell.call_args_list[3].args, ("input", "tap", "2", "3"))
            self.assertEqual(shell.call_args_list[4].args, ("input", "swipe", "1", "2", "3", "4", "500"))


class Synthetic:
    def __init__(self, changed):
        self.changed = changed
        self.actions = []

    def profile(self):
        return "1" * 64

    def installed(self, track, expected):
        self.track = track

    def act(self, package, step):
        self.actions.append(step)

    def cold_hierarchy(self, deadline):
        return synthetic_cold_hierarchy(self.track, ready=True)

    def snapshot(self, directory, index):
        from PIL import Image

        image = Image.new("RGB", parity.SIZE)
        if self.changed and index == 0:
            image.putpixel((1, 2), (0, 0, 1))
        image.save(directory / f"{index}.png")
        enabled = "false" if self.changed and index == 1 else "true"
        package = parity.PACKAGES[self.track]
        xml = (f'<hierarchy rotation="0"><node package="{package}" class="Button" '
               f'text="fixture" enabled="{enabled}" bounds="[0,0][1,1]"/></hierarchy>')
        (directory / f"{index}.xml").write_text(xml, encoding="utf-8")



def synthetic_cold_hierarchy(track, ready, *, owner=None):
    package = owner if owner is not None else parity.PACKAGES[track]
    text = "readiness probe only" if ready else ""
    return (f'<hierarchy rotation="0"><node package="{package}" class="View" '
            f'text="{text}" bounds="[0,0][4,4]"/></hierarchy>').encode("utf-8")


# Synthetic markers, not Android observations or copied UI dumps.
def stage_hierarchy(track, nodes, *, owner=None):
    package = parity.PACKAGES[track]
    tree = ET.Element("hierarchy", rotation="0")
    window = ET.SubElement(tree, "node", package=owner or package, bounds="[0,0][4,4]",
                           **{"class": "android.widget.FrameLayout"})
    def add(parent, spec):
        name, kind, *children = spec
        node = ET.SubElement(parent, "node", package=package, bounds="[0,0][4,4]",
                             **{"resource-id": package + ":id/" + name, "class": kind,
                                "clickable": "true"})
        for child in children:
            add(node, child)
    for spec in nodes:
        add(window, spec)
    return tree


class StageEvidence(unittest.TestCase):
    PAGER = "android.support.v4.view.ViewPager"
    BUTTON = "android.widget.Button"
    TEXT = "android.widget.TextView"
    IMAGE = "android.widget.ImageView"
    FRAME = "android.widget.FrameLayout"
    COLUMN = "android.widget.LinearLayout"

    @patch.object(parity, "SIZE", (4, 4))
    def test_only_unambiguous_source_markers_name_a_surface(self):
        samples = (
            ("l1", [("aej", self.PAGER, ("sm", self.IMAGE))], "WELCOME"),
            ("l1", [("aej", self.PAGER)], "GUIDE"),
            ("l1", [("ne", self.PAGER), ("vj", self.COLUMN)], "PREPARATION"),
            ("candidate", [("first_run_welcome_title", self.FRAME),
                           ("first_run_welcome_next", self.FRAME)], "WELCOME"),
            ("candidate", [("first_run_welcome_title", self.TEXT),
                           ("first_run_welcome_next", self.FRAME)], "UNKNOWN"),
            ("candidate", [("first_run_welcome_title", self.FRAME)], "UNKNOWN"),
            ("candidate", [("first_run_offline_exit", self.BUTTON),
                           ("first_run_welcome_title", self.TEXT)], "WELCOME"),
            ("candidate", [("first_run_offline_exit", self.BUTTON),
                           ("preparation_retry", self.BUTTON)], "PREPARATION"),
            ("candidate", [("home_status", self.TEXT), ("home_action", self.BUTTON),
                           ("home_settings", self.BUTTON)], "SETUP"),
            ("candidate", [("launcher", "android.widget.FrameLayout",
                            ("workspace", "com.android.launcher3.Workspace"))], "WORKSPACE"),
            ("l1", [("sm", self.IMAGE), ("aej", self.PAGER)], "UNKNOWN"),
            ("l1", [("ne", self.PAGER)], "UNKNOWN"),
            ("l1", [("aej", self.PAGER), ("ne", self.PAGER), ("vj", self.COLUMN)], "UNKNOWN"),
            ("candidate", [("first_run_offline_exit", self.BUTTON)], "UNKNOWN"),
            ("candidate", [("first_run_welcome_title", self.TEXT)], "UNKNOWN"),
            ("candidate", [("first_run_offline_exit", self.BUTTON),
                           ("first_run_welcome_title", self.TEXT),
                           ("preparation_retry", self.BUTTON)], "UNKNOWN"),
            ("candidate", [("first_run_offline_exit", self.BUTTON),
                           ("preparation_enter", self.BUTTON), ("preparation_retry", self.BUTTON)], "UNKNOWN"),
            ("candidate", [("first_run_offline_exit", self.BUTTON),
                           ("first_run_welcome_title", "android.widget.EditText")], "UNKNOWN"),
            ("candidate", [("first_run_offline_exit", self.BUTTON),
                           ("first_run_welcome_title", self.TEXT),
                           ("first_run_welcome_title", self.TEXT)], "UNKNOWN"),
        )
        for track, nodes, expected in samples:
            with self.subTest(track=track, expected=expected, nodes=nodes):
                self.assertEqual(parity.observed_stage(stage_hierarchy(track, nodes)[0], track),
                                 expected)

    @patch.object(parity, "SIZE", (4, 4))
    def test_wrong_owner_bounds_or_user_text_cannot_create_a_marker(self):
        track = "candidate"
        markers = [("first_run_offline_exit", self.BUTTON), ("first_run_welcome_title", self.TEXT)]
        tree = stage_hierarchy(track, markers, owner="private.external")
        self.assertEqual(parity.observed_stage(tree[0], track), "EXTERNAL")
        window = stage_hierarchy(track, markers)[0]
        window[1].set("package", "private.widget")
        self.assertEqual(parity.observed_stage(window, track), "UNKNOWN")
        window = stage_hierarchy(track, markers)[0]
        window.attrib.pop("package")
        self.assertEqual(parity.observed_stage(window, track), "UNKNOWN")
        window = stage_hierarchy(track, markers)[0]
        window[1].set("bounds", "[4,4][4,4]")
        self.assertEqual(parity.observed_stage(window, track), "UNKNOWN")
        window = stage_hierarchy(track, markers)[0]
        window[0].set("resource-id", "")
        window[1].set("resource-id", "")
        window[0].set("text", "Use Home without the assistant")
        window[1].set("text", "Mimikko Home")
        window[1].set("content-desc", parity.PACKAGES[track] + ":id/first_run_welcome_title")
        self.assertEqual(parity.observed_stage(window, track), "UNKNOWN")

    @patch.object(parity, "SIZE", (4, 4))
    @patch.object(parity.time, "sleep")
    def test_existing_four_samples_publish_only_fixed_labels_without_changing_gate(self, sleep):
        steps = [["icon"], ["back"], ["icon"], ["cold"]]
        plan = dict(steps=steps, reference=None)
        with TemporaryDirectory() as temp:
            root = Path(temp)
            apk = root / "synthetic.apk"
            apk.write_bytes(b"synthetic")
            for track, directory, known in (("l1", "official", True),
                                              ("candidate", "base", True),
                                              ("candidate", "candidate", False)):
                device = Synthetic(False)
                old_snapshot = device.snapshot
                if track == "l1":
                    markers = [("aej", self.PAGER, ("sm", self.IMAGE))]
                else:
                    markers = [("first_run_offline_exit", self.BUTTON),
                               ("first_run_welcome_title", self.TEXT)]

                def snapshot(out, index):
                    old_snapshot(out, index)
                    tree = stage_hierarchy(track, markers)
                    for node in tree.iter("node"):
                        node.set("text", "PRIVATE_SYNTHETIC_INPUT")
                        node.set("content-desc", "PRIVATE_SYNTHETIC_DESCRIPTION")
                        if not known:
                            node.set("resource-id", "PRIVATE_SYNTHETIC_ID")
                    (out / f"{index}.xml").write_bytes(ET.tostring(tree))
                with patch.object(device, "snapshot", snapshot), redirect_stdout(StringIO()):
                    self.assertEqual(parity.capture(device, track, apk if track == "candidate" else None,
                                                    root / directory, plan), 0)
                self.assertEqual(device.actions, steps)
            self.assertEqual((root / "base/record.json").read_bytes(),
                             (root / "candidate/record.json").read_bytes())
            with redirect_stdout(StringIO()) as report:
                self.assertEqual(parity.gate(root, plan), 0)
            result = report.getvalue()
            lines = [line for line in result.splitlines() if " stages " in line]
            self.assertEqual(lines, [f"Step {i} stages official=WELCOME base=WELCOME candidate=UNKNOWN"
                                     for i in range(4)])
            self.assertNotIn("PRIVATE_SYNTHETIC", result)
            self.assertIn("0 new", result)

class ColdReadiness(unittest.TestCase):
    class Device(Synthetic):
        def __init__(self, probes, *, changed=False):
            super().__init__(False)
            self.cold_changed = changed
            self.probes = iter(probes)
            self.events = []
            self.deadlines = []
            self.ready = False
            self.clock = 0.0

        def sleep(self, seconds):
            self.clock += seconds

        def cold_hierarchy(self, deadline):
            self.deadlines.append(deadline)
            self.events.append("preflight")
            self.clock += 1
            ready, owner = next(self.probes)
            if isinstance(ready, Exception):
                raise ready
            if ready == "invalid":
                return b"<hierarchy"
            if ready == "incomplete":
                return synthetic_cold_hierarchy(self.track, False).replace(b' class="View"', b'')
            self.ready = bool(ready) and owner is None
            return synthetic_cold_hierarchy(self.track, ready, owner=owner)

        def snapshot(self, directory, index):
            self.events.append(f"capture {index}")
            if index == 1 and not self.ready:
                raise AssertionError("checkpoint captured before cold readiness")
            super().snapshot(directory, index)
            if index == 1 and self.cold_changed:
                from PIL import Image

                image = Image.new("RGB", parity.SIZE)
                image.putpixel((1, 2), (0, 0, 1))
                image.save(directory / f"{index}.png")
                xml = directory / f"{index}.xml"
                xml.write_bytes(xml.read_bytes().replace(b'enabled="true"', b'enabled="false"'))

    def capture(self, device, track, out, plan, apk=None):
        with patch.object(parity.time, "monotonic", side_effect=lambda: device.clock), \
                patch.object(parity.time, "sleep", side_effect=device.sleep), redirect_stdout(StringIO()):
            return parity.capture(device, track, apk, out, plan)

    @patch.object(parity, "SIZE", (4, 4))
    def test_delayed_ready_captures_once_and_keeps_real_cold_differences(self):
        plan = dict(steps=[["icon"], ["cold"]], reference=None)
        with TemporaryDirectory() as temp:
            root = Path(temp)
            apk = root / "fixture.apk"
            apk.write_bytes(b"synthetic")
            for track, directory, changed in (("l1", "official", False), ("candidate", "base", False),
                                                ("candidate", "candidate", True)):
                with self.subTest(directory=directory):
                    device = self.Device([(False, None), (True, None)], changed=changed)
                    out = root / directory
                    self.assertEqual(self.capture(device, track, out, plan, apk if track == "candidate" else None), 0)
                    self.assertEqual(device.events, ["capture 0", "preflight", "preflight", "capture 1"])
                    self.assertEqual(device.actions, plan["steps"])
                    self.assertEqual(device.deadlines, [11.0, 11.0])
                    self.assertEqual({p.name for p in out.iterdir()},
                                     {"0.png", "0.xml", "1.png", "1.xml", "record.json"})
                    self.assertNotIn(b"readiness probe only", (out / "1.xml").read_bytes())
            official = json.loads((root / "official/record.json").read_bytes())
            candidate = json.loads((root / "candidate/record.json").read_bytes())
            self.assertEqual(parity.compare_records(official, candidate, plan["steps"]),
                             [(1, "pixels"), (1, "ui")])
            with redirect_stdout(StringIO()) as log:
                self.assertEqual(parity.gate(root, plan), 1)
            self.assertIn("REGRESSION step 1 ui", log.getvalue())
            self.assertIn("REGRESSION step 1 pixels", log.getvalue())

    @patch.object(parity, "SIZE", (4, 4))
    @patch.object(parity, "COLD_READY_MS", 2500)
    def test_never_ready_cannot_publish_a_checkpoint(self):
        plan = dict(steps=[["icon"], ["cold"]], reference=None)
        for track in ("l1", "candidate"):
            with self.subTest(track=track), TemporaryDirectory() as temp:
                root = Path(temp)
                apk = root / "fixture.apk"
                apk.write_bytes(b"synthetic")
                device = self.Device([(False, None)] * 5 + [(True, None)])
                out = root / "track"
                with self.assertRaisesRegex(ValueError, "^Cold readiness timed out$"):
                    self.capture(device, track, out, plan, apk if track == "candidate" else None)
                self.assertEqual(device.events, ["capture 0", "preflight", "preflight"])
                self.assertEqual(device.actions, plan["steps"])
                self.assertFalse((out / "1.xml").exists())
                self.assertFalse((out / "record.json").exists())

    @patch.object(parity, "SIZE", (4, 4))
    @patch.object(parity, "COLD_READY_MS", 1000)
    def test_controls_arriving_at_the_deadline_do_not_enter_the_record(self):
        with TemporaryDirectory() as temp:
            device = self.Device([(True, None)])
            out = Path(temp) / "track"
            plan = dict(steps=[["icon"], ["cold"]], reference=None)
            with self.assertRaisesRegex(ValueError, "^Cold readiness timed out$"):
                self.capture(device, "l1", out, plan)
            self.assertEqual(device.events, ["capture 0", "preflight"])
            self.assertFalse((out / "1.xml").exists())
            self.assertFalse((out / "record.json").exists())

    @patch.object(parity, "SIZE", (4, 4))
    def test_wrong_owner_incomplete_xml_and_transport_are_not_polled(self):
        plan = dict(steps=[["icon"], ["cold"]], reference=None)
        samples = ((True, "android", ValueError, "Unexpected cold readiness foreground"),
                   (True, "private.fixture", ValueError, "Unexpected cold readiness foreground"),
                   ("incomplete", None, ValueError, "Incomplete cold readiness UI node"),
                   ("invalid", None, ET.ParseError, "unclosed"),
                   (subprocess.TimeoutExpired("private command", 1), None, ValueError,
                    "Cold readiness observation timed out"),
                   (OSError("fixture transport"), None, OSError, "fixture transport"))
        for ready, owner, error, message in samples:
            with self.subTest(error=message), TemporaryDirectory() as temp:
                device = self.Device([(ready, owner), (True, None)])
                out = Path(temp) / "track"
                with self.assertRaisesRegex(error, message):
                    self.capture(device, "l1", out, plan)
                self.assertEqual(device.events, ["capture 0", "preflight"])
                self.assertFalse((out / "1.xml").exists())
                self.assertFalse((out / "record.json").exists())

    def test_readiness_policy_is_part_of_the_plan_fingerprint(self):
        steps = [["icon"], ["cold"]]
        digest = parity.plan_hash(steps)
        with patch.object(parity, "COLD_READY_MS", parity.COLD_READY_MS + 1):
            self.assertNotEqual(digest, parity.plan_hash(steps))

    def test_readiness_transport_shares_deadline_and_cleans_private_dump(self):
        device = parity.Emulator("emulator-5554")
        with patch.object(parity.time, "monotonic", side_effect=[2.0, 4.0]), \
                patch.object(device, "run", side_effect=[b"", b"probe only", b""]) as run:
            self.assertEqual(device.cold_hierarchy(8.0), b"probe only")
        dump, cat, clean = run.call_args_list
        self.assertEqual(dump.args[:3], ("shell", "uiautomator", "dump"))
        remote = dump.args[-1]
        self.assertTrue(remote.startswith("/data/local/tmp/mimikko-ready-"))
        self.assertEqual(cat.args, ("exec-out", "cat", remote))
        self.assertEqual(clean.args, ("shell", "rm", "-f", remote))
        self.assertEqual([call.kwargs["timeout"] for call in (dump, cat, clean)], [6.0, 4.0, 2])


class Replay(unittest.TestCase):
    @patch.object(parity, "SIZE", (4, 4))
    @patch.object(parity.time, "sleep")
    def test_cold_observation_never_replaces_rejected_evidence(self, sleep):
        cases = (("controls", "controls appeared"), ("empty", "still empty"),
                 ("transport", "unavailable"), ("dialog", "foreground changed"),
                 ("external", "foreground changed"), ("empty dialog", "foreground changed"),
                 ("malformed", "unavailable"), ("rotated", "unavailable"),
                 ("no owner", "unavailable"), ("invalid root", "unavailable"))
        for sample, result in cases:
            with self.subTest(sample=sample), TemporaryDirectory() as temp:
                out = Path(temp) / "official"
                device = Synthetic(False)
                original = device.snapshot
                calls = []

                def snapshot(where, index):
                    calls.append((where, index))
                    if where != out and sample == "transport":
                        raise OSError("private transport details")
                    original(where, index)
                    path = where / f"{index}.xml"
                    xml = path.read_bytes()
                    owner = parity.PACKAGES["l1"].encode()
                    if (where == out and index == 1) or (where != out and sample in ("empty", "empty dialog")):
                        xml = xml.replace(b'text="fixture"', b'text=""')
                    if where != out:
                        if sample in ("dialog", "empty dialog"):
                            xml = xml.replace(owner, b"android")
                        elif sample == "external":
                            xml = xml.replace(owner, b"private.package")
                        elif sample == "malformed":
                            xml = b"<hierarchy"
                        elif sample == "rotated":
                            xml = xml.replace(b'rotation="0"', b'rotation="1"')
                        elif sample == "no owner":
                            xml = xml.replace(owner, b"")
                        elif sample == "invalid root":
                            xml = xml.replace(b"hierarchy", b"invalid")
                    path.write_bytes(xml)

                plan = dict(steps=[["icon"], ["cold"]], reference=None)
                with patch.object(device, "snapshot", snapshot), redirect_stdout(StringIO()) as log:
                    with self.assertRaisesRegex(ValueError, "^No observable controls$"):
                        parity.capture(device, "l1", None, out, plan)
                self.assertIn("Cold observation: " + result, log.getvalue())
                self.assertNotIn("private", log.getvalue())
                self.assertEqual(len(calls), 3)
                self.assertFalse(calls[-1][0].exists())
                self.assertEqual(device.actions, plan["steps"])
                self.assertIn(b'text=""', (out / "1.xml").read_bytes())
                self.assertFalse((out / "record.json").exists())

    @patch.object(parity, "SIZE", (4, 4))
    @patch.object(parity.time, "sleep")
    def test_cold_diagnostic_is_not_a_general_resample(self, sleep):
        for track, op, expected in (("l1", "cold", "pass"), ("candidate", "cold", "empty"),
                                    ("l1", "icon", "empty"), ("l1", "cold", "dialog")):
            with self.subTest(track=track, op=op, expected=expected), TemporaryDirectory() as temp:
                device = Synthetic(False)
                original = device.snapshot
                root = Path(temp)
                apk = root / "debug.apk" if track == "candidate" else None
                if apk:
                    apk.write_bytes(b"fixture")

                def snapshot(where, index):
                    original(where, index)
                    if expected != "pass" and index == 1:
                        path = where / f"{index}.xml"
                        xml = path.read_bytes().replace(b'text="fixture"', b'text=""')
                        if expected == "dialog":
                            xml = xml.replace(parity.PACKAGES["l1"].encode(), b"android")
                        path.write_bytes(xml)

                plan = dict(steps=[["icon"], [op]], reference=None)
                with patch.object(device, "snapshot", side_effect=snapshot) as sample, redirect_stdout(StringIO()):
                    if expected == "pass":
                        self.assertEqual(parity.capture(device, track, apk, root / "track", plan), 0)
                    else:
                        with self.assertRaisesRegex(ValueError, "^No observable controls$"):
                            parity.capture(device, track, apk, root / "track", plan)
                    self.assertEqual(sample.call_count, 2)

    @patch.object(parity, "SIZE", (4, 4))
    @patch.object(parity.time, "sleep")
    def test_exact_pixel_state_and_evidence(self, sleep):
        from PIL import Image

        with TemporaryDirectory() as temp, redirect_stdout(StringIO()):
            root = Path(temp)
            apk = root / "debug.apk"
            apk.write_bytes(b"synthetic")
            steps = [["icon"], ["back"]]
            plan = dict(steps=steps, reference=None)
            reference = Synthetic(False)
            left = root / "official"
            parity.capture(reference, "l1", None, left, plan)
            record = json.loads((left / "record.json").read_bytes())
            plan["reference"] = record
            parity.load_plan(json.dumps(dict(version=1, **plan)))
            for changed in (False, True):
                right = root / ("candidate" if changed else "base")
                candidate = Synthetic(changed)
                self.assertEqual(parity.capture(candidate, "candidate", apk, right, plan), int(changed))
                self.assertEqual(reference.actions, candidate.actions)
                out = root / f"diff-{changed}"
                self.assertEqual(parity.compare(left, right, out, plan), int(changed))
                with Image.open(out / "0-diff.png") as mask:
                    self.assertEqual(mask.histogram()[255], int(changed))
            self.assertEqual(json.loads((out / "differences.json").read_bytes()),
                             [[0, "pixels"], [1, "ui"]])
            self.assertEqual(parity.gate(root, plan), 1)
            actual = json.loads((right / "record.json").read_bytes())
            for key, value in (("track", "l1"), ("frames", []), ("apk", parity.L1),
                               ("plan", "3" * 64), ("profile", "2" * 64)):
                broken = copy.deepcopy(actual)
                broken[key] = value
                with self.assertRaises(ValueError):
                    parity.compare_records(record, broken, steps)
            (right / "0.png").write_bytes((left / "0.png").read_bytes())
            with self.assertRaises(ValueError):
                parity.compare(left, right, root / "tamper", plan)
