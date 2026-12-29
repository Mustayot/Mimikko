"""Run the production M266 floating control with local Android UI and memory doubles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"
HARNESS = ROOT / "tests/analysis/FloatingMemoryProxyProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "Java development runtime required")
class FloatingMemoryProxyTest(unittest.TestCase):
    def test_native_mode_selection_sample_and_retirement(self):
        self.run_probe("menu")

    def test_settings_previews_the_same_mode_surface_without_actions(self):
        self.run_probe("preview")

    def test_all_settings_swatches_keep_original_rgb_and_home_contrast(self):
        self.run_probe("tint")

    def test_private_original_miniature_uses_the_donor_local_hour(self):
        self.run_probe("private-mini")

    def run_probe(self, mode):
        names = ("HomeFloatingButton", "FloatingModeMenu", "FloatingProxyMode",
                 "FloatingBounds", "FloatingMemory", "FloatingControlSettings",
                 "FloatingControlAppearance", "FloatingControlColors")
        parts = []
        for name in names:
            file = SOURCE / (name + ".java")
            if not file.exists():
                continue
            source = file.read_text(encoding="utf-8")
            start = source.index(next(start for start in (f"final class {name}", f"enum {name}")
                                      if start in source))
            parts.append("static " + source[start:])
        fixture = HARNESS.read_text(encoding="utf-8")
        snapshot = (SOURCE / "DesktopSnapshot.java").read_text(encoding="utf-8")
        flag = re.search(r"static final int FLOAT = ([^;]+);", snapshot)[1]
        body = fixture.replace("$NATIVE", "\n".join(parts)).replace("$FLOAT_FLAG", flag)
        resources = sorted(set(re.findall(r"(?<!android\.)\bR\.string\.(\w+)", body)))
        body = body.replace("$STRINGS", " ".join(f"static final int {key}={i};"
                                                 for i, key in enumerate(resources, 1)))
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "FloatingMemoryProxyProbe.java"
            path.write_text(body, encoding="utf-8")
            result = subprocess.run(["java", str(path), mode], capture_output=True, text=True, timeout=35)
        self.assertEqual(result.returncode, 0, result.stderr)
        print(result.stdout.strip())
