"""M217/M220: validate the visible route and its private L3 template identities."""
import hashlib
from pathlib import Path
import re
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
RES = ROOT / "app/src/main/res"
L3 = ROOT / "archived/decoded/res"
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
A = "{http://schemas.android.com/apk/res/android}"


class RosterSurfaceTest(unittest.TestCase):
    def test_persistent_actions_only_in_task_list(self):
        screen = RES / "layout/roster_home.xml"
        self.assertTrue(screen.is_file(), "M217 still scrolls New task + Calendar away with the roster")
        layout = ET.parse(screen).getroot()
        toolbar, area = layout
        scroll, add = area
        self.assertIsNotNone(toolbar.find(f".//*[@{A}id='@+id/roster_open_calendar']"))
        self.assertEqual(scroll.tag, "ScrollView")
        # Native hierarchy state only restores an identified scroll owner.
        self.assertEqual(scroll.get(A + "id"), "@+id/roster_scroll")
        self.assertEqual(len(layout.findall(f".//*[@{A}id='@+id/roster_scroll']")), 1)
        self.assertEqual(scroll[0].get(A + "id"), "@+id/roster_entries")
        self.assertEqual(add.get(A + "contentDescription"), "@string/roster_new")
        source = ET.parse(L3 / "layout/bd.xml").getroot()
        self.assertEqual(source[1].get(A + "visibility", "visible"), "visible")
        self.assertEqual(source[1].get("{http://schemas.android.com/apk/res-auto}tp"), "@drawable/f0")
        self.assertEqual(ET.parse(L3 / "layout/bc.xml").getroot().find(
            f".//*[@{A}id='@id/a3k']").get(A + "visibility"), "gone")
        for old, new, field in ((source[0], scroll, "paddingBottom"),
                                (source[1], add, "layout_marginBottom")):
            self.assertEqual(old.get(A + field).replace(".0dip", "dp"), new.get(A + field))
        self.assertEqual(add.get(A + "layout_marginEnd"), "20dp")
        self.assertEqual(add.get(A + "layout_gravity"), "bottom|end")
        owner = (PLANNER / "PlannerActivity.java").read_text(encoding="utf-8")
        self.assertIn("setContentView(R.layout.roster_home)", owner)
        self.assertIn("rosterView.bind(", owner)

    def test_exact_template_art_order_and_private_boundary(self):
        script = (ROOT / "app/local-classic.gradle").read_text(encoding="utf-8")
        self.assertIn("def rosterArt = [", script)
        pins = re.findall(r"'(\w+)': '([a-f0-9]{64})'", script.split("def rosterArt = [")[1].split("]")[0])
        decoded = L3.parent / "smali_classes2/com/mimikko/mimikkoui/schedule_library"
        public = {row.get("id"): row.get("name") for row in ET.parse(L3 / "values/public.xml").getroot()}
        labels = {row.get("name"): row.text for row in ET.parse(L3 / "values/strings.xml").getroot()}
        source = (ROOT / "reference/source/com/mimikko/mimikkoui/schedule_library/enums/ScheduleType.java"
                  ).read_text(encoding="utf-8")
        identities = re.findall(r"^    (\w+)\(R.drawable\.(\w+), R.string.\w+, R.string\.(\w+),", source, re.M)[:12]
        self.assertEqual(len(identities), 12)
        fields = {}
        for kind in ["drawable", "string"]:
            fields.update(re.findall(r"final (\w+):I = (0x[0-9a-f]+)",
                                     (decoded / f"R${kind}.smali").read_text(encoding="utf-8")))
        self.assertEqual([key for key, _ in pins], [public[fields[icon]] for _, icon, _ in identities])
        actual = (PLANNER / "Roster.java").read_text(encoding="utf-8").split("enum Template {")[1].split(";")[0]
        self.assertEqual(re.findall(r"(\w+)\(", actual), [key for key, _, _ in identities])
        zh = ET.parse(RES / "values-zh-rCN/roster.xml").getroot()
        self.assertEqual([node.text for node in zh.findall("string-array[@name='roster_templates']/item")],
                         [labels[public[fields[label]]] for _, _, label in identities])
        for name, digest in pins:
            self.assertEqual(hashlib.sha256((L3 / f"drawable/{name}.xml").read_bytes()).hexdigest(), digest)
        self.assertIn(hashlib.sha256((L3 / "drawable/f0.xml").read_bytes()).hexdigest(), script)
        self.assertEqual(ET.parse(RES / "values/roster.xml").getroot().findtext(
            "array[@name='roster_art']/item"), "@null")
