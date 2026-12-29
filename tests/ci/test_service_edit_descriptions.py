"""Replay M147's production row descriptions in Added and Available."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
JAVA = APP / "java/org/mimikko/launcher/assistant"


class ServiceEditDescriptionsTest(unittest.TestCase):
    def test_each_description_is_localized_and_distinct(self):
        keys = {"user", "daily", "news", "wallpaper", "bangumi", "schedule", "offline"}
        for locale in ("values", "values-zh-rCN"):
            with self.subTest(locale=locale):
                table = ET.parse(APP / "res" / locale / "service_strings.xml")
                lines = [table.findtext(f"string[@name='service_grid_desc_{key}']") for key in keys]
                self.assertTrue(all(line and line.strip() for line in lines))
                self.assertEqual(len(set(lines)), len(keys))

    def test_anime_description_only_names_the_destination(self):
        # The current Anime Center has status and empty states, not a browsable catalog.
        for locale, expected in (("values", "Open the anime center"), ("values-zh-rCN", "打开番剧中心")):
            with self.subTest(locale=locale):
                table = ET.parse(APP / "res" / locale / "service_strings.xml")
                self.assertEqual(table.findtext("string[@name='service_grid_desc_bangumi']"), expected)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_provider_description_survives_recycling_in_both_sections(self):
        text = (JAVA / "ServiceEditor.java").read_text(encoding="utf-8")
        start = text.index("    private void bindCard(")
        owner = text[start:text.index("    private int editorIcon(", start)]
        fixture = (ROOT / "tests/analysis/ServiceEditDescriptionsProbe.java.in").read_text(encoding="utf-8")
        fixture = fixture.replace("/* OWNER_METHODS */", owner)
        resources = []
        for kind in ("id", "string", "drawable"):
            names = sorted(set(re.findall(rf"R\.{kind}\.(\w+)", fixture)))
            fields = " ".join(f"static final int {name} = {i};" for i, name in enumerate(names, 1))
            resources.append(f"static class {kind} {{ {fields} }}")
        fixture = fixture.replace("/* RESOURCES */", "static class R {" + " ".join(resources) + "}")
        with tempfile.TemporaryDirectory() as tmp:
            source = Path(tmp) / "ServiceEditDescriptionsProbe.java"
            source.write_text(fixture, encoding="utf-8")
            compiled = ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, source]
            subprocess.run(compiled + [JAVA / (name + ".java")
                                       for name in ("ServiceGrid", "ServiceEditSession")],
                           check=True, timeout=30)
            for added in ("true", "false"):
                with self.subTest(added=added):
                    subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.assistant.ServiceEditDescriptionsProbe",
                                    added], check=True, timeout=15)
