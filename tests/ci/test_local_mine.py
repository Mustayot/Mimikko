"""P9 guest Mine: original static inputs and the maintained Activity's host lifecycle."""
from pathlib import Path
import hashlib
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
MAIN = ROOT / "app/src/main"
JAVA = MAIN / "java/org/mimikko/launcher"
LEGACY = ROOT / "archived/decoded/res"
ANDROID = "{http://schemas.android.com/apk/res/android}"


class LocalMineTest(unittest.TestCase):
    def test_guest_entry_is_private_and_refreshes_at_p9(self):
        manifest = ET.parse(MAIN / "AndroidManifest.xml")
        activity = manifest.find(".//activity[@{}name='org.mimikko.launcher.LocalMineActivity']".format(ANDROID))
        self.assertIsNotNone(activity)
        self.assertEqual(activity.get(ANDROID + "exported"), "false")
        self.assertIsNone(activity.find("intent-filter"))
        xml = ET.parse(MAIN / "res/layout/service_user.xml")
        label = xml.find(f".//org.mimikko.launcher.ServiceIdentityLabel[@{ANDROID}id='@+id/service_login']")
        self.assertIsNotNone(label)
        self.assertEqual(label.get(ANDROID + "text"), "@string/local_mine_guest")
        source = (JAVA / "ServiceIdentityLabel.java").read_text(encoding="utf-8")
        self.assertIn("if (focused && isAttachedToWindow()) refresh();", source)
        self.assertIn("setText(LocalMineActivity.serviceLabel(getContext()));", source)

    def test_bilingual_card_and_private_art_bindings(self):
        values = [ET.parse(MAIN / f"res/{lang}/local_mine.xml")
                  for lang in ("values", "values-zh-rCN")]
        self.assertEqual({x.get("name") for x in values[0].findall("string")},
                         {x.get("name") for x in values[1].findall("string")})
        classic = ET.parse(LEGACY / "values/strings.xml")
        self.assertEqual(values[1].findtext("string[@name='local_mine_edit']"),
                         classic.findtext("string[@name='sm']"))
        script = (ROOT / "app/local-mine-art.gradle").read_text(encoding="utf-8")
        for name, path in (("mine_default_avatar.png", "drawable-xxhdpi/tx.png"),
                           ("mine_header_art.png", "drawable-xxhdpi/a28.png"),
                           ("mine_profile_icon.xml", "drawable/hy.xml")):
            digest = hashlib.sha256((LEGACY / path).read_bytes()).hexdigest()
            self.assertRegex(script, rf"'{re.escape(name)}'\)\.bytes = frozen\("
                                    rf"'{re.escape(path)}',\s*'{digest}'\)")
        build = (ROOT / "app/build.gradle").read_text(encoding="utf-8")
        self.assertNotIn("local-mine-art.gradle", build)
        self.assertIn("apply from: 'local-mine-art.gradle'",
                      (ROOT / "app/local-settings-art.gradle").read_text(encoding="utf-8"))

    def test_m188_guest_details_use_original_order_and_bounded_native_input(self):
        form = ET.parse(MAIN / "res/layout/launcher_info.xml").getroot()
        available = [v.get(ANDROID + "id") for v in form.iter()]
        gender = "@+id/launcher_info_gender"
        self.assertIn(gender, available, "the M188 local profile does not expose gender selection")
        self.assertLess(available.index(gender), available.index("@+id/launcher_info_career"))
        intro = form.find(".//EditText[@{}id='@id/launcher_info_introduction']".format(ANDROID))
        self.assertIsNotNone(intro, "the M188 introduction field is missing")
        donor = ET.parse(LEGACY / "layout/c0.xml").find(".//EditText[@{}id='@id/iw']".format(ANDROID))
        for key in ("maxLength", "minLines", "inputType"):
            self.assertEqual(intro.get(ANDROID + key), donor.get(ANDROID + key))
        expected = ET.parse(LEGACY / "values/strings.xml")
        actual = ET.parse(MAIN / "res/values-zh-rCN/launcher_info.xml")
        for actual_key, donor_key in (("gender_title", "l3"), ("introduction", "ox"), ("introduction_hint", "oy")):
            self.assertEqual(actual.findtext("string[@name='launcher_info_" + actual_key + "']"),
                             expected.findtext("string[@name='" + donor_key + "']"))

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_activity_owner_uses_real_profile_model(self):
        probe = (ROOT / "tests/analysis/LocalMineProbe.java.in").read_text(encoding="utf-8")
        for name, declaration, marker in (("LauncherInfo", "final class ", "$INFO"),
                                           ("LocalMineActivity", "public final class ", "$ACTIVITY")):
            source = (JAVA / (name + ".java")).read_text(encoding="utf-8")
            probe = probe.replace(marker, source[source.index(declaration + name):])
        classes = []
        for kind in ("id", "layout", "string", "drawable"):
            names = sorted(set(re.findall(rf"R\.{kind}\.(\w+)", probe)))
            fields = " ".join(f"static final int {name} = {i};" for i, name in enumerate(names, 1))
            classes.append(f"static class {kind} {{ {fields} }}")
        with tempfile.TemporaryDirectory() as work:
            source = Path(work) / "LocalMineProbe.java"
            source.write_text(probe.replace("$RESOURCES", "static class R {" + "".join(classes) + "}"),
                              encoding="utf-8")
            subprocess.run(["java", str(source)], check=True, timeout=30)
