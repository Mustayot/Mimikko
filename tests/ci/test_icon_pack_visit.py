"""Ordinary M150 icon-pack flow using the actual dialog owner and synthetic installed packs."""
from pathlib import Path
import re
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

    def test_chooser_title_is_separate_from_the_settings_row(self):
        resources = ROOT / "app/src/main/res"
        zh = ET.parse(resources / "values-zh-rCN/icon_packs.xml")
        original = ET.parse(ROOT / "archived/decoded/res/values/strings.xml")
        current = zh.findtext("string[@name='launcher_icon_pack_choose']")
        self.assertEqual(current, original.findtext("string[@name='oh']"))
        self.assertNotEqual(current, zh.findtext("string[@name='launcher_icon_pack']"))

    def test_alias_families_use_exact_original_rows(self):
        donor = ET.parse(ROOT / "archived/decoded/res/xml/p.xml").getroot()
        expected = {}
        for row in donor.findall("cns"):
            expected.setdefault(row.get("name"), []).append(row.get("cn"))
        source = (SRC / "IconPackSystemAliases.java").read_text(encoding="utf-8")
        families = re.findall(r'private static final String\[\] (\w+) = \{(.*?)\};', source, re.S)
        maintained = {name: re.findall(r'"([^"]+)"', body) for name, body in families}
        self.assertEqual(len(donor.findall("cns")), 31)
        self.assertEqual(maintained, expected)
        self.assertIn("firstMapped(calendars, CALENDAR);", source)
        self.assertNotIn("getIdentifier(", source)
        self.assertNotIn("getPackageManager(", source)
        session = (SRC / "IconPackSession.java").read_text(encoding="utf-8")
        self.assertIn('if (!personal || pack == null || !affects(current, component)) return stock;', session)
        self.assertIn('"|local-iconpack:2:"', session)
        self.assertIn('current.pack.render(component, current.day, resources, stock) : stock.get();', session)

    def test_exact_dialog_and_async_owner(self):
        source = (SRC / "IconPackSettings.java").read_text(encoding="utf-8")
        body = source[source.index("final class IconPackSettings"):]
        with tempfile.TemporaryDirectory() as temp:
            fixture = Path(temp) / "IconPackVisitProbe.java"
            tools = (SRC / "DesktopTools.java").read_text(encoding="utf-8")
            start = tools.index("    private void returnFromIconPack() {")
            stop = tools.index("\n    }", start) + len("\n    }")
            code = INPUT.read_text(encoding="utf-8").replace("$NATIVE", "static " + body)
            layout = (SRC / "LayoutPreference.java").read_text(encoding="utf-8")
            focus = re.search(r"    static boolean ownsFocus\(View control\) \{.*?\n    \}", layout, re.S)
            self.assertIsNotNone(focus)
            code = code.replace("$FOCUS", "static class LayoutPreference {\n" + focus.group() + "\n}")
            fixture.write_text(code.replace("$RETURN", tools[start:stop]), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                            str(fixture)], check=True)
            for mode in ("covered-discovery", "covered-choice", "outside-cancel", "full"):
                with self.subTest(mode=mode):
                    run = subprocess.run(["java", "-cp", temp, "com.android.launcher3.IconPackVisitProbe", mode],
                                         text=True, capture_output=True, timeout=35)
                    self.assertEqual(run.returncode, 0, run.stderr)

    def test_aliases_follow_real_cache_session_on_reopen_and_pack_removal(self):
        doubles = {
            "SharedPreferences.java": """package android.content;
public class SharedPreferences {
    private String selected = "";
    public String getString(String key, String fallback) { return selected; }
    public SharedPreferences edit() { return this; }
    public SharedPreferences putString(String key, String name) { selected = name; return this; }
    public void apply() {}
}""",
            "PackageManager.java": """package android.content.pm;
public class PackageManager { public boolean installed = true, datesReadable = true; }""",
            "Resources.java": "package android.content.res; public class Resources {}",
            "Drawable.java": """package android.graphics.drawable;
public class Drawable { public final int art; public Drawable(int art) { this.art=art; } }""",
            "IconPackAliasCacheProbe.java": (ROOT / "tests/analysis/IconPackAliasCacheProbe.java.in")
                .read_text(encoding="utf-8"),
        }
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            for name, source in doubles.items():
                (work / name).write_text(source, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                            "-target", "8", "-Xlint:-options", "-d", work,
                            SRC / "IconPackSession.java", SRC / "IconPackSystemAliases.java",
                            *[work / name for name in doubles]], check=True)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.IconPackAliasCacheProbe"], check=True)
