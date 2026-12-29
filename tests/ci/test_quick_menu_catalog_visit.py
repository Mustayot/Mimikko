"""Replay the live M150-to-M167 chooser across an exact Home catalog publication."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


def method(source, signature):
    start = source.index("    " + signature + " {\n")
    end = source.index("\n    }", start) + len("\n    }")
    return source[start:end]


def member_class(name):
    source = (JAVA / (name + ".java")).read_text()
    source = "\n".join(line for line in source.splitlines()
                       if not line.startswith(("import ", "package ")))
    if name == "HomeMenuSettings":
        source = re.sub(r"\b(Pick|Result)\b", r"HomeMenuPreferences.\1", source)
    return source.replace("final class " + name, "static final class " + name, 1)


class QuickMenuCatalogVisitTest(unittest.TestCase):
    def test_catalog_refresh_keeps_the_owned_choice(self):
        desktop = (JAVA / "DesktopTools.java").read_text()
        workspace = (JAVA / "WorkspaceMenu.java").read_text()
        preview_factory = re.search(r"^    static .* (?:settingsFor|settingsPreviewFor)"
                                    r"\(DesktopTools tools\)", workspace, re.M)[0].strip()
        substitutions = {
            "$DESKTOP": "\n".join(method(desktop, signature) for signature in (
                "@Override protected void onStart()", "@Override protected void onStop()",
                "void refreshQuickMenu()", "private void bindQuickMenu()")),
            "$ENTRY": desktop.split("case SHORTCUTS:", 1)[1].split("break;", 1)[0],
            "$WORKSPACE": "\n".join(method(workspace, signature) for signature in (
                "static void attachPreview(Context caller, Intent intent)",
                "static void copyPreview(Intent source, Intent target)",
                preview_factory, "private void refreshPreview()", "private void publish()")),
            "$CONTROLS": "\n".join(member_class(name) for name in
                ("HomeMenuSettings", "HomeMenuVersion", "HomeMenuPreferences")),
        }
        source = (ROOT / "tests/analysis/QuickMenuCatalogVisitProbe.java.in").read_text()
        for marker, replacement in substitutions.items():
            source = source.replace(marker, replacement)
        with tempfile.TemporaryDirectory(prefix="mimikko-m167-") as folder:
            probe = Path(folder, "QuickMenuCatalogVisitProbe.java")
            probe.write_text(source)
            result = subprocess.run(["java", str(probe)], capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
