"""Exercise the real secure Notes drawer and release owner with host Android doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class NotesDrawerSettle(unittest.TestCase):
    def test_release_reopens_or_finishes_the_current_secure_drawer_from_visible_position(self):
        probe = (ROOT / "tests/analysis/NotesDrawerSettleProbe.java.in").read_text()
        for token, name in (("GESTURE", "NotesEdgeGesture"), ("SURFACE", "NotesDrawerSurface"),
                            ("DRAWER", "SecureNotesDrawer"), ("SESSION", "NotesEdgeSession"),
                            ("TOUCH", "NotesDrawerTouch"), ("STRIP", "NotesPeekStrip")):
            source = (SOURCE / (name + ".java")).read_text()
            marker = "final class " + name
            probe = probe.replace("// " + token, "static " + source[source.index(marker):])
        with tempfile.TemporaryDirectory(prefix="p5-drawer-settle-") as tmp:
            source = Path(tmp) / "NotesDrawerSettleProbe.java"
            source.write_text(probe)
            executed = subprocess.run(["java", source], text=True, capture_output=True, timeout=30)
        self.assertEqual(executed.returncode, 0, executed.stderr)
        print(executed.stdout.strip())
