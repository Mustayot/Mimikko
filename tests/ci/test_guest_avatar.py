"""Actual app-private guest avatar record, using only synthetic test stills."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
STORAGE = ROOT / "app/src/main/java/org/mimikko/launcher/GuestAvatarStore.java"


class GuestAvatarTest(unittest.TestCase):
    def test_owned_snapshot_and_square_png_boundaries(self):
        self.assertTrue(STORAGE.is_file(), "M213 has no isolated local guest avatar record")
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "GuestAvatarStoreProbe.java")
            probe.write_bytes((ROOT / "tests/analysis/GuestAvatarStoreProbe.java.in").read_bytes())
            compile_result = subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                            "-d", tmp, STORAGE, probe], capture_output=True, text=True)
            self.assertEqual(compile_result.returncode, 0, compile_result.stderr)
            result = subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.GuestAvatarStoreProbe", tmp],
                                    text=True, capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("20 host controls passed", result.stdout)

    def test_picked_still_crop_confirmation_return_and_display(self):
        app = ROOT / "app/src/main/java/com/android/launcher3"
        template = ROOT / "tests/analysis/GuestAvatarJourneyProbe.java.in"
        code = template.read_text(encoding="utf-8")
        for marker, file, declaration in (
                ("ACTIVITY", app / "GuestAvatarActivity.java", "public final class "),
                ("SELECTION", app / "GuestAvatarSelection.java", "final class "),
                ("DISPLAY", STORAGE.with_name("GuestAvatarDisplay.java"), "public final class "),
                ("GEOMETRY", app / "SquareCrop.java", "final class "),
                ("CAPTURE_FILE", app / "CaptureFile.java", "final class ")):
            source = file.read_text(encoding="utf-8")
            code = code.replace("$" + marker, source[source.index(declaration + file.stem):])
        capture = app / "OwnedStillCapture.java"
        # The exact old Activity compiles with the same Button-recording fixture. Missing
        # capture entry is a behavioral RED, not an absent helper compilation failure.
        if capture.is_file():
            helper = capture.read_text(encoding="utf-8")
            code = code.replace("$CAPTURE", "static " + helper[helper.index("final class OwnedStillCapture"):])
        else:
            code = code.replace("$CAPTURE", "")
        resources = []
        for kind in ("drawable", "string"):
            names = sorted(set(re.findall(rf"(?<!android\.)R\.{kind}\.(\w+)", code)))
            fields = " ".join(f"static final int {name} = {i};" for i, name in enumerate(names, 1))
            resources.append(f"static final class {kind} {{ {fields} }}")
        code = code.replace("$RESOURCES", "static final class R { " + " ".join(resources) + " }")
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "GuestAvatarJourneyProbe.java")
            probe.write_text(code, encoding="utf-8")
            compiled = subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                       "-d", tmp, STORAGE, probe], capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(["java", "-cp", tmp, "GuestAvatarJourneyProbe", tmp],
                                    text=True, capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("avatar journey and display host controls passed", result.stdout)
