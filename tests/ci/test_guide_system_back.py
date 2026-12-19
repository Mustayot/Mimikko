"""Ordinary system Back on the actual FirstRun guide and synthetic frame clock."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"
PROBE = ROOT / "tests/analysis/GuideSystemBackProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "Java development runtime required")
class GuideSystemBackTest(unittest.TestCase):
    def test_system_dispatch_does_not_go_through_button_busy_gate(self):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        self.assertIn("public void onBackPressed() { systemPrevious(); }", source,
                      "ordinary system Back still drops navigation during visual travel")
        self.assertIn("onViewDetachedFromWindow(View view) { pagerDetached(view); }", source)
        self.assertIn("if (!busy() && attempt == null && guide.back()) showPage(-1);", source)

    def test_soft_keyboard_can_consume_back_before_either_profile_owner(self):
        # Contract guard, not an installed IME test. On Android 14 the framework
        # IME registers DEFAULT when shown; callbacks at equal priority run newest first.
        for owner, callback, registration_after in (
                ("FirstRun", "systemPrevious", "dialog.show();"),
                ("LauncherInfoEditor", "back", "show();")):
            with self.subTest(owner=owner):
                source = (JAVA / (owner + ".java")).read_text(encoding="utf-8")
                registration = "OnBackInvokedDispatcher.PRIORITY_DEFAULT, this::" + callback
                self.assertIn(registration, source, owner + " captures Back ahead of the IME")
                self.assertLess(source.index(registration_after), source.index(registration))

    def test_exact_native_retarget_and_adjacent_viewport(self):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        inputs = source[source.index("    private boolean busy() {"):
                        source.index("    private void cancelEmptyNameToast()")]
        views = source[source.index("    private void enterViewport() {"):
                       source.index("    private static LinearLayout column(")]
        with tempfile.TemporaryDirectory() as temp:
            fixture = Path(temp) / "GuideSystemBackProbe.java"
            fixture.write_text(PROBE.read_text(encoding="utf-8").replace("$NATIVE", inputs + views), encoding="utf-8")
            names = ("GuidePresenter.java", "Preparation.java", "GuideViewport.java", "GuidePageTravel.java")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                            str(fixture), *(str(JAVA / n) for n in names)], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.GuideSystemBackProbe"], check=True)
