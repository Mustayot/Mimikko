"""Ordinary system Back on the actual FirstRun guide and synthetic frame clock."""
from pathlib import Path
import re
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

    def test_both_name_editors_leave_back_dispatch_to_the_dialog_and_ime(self):
        # Android 13+ Dialog.onStart supplies the application fallback itself. AOSP's
        # input method registers when shown; an application overlay outranks that IME.
        # Check the actual window owners, not a second implementation of the OS.
        for owner, fallback in (("FirstRun", "systemPrevious();"),
                                ("LauncherInfoEditor", "back();")):
            with self.subTest(owner=owner):
                source = (JAVA / (owner + ".java")).read_text(encoding="utf-8")
                self.assertRegex(source, r"public void onBackPressed\(\) \{\s*"
                                 + re.escape(fallback) + r"\s*\}")
                self.assertNotIn("registerOnBackInvokedCallback(", source,
                                 "An extra dialog callback can supersede the focused IME")
        editor = (JAVA / "LauncherInfoEditor.java").read_text(encoding="utf-8")
        self.assertRegex(editor, r"backAction\.setOnClickListener\(v -> \{\s*"
                         r"if \(acceptsPageAction\(v\)\) back\(\);")

    def test_exact_native_retarget_and_adjacent_viewport(self):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        inputs = source[source.index("    private boolean busy() {"):
                        source.index("    private void cancelEmptyNameToast()")]
        views = source[source.index("    private void enterViewport() {"):
                       source.index("    private static LinearLayout column(")]
        retire = source.index("    private void retireColdPreparation(")
        retire_end = source.index("\n    }", retire) + len("\n    }")
        retire_failure = source.index("    private void retireGuideSaveRetry(")
        retire_failure_end = source.index("\n    }", retire_failure) + len("\n    }")
        with tempfile.TemporaryDirectory() as temp:
            fixture = Path(temp) / "GuideSystemBackProbe.java"
            native = "\n".join((inputs, views, source[retire:retire_end],
                                source[retire_failure:retire_failure_end]))
            fixture.write_text(PROBE.read_text(encoding="utf-8").replace("$NATIVE", native), encoding="utf-8")
            names = ("GuidePresenter.java", "Preparation.java", "GuideViewport.java", "GuidePageTravel.java")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                            str(fixture), *(str(JAVA / n) for n in names)], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.GuideSystemBackProbe"], check=True)
