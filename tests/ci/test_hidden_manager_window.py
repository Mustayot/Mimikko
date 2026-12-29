"""M84/M76 direct secure window ownership without a real profile or credential."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3/HiddenAppsUi.java"
ANDROID = "{http://schemas.android.com/apk/res/android}"


def method(source, signature):
    start = source.index("    " + signature)
    stop = source.index("\n    }", start) + len("\n    }")
    return source[start:stop]


class HiddenManagerWindowTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_mount_back_order_and_retired_window(self):
        ui = JAVA.read_text(encoding="utf-8")
        signatures = ["void show()", "void dismiss()", "private void closeRow()", "private void newSurface()",
                      "private void manage()"]
        if "private void restoreFromManager(" in ui:
            signatures.append("private void restoreFromManager(")
        if "private final class ManagerScroll extends ScrollView" in ui:
            signatures.append("private final class ManagerScroll extends ScrollView")
        if "private static WindowInsets fitSystemBars(" in ui:
            signatures.append("private static WindowInsets fitSystemBars(")
        methods = "\n".join(method(ui, name) for name in signatures)
        methods = methods.replace("HiddenAppsUi::fitSystemBars", "HiddenOwner::fitSystemBars")
        template = (ROOT / "tests/analysis/HiddenManagerWindowProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory(prefix="hidden-manager-window-") as tmp:
            source = Path(tmp) / "HiddenManagerWindowProbe.java"
            field = re.search(r"^    private ((?:Alert)?Dialog dialog;)$", ui, re.M)
            self.assertIsNotNone(field)
            source.write_text(template.replace("$METHODS", methods).replace("$WINDOW_FIELD", field[1]),
                              encoding="utf-8")
            build = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                 "-Xlint:-options", "-d", tmp, str(source)], capture_output=True, text=True, timeout=30,
            )
            self.assertEqual(build.returncode, 0, build.stdout + build.stderr)
            probe = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.HiddenManagerWindowProbe"],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(probe.returncode, 0, probe.stdout + probe.stderr)
            self.assertIn("native mount, owned toolbar, weighted viewport, swipe ownership and Back controls passed", probe.stdout)

    def test_donor_full_viewport_and_direct_candidate_theme(self):
        donor = ROOT / "archived/decoded/res/layout"
        for page in ("a4", "a5"):
            root = ET.parse(donor / f"{page}.xml").getroot()
            self.assertEqual(root.get(ANDROID + "layout_width"), "fill_parent")
            self.assertEqual(root.get(ANDROID + "layout_height"), "fill_parent")
        manager = ET.parse(donor / "a4.xml").getroot()
        native_list = manager[0]
        self.assertTrue(native_list.tag.endswith("SwipeMenuRecyclerView"))
        self.assertEqual(native_list.get(ANDROID + "overScrollMode"), "never")
        theme = ROOT / "app/src/main/res/values/hidden_apps_page.xml"
        page = ET.parse(theme).getroot().find("./style[@name='HiddenAppsPage']")
        self.assertEqual(page.get("parent"), "@android:style/Theme.Material.Light.NoActionBar")
        self.assertEqual(page.find("./item[@name='android:windowIsFloating']").text, "false")

    def test_donor_closes_and_consumes_another_row_press(self):
        original = ROOT / "reference/source/com/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView.java"
        source = original.read_text(encoding="utf-8")
        intercept = method(source, "public boolean onInterceptTouchEvent(")
        close = intercept.index("this.mOldSwipedLayout.smoothCloseMenu();")
        self.assertIn("childAdapterPosition == this.mOldTouchedPosition", intercept[:close])
        self.assertIn("this.mOldSwipedLayout = null;", intercept[close:])
        self.assertLess(close, intercept.index("return z;"))
        touch = method(source, "public boolean onTouchEvent(")
        self.assertIn("case 2:", touch)
        self.assertIn("this.mOldSwipedLayout.smoothCloseMenu();", touch)
