"""Source-wired M128 → M145 → M146 and actual Java search-visit controls; not an APK run."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
SRC = APP / "java/org/mimikko/launcher/bangumi"
A = "{http://schemas.android.com/apk/res/android}"


class BangumiJourneyTest(unittest.TestCase):
    def test_private_routes_and_resource_linkage(self):
        activities = ET.parse(APP / "AndroidManifest.xml").findall("./application/activity")
        layouts = {name: ET.parse(APP / f"res/layout/bangumi_{name}.xml")
                   for name in ("center", "search")}
        ids = {el.get(A+"id","").removeprefix("@+id/") for tree in layouts.values()
               for el in tree.iter()}
        localized = [ET.parse(APP / f"res/{folder}/bangumi.xml").getroot()
                     for folder in ("values", "values-zh-rCN")]
        names = [{el.get("name") for el in xml} for xml in localized]
        self.assertEqual(*names)
        for xml in localized:
            self.assertEqual(7, len(xml.findall('./string-array/item')))
        for name, layout in (("BangumiCenterActivity","center"), ("BangumiSearchActivity","search")):
            defs = [a for a in activities if a.get(A+"name") == "org.mimikko.launcher.bangumi."+name]
            self.assertEqual(len(defs), 1)
            self.assertEqual(defs[0].get(A+"exported"), "false")
            self.assertIsNone(defs[0].find("intent-filter"))
            self.assertFalse({A+"process", A+"launchMode", A+"allowTaskReparenting"} & defs[0].attrib.keys())
            if name == "BangumiCenterActivity":
                affinity = "${applicationId}.bangumi"
                self.assertEqual([node for node in activities if node.get(A+"taskAffinity") == affinity], defs)
            else:
                self.assertNotIn(A+"taskAffinity", defs[0].attrib)
            code = (SRC / (name+".java")).read_text()
            self.assertIn(f"setContentView(R.layout.bangumi_{layout})", code)
            self.assertTrue(set(re.findall(r"R\.id\.(\w+)", code)) <= ids)
            self.assertTrue(set(re.findall(r"R\.string\.(\w+)", code)) <= names[0])
        for tree in layouts.values():
            for el in tree.iter():
                for val in el.attrib.values():
                    if val.startswith("@string/"):
                        self.assertIn(val[8:], names[0])
        center = (SRC / "BangumiCenterActivity.java").read_text()
        self.assertIn('getIntExtra("which_tab", 0) == 1 ? 1 : 0', center)
        self.assertIn('show(R.id.bangumi_search_open, !follows)', center)
        self.assertIn('startActivity(new Intent(this, BangumiSearchActivity.class))', center)
        self.assertIn('shelf.noLocalFollows()', center)
        shelf = (SRC / "BangumiShelf.java").read_text()
        self.assertIn('ids != null && ids.isEmpty()', shelf)
        self.assertIn('getSharedPreferences("bangumi", Context.MODE_PRIVATE)', shelf)
        self.assertNotIn('getDefaultSharedPreferences', shelf)
        self.assertNotIn('INTERNET', (APP / "AndroidManifest.xml").read_text())
        self.assertFalse(any(term in path.read_text() for path in SRC.glob("*.java")
                             for term in ("http://", "https://", "WebView", "ACTION_VIEW")))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_java_history_lifecycle(self):
        with tempfile.TemporaryDirectory() as temp:
            tmp = Path(temp)
            probe = tmp / "BangumiHistoryProbe.java"
            probe.write_text((ROOT / "tests/analysis/BangumiHistoryProbe.java.in").read_text())
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                            "-d", temp, str(SRC/"BangumiHistory.java"), str(probe)], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.bangumi.BangumiHistoryProbe"],
                           check=True)
