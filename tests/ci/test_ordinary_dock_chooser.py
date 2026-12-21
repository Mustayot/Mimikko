"""Exercise the actual M150 chooser and live Home button with Android view doubles."""
from pathlib import Path
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"
RES = ROOT / "app/src/main/res"
A = "{http://schemas.android.com/apk/res/android}"


class OrdinaryDockChooserTest(unittest.TestCase):
    def test_ordinary_chooser_and_live_home(self):
        with tempfile.TemporaryDirectory() as work:
            probe = Path(work, "OrdinaryDockChooserProbe.java")
            source = ROOT.joinpath("tests/analysis/OrdinaryDockChooserProbe.java.in").read_text()
            patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
            hotseat = patch.split("diff --git a/src/com/android/launcher3/Hotseat.java ", 1)[1]
            line = next(line[1:].strip() for line in hotseat.split("diff --git ", 1)[0].splitlines()
                        if line.startswith("+") and "DockButton.bind(allAppsButton, " in line)
            source = source.replace("$HOTSEAT_BIND", line)
            for name in ("DockChooser", "DockButton", "DockSelection"):
                production = JAVA.joinpath(f"{name}.java").read_text()
                source += "\n" + production[production.index(f"final class {name}"):]
            probe.write_text(source)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                            probe, JAVA / "DockIcons.java", JAVA / "DesktopIconSizing.java"],
                           check=True, timeout=40)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.OrdinaryDockChooserProbe"],
                           check=True, timeout=30)

    def test_direct_settings_row_and_standalone_art(self):
        tools = (JAVA / "DesktopTools.java").read_text()
        self.assertIn("dockChooser.open(() -> pickLocalDocument(DOCK_ART));", tools)
        for kind in (0, 1, 2, 4):
            art = ET.parse(RES / "drawable" / f"launcher_dock_icon_{kind}.xml").getroot()
            self.assertEqual("vector", art.tag)
            self.assertEqual("172" if kind == 0 else "180", art.get(A + "viewportWidth"))
            self.assertEqual("165" if kind == 0 else "180", art.get(A + "viewportHeight"))
            self.assertTrue(all(path.get(A + "pathData") for path in art.findall("path")))
        for locale in ("values", "values-zh-rCN"):
            strings = ET.parse(RES / locale / "dock_icon.xml").getroot()
            self.assertTrue(strings.findtext("string[@name='dock_icon_import']"))


if __name__ == "__main__":
    unittest.main()
