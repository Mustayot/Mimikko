"""M150 to M268: live controls, original overlay mapping and ordinary-build isolation."""
from pathlib import Path
import hashlib
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"
RES = ROOT / "app/src/main/res"
LEGACY = ROOT / "archived/decoded/res"


class HomeTintPanelTest(unittest.TestCase):
    def test_menu_and_tools_route_to_the_same_activity_panel(self):
        source = (JAVA / "DesktopTools.java").read_text(encoding="utf-8")
        self.assertRegex(source, r"case EYE_COMFORT:\s+openPanel\(HOME_TINT\);\s+break;")
        self.assertIn("tool(R.string.tint_title, () -> openPanel(HOME_TINT))", source)
        self.assertRegex(source, r"if \(tint\) \{\s+tintPanel = new HomeTintSettings\(this, body\);")
        self.assertIn("if (tintPanel != null) tintPanel.resume();", source)
        self.assertIn("if (tintPanel != null) tintPanel.close();", source)
        self.assertIn("if (tintPanel != null) tintPanel.pause();", source)
        self.assertIn("if (tintPanel != null) tintPanel.windowFocusChanged(focused);", source)
        setup = source.split("    private void render() {", 1)[1]
        self.assertLess(setup.index("tintPanel.close()"), setup.index("body.removeAllViews()"))
        self.assertNotIn("SYSTEM_ALERT_WINDOW", (RES.parent / "AndroidManifest.xml").read_text())

    def test_original_mode_mapping_and_bilingual_summary(self):
        en, zh = [ET.parse(RES / lang / "home_tint.xml") for lang in ("values", "values-zh-rCN")]
        self.assertEqual({x.get("name") for x in en.findall("string")},
                         {x.get("name") for x in zh.findall("string")})
        strings = ET.parse(LEGACY / "values/strings.xml")
        for key, original in (("title", "jr"), ("temperature", "jp"), ("temperature_summary", "jq"),
                              ("strength", "jo"), ("dim", "jn"), ("amber", "jv"),
                              ("green", "jw"), ("slate", "jx"), ("sky", "jy")):
            self.assertEqual(zh.findtext(f"string[@name='tint_{key}']"),
                             strings.findtext(f"string[@name='{original}']"))
        art = (ROOT / "app/local-settings-art.gradle").read_text(encoding="utf-8")
        for name in ("u2", "u3", "u4", "u5", "fk", "al", "ic_launcher_setting_eye_shield_28dp",
                     "ic_launcher_setting_tip_28dp", "ic_launcher_tip_btn_delete_14dp"):
            card = name.startswith("u")
            path = LEGACY / ("drawable-xxhdpi" if card else "drawable") / (name + (".png" if card else ".xml"))
            digest = hashlib.sha256(path.read_bytes()).hexdigest()
            self.assertIn(f"{name}: '{digest}'", art)
            if card:
                self.assertEqual(en.findtext(f"item[@name='tint_card_{name}']"), "@android:color/transparent")
        self.assertIn("new File(res, 'drawable-xxhdpi')", art)

    def test_slider_uses_the_donor_row_relationships(self):
        donor = ET.parse(LEGACY / "layout/kf.xml").getroot()
        target = ET.parse(RES / "layout/desktop_sizing_slider.xml").getroot()
        android = "{http://schemas.android.com/apk/res/android}"
        self.assertEqual((donor.tag, target.tag), ("RelativeLayout", "RelativeLayout"))
        self.assertEqual(donor.attrib[android + "minHeight"].replace(".0dip", "dp"),
                         target.attrib[android + "minHeight"])
        caption, value, seek = list(target)
        old_caption, old_value, old_seek = list(donor)
        self.assertEqual([v.tag for v in target], [v.tag for v in donor])
        for row, title, percent, bar in ((target, caption, value, seek),
                                         (donor, old_caption, old_value, old_seek)):
            with self.subTest(layout=row.attrib[android + "minHeight"]):
                self.assertEqual(percent.attrib[android + "layout_below"],
                                 title.attrib[android + "id"].replace("@+", "@"))
                self.assertEqual(bar.attrib[android + "layout_below"],
                                 title.attrib[android + "id"].replace("@+", "@"))
                self.assertEqual(bar.attrib[android + "layout_toEndOf"],
                                 percent.attrib[android + "id"].replace("@+", "@"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_original_and_ordinary_panel_callbacks_and_reopen(self):
        probe = (ROOT / "tests/analysis/HomeTintPanelProbe.java.in").read_text(encoding="utf-8")
        for name, marker in (("HomeTint", "$TINT"), ("HomeTintSettings", "$PANEL")):
            java = (JAVA / (name + ".java")).read_text(encoding="utf-8")
            probe = probe.replace(marker, java[java.index("final class " + name):])
        flags = (JAVA / "DesktopSnapshot.java").read_text(encoding="utf-8")
        warm = re.search(r"static final int WARM = (\d+);", flags)
        self.assertIsNotNone(warm)
        probe = probe.replace("$WARM", warm[1])
        resources = []
        for kind in ("id", "string", "drawable", "bool", "layout"):
            names = sorted(set(re.findall(rf"R\.{kind}\.(\w+)", probe)))
            values = " ".join(f"static final int {name} = {i};" for i, name in enumerate(names, 1))
            resources.append("static class " + kind + " {" + values + "}")
        with tempfile.TemporaryDirectory() as temp:
            source = Path(temp) / "HomeTintPanelProbe.java"
            source.write_text(probe.replace("$RESOURCES", "static class R {" + "".join(resources) + "}"),
                              encoding="utf-8")
            subprocess.run(["java", str(source)], check=True, timeout=30)
