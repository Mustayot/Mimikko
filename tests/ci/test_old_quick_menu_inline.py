"""Old replacement uses the live menu's window and retires the exact side pool."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


def method(source, signature):
    start = source.index(signature)
    return source[start:source.index("\n    }", start) + len("\n    }")]


class OldQuickMenuInlineTest(unittest.TestCase):
    def test_no_second_window_and_first_back_is_pool_owned(self):
        dialog = (JAVA / "HomeMenuDialog.java").read_text()
        open_pool = method(dialog, "private void openOldExchange(")
        back = method(dialog, "public void onBackPressed()")
        self.assertNotIn("new AlertDialog.Builder", open_pool)
        self.assertIn("new OldQuickMenuPanel(content, normal,", open_pool)
        self.assertIn("oldMenu.exchange(previous, offer.options.get(index))", open_pool)
        self.assertIn("wheel.attach(optionsView, anchor, owns, select)", open_pool)
        self.assertLess(back.index("exchange.dismiss()"), back.index("super.onBackPressed()"))

    def test_explicit_nested_owner_entry_retires_the_watcher(self):
        dialog = (JAVA / "HomeMenuDialog.java").read_text()
        settings = method(dialog, "private void normalButtons()")
        replacement = method(dialog, "private void openOldExchange(")
        editor = method(dialog, "private boolean openEditor()")
        self.assertLess(settings.index("motion.cancel()"), settings.index("settings = HomeMenuSettings.open"))
        self.assertLess(replacement.index("motion.cancel()"), replacement.index("setReplaceScene(picker)"))
        self.assertLess(editor.index("motion.cancel()"), editor.index("editor = current"))

    def run_probe(self, *args):
        dialog = (JAVA / "HomeMenuDialog.java").read_text()
        panel = (JAVA / "OldQuickMenuPanel.java").read_text()
        panel = re.sub(r"(?m)^(?:package|import) .*;\n", "", panel)
        callbacks = "\n".join(method(dialog, signature) for signature in (
            "public void onBackPressed()",
            "public boolean dispatchTouchEvent(",
            "private void closeFromSwipe(",
            "private void cancelChildren(",
            # The pre-fix source lacks the scoped interception methods.
            *(signature for signature in (
                "private void setReplaceScene(",
                "private void clearReplaceTouch(",
                "private boolean dispatchReplaceOutside(",
                "private boolean isOutsideDecor(",
                "private boolean precedesReplace(",
                "private void dispatchReplaceNativeOutside(",
                "public void cancel()",
                "public void onWindowFocusChanged(boolean hasFocus)",
            ) if signature in dialog),
        ))
        gesture = (JAVA / "HomeMenuGesture.java").read_text()
        motion = (JAVA / "HomeMenuMotion.java").read_text()
        gesture = re.sub(r"(?m)^(?:package|import) .*;\n", "", gesture)
        motion = re.sub(r"(?m)^(?:package|import) .*;\n", "", motion)
        # Both native extractions used the nested Decision import in their own package.
        callbacks = re.sub(r"\bDecision\b", "HomeMenuGesture.Decision", callbacks)
        motion = re.sub(r"\bDecision\b", "HomeMenuGesture.Decision", motion)
        # Execute the real dialog's policy choice, not a fixture-selected mode.
        construction = re.search(
            r"(?m)^        motion = (new HomeMenuMotion\(home\)|HomeMenuMotion\.forShowingMenu\(home\));$",
            dialog,
        )
        self.assertIsNotNone(construction)
        motion_init = construction.group(1).replace("(home)", "(getContext())")
        harness = (ROOT / "tests/analysis/OldQuickMenuInlineProbe.java.in").read_text()
        with tempfile.TemporaryDirectory() as work:
            p = Path(work) / "OldQuickMenuInlineProbe.java"
            p.write_text(harness.replace("/* PANEL */", panel).replace("/* CALLBACKS */", callbacks)
                         .replace("/* GESTURE */", gesture).replace("/* MOTION */", motion)
                         .replace("/* MOTION_INIT */", motion_init))
            run = subprocess.run(["java", str(p), *args], capture_output=True, text=True)
        self.assertEqual(run.returncode, 0, run.stderr)
        return run.stdout

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_scene_and_native_back_methods(self):
        self.assertIn("Old Quick Menu inline ownership PASS", self.run_probe())

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_outside_and_current_replace_pointer_ownership(self):
        self.assertIn("Old Quick Menu outside delivery PASS", self.run_probe("outside"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_old_row_press_cannot_cross_non_touch_replace_and_back(self):
        self.assertIn("Old Quick Menu scene turnover PASS", self.run_probe("turnover"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_old_scrollable_list_vertical_dismissal(self):
        self.assertIn("Normal Quick Menu list dismissal PASS QUICK", self.run_probe("dismissal-old"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_new_scrollable_grid_vertical_dismissal(self):
        self.assertIn("Normal Quick Menu list dismissal PASS SHORTCUT", self.run_probe("dismissal-new"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_old_normal_menu_late_vertical_fling(self):
        self.assertIn("Normal Quick Menu late fling PASS QUICK", self.run_probe("late-old"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_new_normal_menu_late_vertical_fling(self):
        self.assertIn("Normal Quick Menu late fling PASS SHORTCUT", self.run_probe("late-new"))
