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
        names = ("HomeFloatingButton", "FloatingModeMenu", "FloatingProxyMode",
                 "FloatingBounds", "FloatingMemory")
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
        body = fixture.replace("$NATIVE", "\n".join(parts))
        resources = sorted(set(re.findall(r"(?<!android\.)\bR\.string\.(\w+)", body)))
        body = body.replace("$STRINGS", " ".join(f"static final int {key}={i};"
                                                 for i, key in enumerate(resources, 1)))
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "FloatingMemoryProxyProbe.java"
            path.write_text(body, encoding="utf-8")
            result = subprocess.run(["java", str(path)], capture_output=True, text=True, timeout=35)
        self.assertEqual(result.returncode, 0, result.stderr)
        print(result.stdout.strip())
