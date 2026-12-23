"""The ordinary New shortcut editor's same-window Edit/chooser interaction."""
from pathlib import Path
import shutil
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]


class ShortcutPoolTransitionTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_panes_and_back_ownership(self):
        result = subprocess.run(
            [sys.executable, "-B", str(ROOT / "tests/analysis/run-shortcut-picker-back-probe.py")],
            cwd=ROOT, capture_output=True, text=True, timeout=30,
        )
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("late callbacks passed", result.stdout)
