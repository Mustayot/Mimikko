"""Local host checks for the provisional candidate-only P3 fixture."""
from pathlib import Path
from unittest import TestCase, main
from unittest.mock import Mock
from xml.etree.ElementTree import Element, SubElement, parse

import folder_boundary as probe

ROOT = Path(__file__).resolve().parents[2]
A = "{http://schemas.android.com/apk/res/android}"


def hierarchy(names, *, reverse_xml=False):
    tree = Element("hierarchy")
    folder = SubElement(tree, "node", {
        "package": probe.PACKAGE, "resource-id": probe.PACKAGE + ":id/folder_content",
        "bounds": "[60,70][660,670]"})
    for index in (reversed(range(len(names))) if reverse_xml else range(len(names))):
        x, y = 60 + 200 * (index % 3), 70 + 200 * (index // 3)
        SubElement(folder, "node", {"package": probe.PACKAGE, "clickable": "true", "enabled": "true",
            "text": names[index], "bounds": f"[{x},{y}][{x+200},{y+200}]"})
    return tree


class WitnessTest(TestCase):
    def test_manifest_declares_unique_inert_launcher_aliases_and_no_permission(self):
        root = parse(ROOT / "tests/device/src/main/AndroidManifest.xml").getroot()
        self.assertFalse(any(node.tag.startswith(("uses-permission", "permission")) for node in root))
        self.assertEqual(root.find("application").get(A+"allowBackup"), "false")
        activities = []
        for node in root.find("application"):
            cats = node.findall(".//category")
            self.assertFalse(any(cat.get(A+"name") == "android.intent.category.HOME" for cat in cats))
            if any(cat.get(A+"name") == "android.intent.category.LAUNCHER" for cat in cats):
                self.assertEqual(node.get(A+"exported"), "true")
                self.assertEqual(node.find(".//action").get(A+"name"), "android.intent.action.MAIN")
                activities.append(node)
        self.assertEqual(len(activities), 12)  # regular offline Target plus 11 distinct folder children
        self.assertEqual({probe.component(probe.DEVICE_FIXTURE+"/"+n.get(A+"name"))
                          for n in activities}, probe.COMPONENTS)
        self.assertEqual(tuple(n.get(A+"label") for n in activities[1:]), probe.LABELS)
        for alias in root.findall("./application/activity-alias"):
            self.assertEqual(alias.get(A+"targetActivity"), ".FolderBeta")
        instr = root.findall("instrumentation")
        self.assertEqual(len(instr), 1)
        self.assertEqual(instr[0].get(A+"name"), ".FolderBoundaryInput")
        self.assertEqual(instr[0].get(A+"targetPackage"), probe.DEVICE_FIXTURE)

    def test_runtime_package_catalog_exact_and_package_only(self):
        fake = Mock()
        fake.shell.return_value = "\n".join(sorted(probe.COMPONENTS))
        probe.check_components(fake)
        fake.shell.assert_called_once_with("cmd", "package", "query-activities", "--components",
            "--user", "0", "-a", "android.intent.action.MAIN", "-c",
            "android.intent.category.LAUNCHER", "-p", probe.DEVICE_FIXTURE)
        for wrong in ("No activities found", fake.shell.return_value+"\nother/.Injected",
                      fake.shell.return_value+"\n"+next(iter(probe.COMPONENTS)),
                      "\n".join(sorted(probe.COMPONENTS)[1:])):
            fake.shell.return_value = wrong
            with self.assertRaises(ValueError):
                probe.check_components(fake)

    def test_page_observer_reads_physical_ranks_not_xml_order(self):
        for order in (probe.LABELS, probe.COMMITTED):
            for page in (order[:9], order[9:]):
                observed = probe.current_page(hierarchy(page, reverse_xml=True), page)
                self.assertEqual(tuple(n.get("text") for n in observed), page)
        self.assertEqual(probe.COMMITTED[8:10], (probe.LABELS[9], probe.LABELS[8]))
        self.assertEqual(set(probe.LABELS), set(probe.COMMITTED))

    def test_no_duplicate_or_clipped_or_foreign_row_can_pass(self):
        candidates = probe.LABELS[:9]
        edits = (("text", candidates[1]), ("bounds", "[0,0][0,0]"),
                 ("bounds", "[0,10][260,160]"), ("package", "other.application"),
                 ("enabled", "false"), ("bounds", "[260,70][460,270]"))
        for key, value in edits:
            tree = hierarchy(candidates)
            tree[0][0].set(key, value)
            self.assertIsNone(probe.current_page(tree, candidates), key)

    def test_cancel_and_commit_require_exact_instrumentation_witness(self):
        device = Mock()
        actor = probe.BoundaryJourney(device)
        actor.require_foreground = Mock()
        for terminal in ("cancel", "commit"):
            result = "INSTRUMENTATION_RESULT: folder_boundary=hover-observed-" + terminal
            device.shell.return_value = result + "\nINSTRUMENTATION_CODE: -1"
            actor.touch_boundary(terminal)
            device.shell.assert_called_with("am", "instrument", "--user", "0", "-w", "-r",
                "-e", "terminal", terminal, probe.DEVICE_FIXTURE+"/.FolderBoundaryInput")
            for wrong in ("INSTRUMENTATION_CODE: -1", result+"\nINSTRUMENTATION_CODE: 0",
                          result+"\n"+result+"\nINSTRUMENTATION_CODE: -1"):
                device.shell.return_value = wrong
                with self.assertRaises(ValueError):
                    actor.touch_boundary(terminal)

if __name__ == "__main__":
    main()
