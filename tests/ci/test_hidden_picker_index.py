"""Route-level secure Add picker ownership (synthetic apps and Android views)."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"
METHODS = (
    "private void addApps()",
    "private View addPickerSection(String ",
    "private boolean ownsPickerIndex(",
    "private void closePickerIndex(",
    "private void finishPickerRow(",
    "private void divider()",
    "private static void updateConfirm(",
    "private void cancelPicker()",
    "private void newSurface()",
)


def extract(ui, signature):
    start = ui.index("    " + signature)
    return ui[start:ui.index("\n    }", start) + len("\n    }")]


class HiddenPickerIndexTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_secure_add_entry_navigation_and_retirement(self):
        ui = (SRC / "HiddenAppsUi.java").read_text()
        index = (SRC / "allapps/HiddenPickerIndex.java").read_text()
        self.assertIn("R.drawable.desktop_hidden_add, false, this::addApps",
                      extract(ui, "private void manage()"))
        methods = "\n".join(extract(ui, key) for key in METHODS).replace(
            "session.state() != OPEN", "session.state() != State.OPEN"
        ).replace("private void addApps()", "void addApps()", 1)
        template = (ROOT / "tests/analysis/HiddenPickerIndexProbe.java.in").read_text()
        probe = template.replace("$ACTUAL", methods)
        # Android double types live beside the entry; only imports/package/public move.
        holder = "import java.util.*;\nimport java.util.function.*;\n"
        holder = "package com.android.launcher3;\n" + holder
        holder += index[index.index("public final class HiddenPickerIndex"):].replace(
            "public final class HiddenPickerIndex", "final class HiddenPickerIndex", 1
        )
        with tempfile.TemporaryDirectory() as folder:
            dest = Path(folder)
            harness = dest / "HiddenPickerIndexProbe.java"
            harness.write_text(probe)
            holder_file = dest / "HiddenPickerIndex.java"
            holder_file.write_text(holder)
            native_picker = SRC / "HiddenAppPicker.java"
            run = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                 str(harness), str(holder_file), str(native_picker)],
                capture_output=True, text=True,
            )
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
            run = subprocess.run(
                ["java", "-cp", folder, "com.android.launcher3.HiddenPickerIndexProbe"],
                capture_output=True, text=True,
            )
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
            print(run.stdout.strip())
