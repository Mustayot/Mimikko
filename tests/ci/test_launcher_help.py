"""P6 to M154 and private M207. No device or original service access."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
MAIN = ROOT / "app/src/main"
JAVA = MAIN / "java/com/android/launcher3"
A = "{http://schemas.android.com/apk/res/android}"


def method(source, signature):
    start = source.index("    " + signature + " {")
    return source[start:source.index("\n    }", start) + 6]


class LauncherHelp(unittest.TestCase):
    def test_help_to_editor_window_contract(self):
        # The launcher/chooser stays independent of the two dedicated windows.
        manifest = ET.parse(MAIN / "AndroidManifest.xml")
        donor = ET.parse(ROOT / "archived/decoded/AndroidManifest.xml")

        def window(tree, name):
            node = tree.find(f".//activity[@{A}name='{name}']")
            self.assertIsNotNone(node, name)
            return node

        original = "com.mimikko.mimikkoui.feature_launcher_settings.ui.activity."
        editor = "com.mimikko.user.function.feedback.edit.FeedbackActivity"
        for source, target in ((original + "HelpActivity", "LauncherHelpActivity"),
                               (original + "QuestionActivity", "LauncherHelpActivity"),
                               (editor, "FeedbackDraftActivity")):
            with self.subTest(source=source):
                donor_window = window(donor, source)
                candidate = window(manifest, "com.android.launcher3." + target)
                self.assertEqual(donor_window.get(A + "screenOrientation"), "portrait")
                self.assertEqual(candidate.get(A + "screenOrientation"), "portrait")
                if source == editor:
                    for entry in (donor_window, candidate):
                        self.assertEqual(set(entry.get(A + "windowSoftInputMode", "").split("|")),
                                         {"stateHidden", "adjustPan"})
                self.assertEqual(candidate.get(A + "exported"), "false")
        self.assertIsNone(window(manifest, "com.android.launcher3.Launcher")
                          .get(A + "screenOrientation"))

    def test_offline_screen_and_original_labels(self):
        manifest = ET.parse(MAIN / "AndroidManifest.xml")
        for target in ("LauncherHelpActivity", "FeedbackDraftActivity"):
            entry = manifest.find(f".//activity[@{A}name='com.android.launcher3.{target}']")
            self.assertEqual(entry.get(A + "exported"), "false")
            self.assertIsNone(entry.find("intent-filter"))
        toolbar = ET.parse(MAIN / "res/layout/launcher_help.xml")
        strings = ET.parse(ROOT / "archived/decoded/res/values/strings.xml")
        zh = ET.parse(MAIN / "res/values-zh-rCN/desktop_bottom.xml")
        for view, key, original in (("title", "desktop_bottom_help", "o5"),
                                    ("feedback", "launcher_help_feedback", "a80")):
            item = toolbar.find(f".//*[@{A}id='@+id/launcher_help_{view}']")
            self.assertEqual(item.get(A + "text"), "@string/" + key)
            self.assertEqual(zh.findtext(f"string[@name='{key}']"), strings.findtext(f"string[@name='{original}']"))
        self.assertFalse(any(node.tag.rsplit(".", 1)[-1] == "WebView" for node in toolbar.iter()))
        panes = {node.get(A + "id"): node for node in toolbar.findall("./FrameLayout/ScrollView")}
        listing, article = (panes["@+id/launcher_help_" + key] for key in ("home", "details"))
        self.assertEqual(article.get(A + "visibility"), "gone")
        for topic, label in (("use", "discover_guide"), ("default", "discover_default_home")):
            control = listing.find(f".//*[@{A}id='@+id/launcher_help_{topic}']")
            self.assertEqual(control.get(A + "text"), "@string/" + label)
        self.assertIsNone(article.find(f".//*[@{A}id='@+id/launcher_help_feedback']"))
        self.assertIsNotNone(article.find(f".//*[@{A}id='@+id/launcher_help_description']"))
        for folder in ("values", "values-zh-rCN"):
            local = ET.parse(MAIN / "res" / folder / "desktop_bottom.xml")
            self.assertTrue(local.findtext("string[@name='launcher_help_local_topics']"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_home_routes_and_toolbar_callbacks(self):
        activity = (JAVA / "LauncherHelpActivity.java").read_text(encoding="utf-8")
        header = (JAVA / "WorkspaceOverviewHeader.java").read_text(encoding="utf-8")
        workspace = (JAVA / "WorkspaceMenu.java").read_text(encoding="utf-8")
        feedback = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        self.assertIn("this::canActivateOverviewHeader, this::chooseOverviewHomePage", patch)
        self.assertIn("mOverviewHomeButton = mOverviewHeader.homeButton()", patch)
        self.assertNotIn('android:id="@+id/overview_home_screen"', patch)
        self.assertIn("android.R.drawable.ic_menu_help", header)
        self.assertIn("android.R.drawable.ic_menu_preferences", header)
        self.assertIn("R.drawable.desktop_overview_home_outline", header)
        probe = (ROOT / "tests/analysis/LauncherHelpProbe.java.in").read_text(encoding="utf-8")
        probe = probe.replace("$HELP", activity[activity.index("public final class LauncherHelpActivity"):])
        probe = probe.replace("$HEADER", "\n".join(method(header, signature) for signature in (
            "private void bindActions(Runnable chooseHome, Runnable openSystemSettings)",
            "private boolean canActivate(View action)", "private void openHelp()",
            "void setCompanionAction(int label, Runnable action)", "private void bindCompanionAction()",
            "void showTarget(boolean dragging)", "private boolean update()")))
        probe = probe.replace("$PANEL", method(workspace,
                              "private boolean openBottomDestination(DesktopBottomPageState.Action action)"))
        probe = probe.replace("$FEEDBACK", method(feedback, "public static void open(Activity owner)"))
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "LauncherHelpProbe.java"
            path.write_text(probe, encoding="utf-8")
            subprocess.run(["java", str(path)], check=True, timeout=30)
