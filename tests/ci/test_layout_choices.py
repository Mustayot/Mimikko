"""M162 and M165 share immediate single-choice writes but own independent settings."""
from pathlib import Path
import hashlib
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


class LayoutChoicesTest(unittest.TestCase):
    def test_original_labels_order_and_art(self):
        res = ROOT / "archived/decoded/res"
        strings = ET.parse(res / "values/strings.xml")
        ordinary = ROOT / "app/src/main/res"
        labels = ET.parse(ordinary / "values-zh-rCN/scroll_settings.xml")
        arrays = ET.parse(res / "values/arrays.xml")
        ids = [int(n.text) for n in arrays.findall("*[@name='s']/item")]
        names = [n.text.split("/")[1] for n in arrays.findall("*[@name='r']/item")]
        self.assertEqual(sorted(ids), [0, 1, 2, 3, 4, 7, 8])
        keys = ("classic", "bounce", "fade", "wheel", "cube", "stack", "rotate")
        rows = dict(zip(keys, [name for _, name in sorted(zip(ids, names))]))
        rows.update(effect_title="a9r", effect_description="a9s", companion="a5d",
                    companion_description="a5e", choose_effect="a5c")
        for key, old in rows.items():
            self.assertEqual(labels.findtext(f"string[@name='scroll_{key}']"),
                             strings.findtext(f"string[@name='{old}']"))
        art = (ROOT / "app/local-settings-art.gradle").read_text(encoding="utf-8")
        for name, alias in (("hq", "scroll_effect_icon"), ("hr", "scroll_companion_icon")):
            digest = hashlib.sha256((res / f"drawable/{name}.xml").read_bytes()).hexdigest()
            self.assertIn(f"{name}: '{digest}'", art)
            self.assertIn(f"{name}: '{alias}'", art)

    def test_notes_choice_is_in_existing_local_tools_and_manual_route_stays_separate(self):
        tools = (JAVA / "DesktopTools.java").read_text()
        start = tools.index("// Keep the maintained footer separate from M150.")
        end = tools.index("    private void editProfile", start)
        self.assertIn("NotesEdgeSettings.bind(this, body", tools[start:end])
        gesture = (JAVA / "NotesDrawerTouch.java").read_text()
        manual = gesture[gesture.index("    boolean openFromMenu()"):gesture.index("    void close()")]
        self.assertIn("eligiblePage.get() != null && drawer.openCommitted", manual)
        self.assertNotIn("edgeSettings", manual)
        for locale in ("values", "values-zh-rCN"):
            path = ROOT / "app/src/main/res" / locale / "notes_edge_settings.xml"
            self.assertEqual({row.get("name") for row in ET.parse(path).getroot()},
                             {"notes_edge_title", "notes_edge_enabled", "notes_edge_disabled"})

    def test_donor_title_list_rows_and_cancel(self):
        ordinary = ROOT / "app/src/main/res/layout"
        legacy = ROOT / "archived/decoded/res/layout"
        ns = "{http://schemas.android.com/apk/res/android}"
        def load(path):
            return ET.parse(path).getroot()
        panel = load(ordinary / "launcher_choice_panel.xml")
        row = load(ordinary / "launcher_choice_item.xml")
        title, choices, cancel = panel
        self.assertEqual([v.tag for v in panel], ["TextView", "ListView", "Button"])
        old_title = load(legacy / "kt.xml")
        old_list = load(legacy / "ko.xml")
        old_row = load(legacy / "ks.xml")
        for key in ("textSize", "layout_marginTop", "paddingStart", "paddingEnd"):
            self.assertEqual(title.get(ns + key), old_title.get(ns + key).replace(".0dip", "dp")
                             .replace(".0sp", "sp"))
        self.assertEqual(choices.get(ns + "divider"), old_list.get(ns + "divider"))
        self.assertEqual(choices.get(ns + "paddingTop"), old_list.get(ns + "paddingTop").replace(".0dip", "dp"))
        self.assertEqual(choices.get(ns + "layout_weight"), "1")
        self.assertEqual(row.tag, "CheckedTextView")
        for key in ("textSize", "drawablePadding", "paddingStart", "paddingEnd"):
            self.assertEqual(row.get(ns + key), old_row.get(ns + key).replace(".0dip", "dp").replace(".0sp", "sp"))
        self.assertEqual(row.get(ns + "drawableStart"), "?android:attr/listChoiceIndicatorSingle")
        self.assertEqual(row.get(ns + "minHeight"), "48dp")  # Retain a larger ordinary touch target.
        self.assertEqual(cancel.get(ns + "text"), "@android:string/cancel")
        self.assertEqual(cancel.get(ns + "gravity"), "center")

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_layout_owners(self):
        self.verify_actual_layout_owners()

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_covered_native_layout_picker_cannot_save(self):
        self.verify_actual_layout_owners("covered")

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_scroll_store_error_stays_on_the_saved_setting(self):
        self.verify_actual_layout_owners("write-failure")

    def verify_actual_layout_owners(self, *cases):
        def nested(path):
            source = (JAVA / (path + ".java")).read_text(encoding="utf-8")
            return "static " + source[source.index("final class "):]

        motion = (JAVA / "WorkspaceMotion.java").read_text(encoding="utf-8")
        body = motion[motion.index("    enum Effect"):motion.index("    static final class Pose")]
        probe = (ROOT / "tests/analysis/LayoutChoicesProbe.java.in").read_text(encoding="utf-8")
        probe = probe.replace("$CONTROLLERS", "\n".join(nested(p) for p in
                              ("LayoutPreference", "allapps/DrawerColumns",
                               "allapps/DrawerLayoutSettings", "WorkspaceScrollSettings",
                               "NotesDrawerTouch", "NotesEdgeGesture", "NotesEdgeSession")) + "\n"
                              + (nested("NotesEdgeSettings") if (JAVA / "NotesEdgeSettings.java").exists()
                                 else "static class NotesEdgeSettings { static void bind(Activity a, LinearLayout b, BooleanSupplier own) {} }"))
        snapshot = (JAVA / "DesktopSnapshot.java").read_text()
        options = snapshot[snapshot.index("    static final class Options"):snapshot.index("    static final class Spot")]
        probe = probe.replace("$OPTIONS", options)
        probe = probe.replace("$EFFECT", body)
        identifiers = sorted(set(re.findall(r"(?<!android\.)R\.(\w+)\.(\w+)", probe)))
        resources = []
        for kind in sorted({k for k, _ in identifiers}):
            fields = [f"static final int {name} = {i};"
                      for i, (k, name) in enumerate(identifiers, 1) if k == kind]
            resources.append("static class " + kind + " {" + " ".join(fields) + "}")
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "LayoutChoicesProbe.java"
            path.write_text(probe.replace("$RESOURCES", "\n".join(resources)), encoding="utf-8")
            subprocess.run(["java", str(path), *cases], check=True, timeout=30)
