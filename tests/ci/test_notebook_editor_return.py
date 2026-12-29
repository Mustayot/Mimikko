"""Host-only check of the shared Back, save and discard paths. No device or user data."""
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class NotebookEditorReturnTest(unittest.TestCase):
    def test_both_journeys_use_the_guarded_exit(self):
        for kind in ("Note", "Todo"):
            editor = (PLANNER / f"{kind}Editor.java").read_text(encoding="utf-8")
            body = "layout" if kind == "Note" else "panel"
            fallback = "note_editor_new_heading" if kind == "Note" else "plan_todo"
            self.assertIn(f"new NotebookEditorDialog(activity, {body}, R.string.{fallback}, "
                          "item, this::save)", editor)
            # Both routes must use the guarded dialog once, not AlertDialog.show() directly.
            self.assertEqual(len(re.findall(r"\bdialog\s*\.\s*showEditor\s*\(", editor)), 1, kind)
            self.assertNotRegex(editor, r"\bdialog\s*\.\s*show\s*\(")
            show = r"\bvoid\s+show\s*\(\s*Runnable\s+closed\s*\)\s*\{\s*"
            if kind == "Note":
                # Retire the opening keyboard and dock before restoring the owning route.
                self.assertRegex(editor, show + r"retireOpeningKeyboard\(\);\s*configureOpeningKeyboard\(\);\s*"
                                 r"dock\.start\(\);\s*dialog\.showEditor\(\s*\(\)\s*->\s*\{\s*"
                                 r"retireOpeningKeyboard\(\);\s*dock\.stop\(\);\s*closed\.run\(\);\s*\}\s*\);")
                self.assertEqual(len(re.findall(r"\bclosed\s*\.\s*run\s*\(", editor)), 1, kind)
            else:
                self.assertRegex(editor, show + r"dialog\.showEditor\(\s*closed\s*\);\s*\}")
            self.assertIn("return !dialog.isShowing() || save();", editor)
            self.assertIn(f"planner.save{kind}(item, draft, folder)", editor)

    def test_checklist_original_fixed_heading_and_field_above_scrolling_rows(self):
        todo = (PLANNER / "TodoEditor.java").read_text(encoding="utf-8")
        self.assertIn("dialog.bindToolbar(toolbar, toolbar.findViewById(R.id.todo_editor_back));", todo)
        self.assertLess(todo.index("panel.addView(title)"), todo.index("panel.addView(scroll,"))
        self.assertLess(todo.index("panel.addView(divider, rule)"), todo.index("panel.addView(scroll,"))
        self.assertIn("scroll.addView(body);", todo)
        self.assertIn("body.addView(entries);", todo)
        self.assertNotIn("body.addView(title);", todo)
        self.assertIn("NotebookPaper.paint(NotebookPaper.preferences(activity), panel);", todo)
        self.assertIn("heading.setText(R.string.todo_editor_new_heading);", todo)
        self.assertIn("heading.setText(item.text);", todo)
        # Pin the donor containment and localized native heading affordance independently.
        donor = ET.parse(ROOT / "archived/decoded/res/layout/f3.xml").getroot()[0]
        self.assertEqual([child.tag for child in donor][1:], ["EditText", "View", "WebView"])
        donor_strings = ET.parse(ROOT / "archived/decoded/res/values/strings.xml")
        native_strings = ET.parse(ROOT / "app/src/main/res/values/todo_editor.xml")
        self.assertEqual(native_strings.find(".//string[@name='todo_editor_new_heading']").text,
                         donor_strings.find(".//string[@name='a8w']").text)
        self.assertEqual(native_strings.find(".//string[@name='todo_editor_new_heading']").text, "TODO")
        native = ET.parse(ROOT / "app/src/main/res/layout/todo_editor_toolbar.xml").getroot()
        android = "{http://schemas.android.com/apk/res/android}"
        self.assertEqual([child.tag for child in native], ["ImageButton", "TextView", "Space"])
        self.assertEqual(native[0].get(android + "layout_width"), native[2].get(android + "layout_width"))
        self.assertEqual(native[0].get(android + "contentDescription"), "@string/book_back")
        self.assertEqual(native[1].get(android + "gravity"), "center")
        self.assertEqual(native[1].get(android + "ellipsize"), "end")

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
