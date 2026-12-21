"""Exercise the real M221 bottom-sheet implementation against small Android doubles."""
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
HARNESS = ROOT / "tests/analysis/ScheduleDateTimeSheetProbe.java.in"


class ScheduleDateTimeSheetTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_bounds_staging_focus_and_cancel_of_the_actual_sheet(self):
        src = (JAVA / "ScheduleDateTimeSheet.java").read_text(encoding="utf-8")
        src = re.sub(r"(?m)^import (?:android\.[^;]+|com\.android\.launcher3\.R);\n", "", src)
        src = re.sub(r"(?m)^import static android\.[^;]+;\n", "", src)
        src = src.replace("android.R.string.ok", "0").replace("android.os.Build.VERSION.SDK_INT", "35")
        ids = sorted(set(re.findall(r"R\.string\.(\w+)", src)))
        pyroot = ROOT / "app/src/main/res"
        for lang in ("values", "values-zh-rCN"):
            strings = ET.parse(pyroot / lang / "schedule_form.xml").getroot()
            self.assertTrue(all(strings.findtext(f"string[@name='{name}']") for name in ids))
        src = src.replace("    final AlertDialog dialog;", """    private static final int
            MATCH_PARENT=-1, WRAP_CONTENT=-2, SCROLL_STATE_IDLE=0;
    final AlertDialog dialog;""")
        resources = "class R { static class string { " + " ".join(
            f"static final int {name}={i};" for i, name in enumerate(ids, 1)) + " } }"
        probe = HARNESS.read_text(encoding="utf-8").replace("$RESOURCES", resources)
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            target = root / "ScheduleDateTimeSheet.java"
            target.write_text(src, encoding="utf-8")
            tests = root / "ScheduleDateTimeSheetProbe.java"
            tests.write_text(probe, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            target, tests], check=True)
            subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.planner.ScheduleDateTimeSheetProbe"],
                           check=True)
