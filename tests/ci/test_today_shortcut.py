"""The distinct Today Bangumi tile in ordinary New shortcut entry points."""
from pathlib import Path
import subprocess
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


class TodayShortcutTest(unittest.TestCase):
    def test_today_saved_draft_and_packed_admission(self):
        subprocess.run(["python3", "-B", "tests/analysis/run-today-shortcut-probe.py"],
                       cwd=ROOT, check=True)

    def test_all_new_surfaces_share_real_span_size_lookup(self):
        for name in ("HomeMenuDialog", "HomeMenuPreview", "ShortcutChoiceGrid", "ShortcutDragGrid"):
            with self.subTest(surface=name):
                path = JAVA / f"{name}.java"
                self.assertRegex(path.read_text(), r"ShortcutSpanGrid[.(]",
                                 f"{name} still only allocates one cell for Today")


if __name__ == "__main__":
    unittest.main()
