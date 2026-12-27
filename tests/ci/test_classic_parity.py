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
