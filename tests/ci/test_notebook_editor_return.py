"""Host-only check of the shared Back, save and discard paths. No device or user data."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class NotebookEditorReturnTest(unittest.TestCase):
    def test_both_journeys_use_the_guarded_exit(self):
        for kind in ("Note", "Todo"):
            editor = (PLANNER / f"{kind}Editor.java").read_text(encoding="utf-8")
            body = "layout" if kind == "Note" else "scroll"
            self.assertIn(f"new NotebookEditorDialog(activity, {body}, R.string.plan_{kind.lower()}, "
                          "item, this::save)", editor)
            self.assertIn("dialog.showEditor(closed);", editor)
            self.assertIn("return !dialog.isShowing() || save();", editor)
            self.assertIn(f"planner.save{kind}(item, draft, folder)", editor)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_real_dialog_callbacks(self):
        source = (PLANNER / "NotebookEditorDialog.java").read_text(encoding="utf-8")
        probe = (ROOT / "tests/analysis/NotebookEditorReturnProbe.java.in").read_text(encoding="utf-8")
        body = source[source.index("final class NotebookEditorDialog"):]
        with tempfile.TemporaryDirectory() as temp:
            test = Path(temp) / "NotebookEditorReturnProbe.java"
            test.write_text(probe.replace("$DIALOG", body), encoding="utf-8")
            subprocess.run(["java", str(test)], check=True, timeout=30)
