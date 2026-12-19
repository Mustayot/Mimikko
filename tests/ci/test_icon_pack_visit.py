"""Ordinary M150 icon-pack flow using the actual dialog owner and synthetic installed packs."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"
INPUT = ROOT / "tests/analysis/IconPackVisitProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "Java compiler and runtime required")
class IconPackVisitTest(unittest.TestCase):
    def test_ordinary_row_tracks_pack_and_returns_only_from_home(self):
        tools = (SRC / "DesktopTools.java").read_text(encoding="utf-8")
        self.assertIn("iconPacks.bind(", tools, "M150 never binds the committed pack label")
        self.assertIn("case ICON_PACK:\n                iconPacks.choose();", tools)
        self.assertIn("context instanceof Launcher", tools)
        self.assertIn("!isTaskRoot()", tools)
        self.assertIn("iconPacks.pause();", tools)
        for qualifier in ("values", "values-zh-rCN"):
            resource = ET.parse(ROOT / "app/src/main/res" / qualifier / "icon_packs.xml")
            self.assertIsNotNone(resource.find("./string[@name='launcher_icon_pack_applied']"))

    def test_exact_dialog_and_async_owner(self):
        source = (SRC / "IconPackSettings.java").read_text(encoding="utf-8")
        body = source[source.index("final class IconPackSettings"):]
        with tempfile.TemporaryDirectory() as temp:
            fixture = Path(temp) / "IconPackVisitProbe.java"
            tools = (SRC / "DesktopTools.java").read_text(encoding="utf-8")
            start = tools.index("    private void returnFromIconPack() {")
            stop = tools.index("\n    }", start) + len("\n    }")
            code = INPUT.read_text(encoding="utf-8").replace("$NATIVE", "static " + body)
            fixture.write_text(code.replace("$RETURN", tools[start:stop]), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                            str(fixture)], check=True)
            subprocess.run(["java", "-cp", temp, "com.android.launcher3.IconPackVisitProbe"],
                           check=True)
