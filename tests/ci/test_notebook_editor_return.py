"""Host-only check of the shared Back, save and discard paths. No device or user data."""
import re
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
            # Both routes must use the guarded dialog once, not AlertDialog.show() directly.
            self.assertEqual(len(re.findall(r"\bdialog\s*\.\s*showEditor\s*\(", editor)), 1, kind)
            self.assertNotRegex(editor, r"\bdialog\s*\.\s*show\s*\(")
            show = r"\bvoid\s+show\s*\(\s*Runnable\s+closed\s*\)\s*\{\s*"
            if kind == "Note":
                # The dock's dismiss cleanup must precede restoration of the owning route.
                self.assertRegex(editor, show + r"dock\.start\(\);\s*dialog\.showEditor\(\s*\(\)\s*->\s*\{\s*"
                                 r"dock\.stop\(\);\s*closed\.run\(\);\s*\}\s*\);")
                self.assertEqual(len(re.findall(r"\bclosed\s*\.\s*run\s*\(", editor)), 1, kind)
            else:
                self.assertRegex(editor, show + r"dialog\.showEditor\(\s*closed\s*\);\s*\}")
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

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_folder_search_and_editor_viewports_do_not_cross_surfaces(self):
        probe = """
package org.mimikko.launcher.planner;
final class NotebookViewportProbe {
    private static void check(boolean value) { if (!value) throw new AssertionError(); }
    public static void main(String[] args) {
        NotebookViewport view = new NotebookViewport();
        NotebookViewport.Place parent = new NotebookViewport.Place(10, 0, null, false);
        NotebookViewport.Place child = new NotebookViewport.Place(11, 0, null, false);
        NotebookViewport.Place search = new NotebookViewport.Place(10, 0, "note", false);
        NotebookViewport.Place move = new NotebookViewport.Place(10, 0, null, true);
        check(view.enter(parent, 0) == 0);
        long original = view.presentation();
        check(view.enter(child, 135) == 0 && !view.current(original));
        check(view.enter(parent, 23) == 135 && !view.current(original));
        check(view.enter(search, 126) == 0);
        check(view.enter(child, 40) == 23);
        check(view.enter(search, 26) == 40);
        view.submitted(search);
        check(view.enter(move, 0) == 0);
        check(view.enter(parent, 9) == 126);
        long editor = view.presentation();
        check(view.current(editor));
        view.close();
        check(!view.current(editor) && view.enter(parent, 0) == 0);
    }
}
"""
        with tempfile.TemporaryDirectory() as temp:
            src = Path(temp) / "NotebookViewportProbe.java"
            src.write_text(probe, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-d", temp, src, PLANNER / "NotebookViewport.java"], check=True, timeout=30)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.planner.NotebookViewportProbe"],
                           check=True, timeout=30)
