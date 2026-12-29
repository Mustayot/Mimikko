"""Ordinary P4 header source and selected user journeys, without vendor art or device state."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
JAVA = APP / "java/com/android/launcher3/allapps"
ANDROID = "{http://schemas.android.com/apk/res/android}"


class OrdinaryDrawerChromeTest(unittest.TestCase):
    def test_plain_art_and_one_native_query_owner(self):
        chrome = (JAVA / "ClassicDrawerSearchChrome.java").read_text(encoding="utf-8")
        controls = (JAVA / "DrawerBatchEntry.java").read_text(encoding="utf-8")
        for name, size, owner in (
            ("drawer_search_mark", "20dp", chrome),
            ("drawer_add_apps_mark", "24dp", controls),
            ("drawer_create_folder_mark", "24dp", controls),
            ("drawer_folder_name_mark", "24dp", controls),
            ("drawer_batch_confirm_mark", "24dp", controls),
        ):
            icon = ET.parse(APP / "res/drawable" / (name + ".xml")).getroot()
            self.assertEqual(icon.tag, "vector")
            self.assertEqual(icon.get(ANDROID + "width"), size)
            self.assertEqual(icon.get(ANDROID + "height"), size)
            self.assertTrue(icon.find("path").get(ANDROID + "pathData"))
            self.assertIn("R.drawable." + name, owner)
        self.assertIn("input.getParent() != header", chrome)
        self.assertIn("IME_ACTION_SEARCH", chrome)
        self.assertIn("params.height, dp(field, 8), dp(field, 48)", chrome)
        self.assertEqual(controls.count("new EditText("), 1)
        self.assertIn("folderName.setSaveEnabled(false)", controls)
        self.assertIn("IME_ACTION_DONE", controls)
        self.assertIn("button.setContentDescription(label)", controls)
        self.assertIn("button.setTooltipText(label)", controls)
        self.assertIn("mark.mutate().setTintList(field.getTextColors())", controls)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_query_clear_and_selection_returns(self):
        for name, marker in (
            ("run-drawer-clear-probe.py", "all visibility, focus and mode guards passed"),
            ("run-drawer-batch-modes-probe.py", "exact eligibility, capacity, cancel and focus passed"),
        ):
            with self.subTest(name=name):
                result = subprocess.run(
                    ["python3", "-B", str(ROOT / "tests/analysis" / name)], cwd=ROOT,
                    capture_output=True, text=True, timeout=55,
                )
                self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                self.assertIn(marker, result.stdout)


    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_queued_actions_cannot_cross_drawer_modes(self):
        source = (JAVA / "DrawerBatchEntry.java").read_text(encoding="utf-8")
        entry = source[source.index("public final class DrawerBatchEntry"):]
        constants = {}
        for kind, name in re.findall(r"(?<!android\.)R\.(\w+)\.(\w+)", entry):
            constants.setdefault(kind, set()).add(name)
        resources = "static class R { " + " ".join(
            "static class " + kind + " { " + " ".join(
                f"static final int {name} = {index};" for index, name in enumerate(sorted(names), 1))
            + " }" for kind, names in sorted(constants.items())) + " }"
        template = (ROOT / "tests/analysis/DrawerBatchActionProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "DrawerBatchActionProbe.java"
            probe.write_text(template.replace("$ENTRY", "static " + entry).replace("$RESOURCES", resources),
                             encoding="utf-8")
            for mode in (
                "empty", "normal", "retired", "replacement", "detached", "add-back", "create-back",
                "cancel-back", "covered-cancel", "hidden", "covered", "window-hidden", "reattached",
                "pressed",
            ):
                with self.subTest(mode=mode):
                    result = subprocess.run(["java", str(probe), mode], capture_output=True,
                                            text=True, timeout=30)
                    self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                    self.assertIn("queued clicks on their original action", result.stdout)
