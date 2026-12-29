"""M252 dock hierarchy and native format controls against isolated view doubles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
MAIN = ROOT / "app/src/main"
A = "{http://schemas.android.com/apk/res/android}"


class NoteEditorFormatTest(unittest.TestCase):
    def test_selector_placement_and_original_labels(self):
        native = ET.parse(MAIN / "res/layout/note_editor_layout.xml").getroot()
        self.assertEqual([v.tag for v in native], ["FrameLayout", "LinearLayout"])
        self.assertEqual(native[0].get(A + "layout_weight"), "1")
        self.assertEqual(native[0].get(A + "id"), "@+id/note_document_surface")
        self.assertEqual(len(native[0]), 0, "formatting must remain outside the document scroller")
        dock = native[1]
        self.assertEqual(dock.get(A + "id"), "@+id/note_format_dock")
        self.assertEqual(dock.get(A + "visibility"), "gone")
        self.assertEqual(dock.get(A + "importantForAccessibility"), "noHideDescendants")
        self.assertEqual([v.get(A + "id") for v in dock[:2]],
                         ["@+id/note_color_panel", "@+id/note_size_panel"])
        self.assertTrue(all(v.get(A + "visibility") == "gone" for v in dock[:2]))
        self.assertEqual([v.get(A + "id") for v in dock[2]],
                         ["@+id/note_show_colors", "@+id/note_alignment", "@+id/note_show_sizes"])
        zh = ET.parse(MAIN / "res/values-zh-rCN/note_format_controls.xml")
        for key, label in (("color_heading", "字体颜色"), ("size_heading", "字体大小"),
                           ("small", "小号"), ("medium", "中号"), ("large", "大号")):
            self.assertEqual(zh.findtext(f"string[@name='note_format_{key}']"), label)

    def test_one_transparent_edit_surface_and_reading_anchor(self):
        field = (MAIN / "java/org/mimikko/launcher/planner/NoteField.java").read_text()
        self.assertNotIn("setMaxLines(", field)
        self.assertIn("setBackgroundColor(0x00000000)", field)
        self.assertIn("setSelection(0)", field)
        layout = ET.parse(MAIN / "res/layout/note_editor_layout.xml").getroot()
        self.assertEqual(layout.get(A + "focusableInTouchMode"), "true")
        self.assertEqual(layout[0].get(A + "layout_height"), "0dp")
        strings = ET.parse(MAIN / "res/values-zh-rCN/note_editor.xml")
        donor = ET.parse(ROOT / "archived/decoded/res/layout/f0.xml").getroot()[0]
        self.assertTrue(donor[0].tag.endswith("SimpleToolbar"))
        self.assertEqual((donor[1].tag, donor[1].get(A + "background"), donor[1].get(A + "layout_weight")),
                         ("WebView", "@android:color/transparent", "1.0"))
        old_strings = ET.parse(ROOT / "archived/decoded/res/values/strings.xml")
        self.assertEqual(strings.findtext("string[@name='note_editor_new_heading']"),
                         old_strings.findtext("string[@name='a8u']"))

    def test_home_pane_and_planner_use_same_native_editor(self):
        package = MAIN / "java/org/mimikko/launcher/planner"
        for entry in ("NotebookPane", "PlannerActivity"):
            source = (package / (entry + ".java")).read_text(encoding="utf-8")
            self.assertIn("new NotebookActions(", source)
            self.assertIn("new NotebookView(actions,", source)
        view = (package / "NotebookView.java").read_text(encoding="utf-8")
        actions = (package / "NotebookActions.java").read_text(encoding="utf-8")
        self.assertIn("actions.edit(kind, item, folder,", view)
        self.assertIn("new NoteEditor(activity, planner, item, folder, visit)", actions)
        self.assertIn("editor.show(", actions)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_editor_selection_input_and_save(self):
        source = (MAIN / "java/org/mimikko/launcher/planner/NoteEditor.java").read_text(encoding="utf-8")
        probe = (ROOT / "tests/analysis/NoteEditorFormatProbe.java.in").read_text(encoding="utf-8")
        probe += source[source.index("final class NoteEditor"):]
        dialog = (MAIN / "java/org/mimikko/launcher/planner/NotebookEditorDialog.java").read_text(encoding="utf-8")
        probe = "import java.util.function.BooleanSupplier;\n" + probe + dialog[dialog.index("final class NotebookEditorDialog"):]
        # Mirror the ordinary Gradle source set; the opt-in preview has a separate harness.
        default_memo = ROOT / "app/src/nativeMemo/java/org/mimikko/launcher/planner"
        preview = (default_memo / "NotePreviewEntry.java").read_text(encoding="utf-8")
        imports = "".join(line for line in preview.splitlines(keepends=True)
                          if line.startswith("import java."))
        probe = imports + probe + preview[preview.index("final class NotePreviewEntry"):]
        dock = (MAIN / "java/org/mimikko/launcher/planner/NoteFormattingDock.java").read_text(encoding="utf-8")
        probe += dock[dock.index("final class NoteFormattingDock"):]
        locks = (MAIN / "java/org/mimikko/launcher/planner/NotebookLockIndex.java").read_text(encoding="utf-8")
        probe += locks[locks.index("final class NotebookLockIndex"):]
        ids = {}
        for category, label in re.findall(r"(?<!\.)\bR\.(\w+)\.(\w+)", source):
            ids.setdefault(category, set()).add(label)
        identifier = 0
        probe += "\nclass R {\n"
        for group, labels in sorted(ids.items()):
            probe += f"    static class {group} {{\n"
            for label in sorted(labels):
                identifier += 1
                probe += f"        static final int {label} = {identifier};\n"
            probe += "    }\n"
        probe += "}\n"
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "NoteEditorFormatProbe.java"
            path.write_text(probe, encoding="utf-8")
            subprocess.run(["java", str(path)], check=True, timeout=30)
