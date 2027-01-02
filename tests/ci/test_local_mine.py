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

    def test_original_local_profile_icons_are_pinned_and_opt_in(self):
        donor = ET.parse(LEGACY / "layout/c0.xml").getroot()
        local = ET.parse(MAIN / "res/layout/launcher_info.xml").getroot()
        legacy_app = "{http://schemas.android.com/apk/res-auto}"
        script = (ROOT / "app/local-mine-art.gradle").read_text()
        bindings = (("qv", "gv", "profile_name_icon", "launcher_info_name_icon_label", "tp"),
                    ("pe", "gx", "profile_gender_icon", "launcher_info_gender", "io"),
                    ("pg", "h1", "profile_region_icon", "launcher_info_region", "io"),
                    ("pd", "gu", "profile_career_icon", "launcher_info_career", "io"),
                    ("pc", "gs", "profile_birthday_icon", "launcher_info_birthday", "io"),
                    ("pf", "jj", "profile_introduction_icon", "launcher_info_introduction_icon_label", "io"))
        skin = (MAIN / "java/com/android/launcher3/PrivatePageSkin.java").read_text()
        stock = ET.parse(MAIN / "res/values/private_skin_icons.xml")
        self.assertEqual("false", stock.find("bool[@name='private_skin_original_icons']").text)
        for legacy, drawable, output, row, attribute in bindings:
            source = donor.find(f".//*[@{ANDROID}id='@id/{legacy}']")
            self.assertEqual("@drawable/" + drawable, source.get(legacy_app + attribute))
            self.assertIsNotNone(local.find(f".//*[@{ANDROID}id='@+id/{row}']"))
            digest = hashlib.sha256((LEGACY / f"drawable/{drawable}.xml").read_bytes()).hexdigest()
            self.assertIn(f"{output}: ['{drawable}', '{digest}']", script)
            self.assertIn(f"R.drawable.{output}", skin)
            self.assertEqual("@android:color/transparent", stock.find(f"item[@name='{output}']").text)
            self.assertFalse((MAIN / f"res/drawable/{output}.xml").exists())
        self.assertIn('if (original)', skin)
        self.assertNotIn("item_register_date", skin)
        self.assertNotIn("item_user_title", skin)

    def test_original_assistant_row_icons_are_pinned_and_opt_in(self):
        donor = ET.parse(LEGACY / "layout/ax.xml").getroot()
        source = (ROOT / "reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java").read_text()
        script = (ROOT / "app/local-mine-art.gradle").read_text()
        stock = ET.parse(MAIN / "res/values/private_skin_icons.xml")
        skin = (MAIN / "java/com/android/launcher3/PrivatePageSkin.java").read_text()
        for row, stem, name in (("ud","f3","role"),("ue","dg","outfit"),("uf","dh","color"),
                                ("uk","l6","level"),("uj","gl","language"),("ul","l7","salutation"),
                                ("ui","eg","settings")):
            icon = "assistant_profile_" + name + "_icon"
            element = donor.find(f".//*[@{ANDROID}id='@id/{row}']")
            self.assertEqual("@drawable/" + stem, element.get("{http://schemas.android.com/apk/res-auto}io"))
            digest = hashlib.sha256((LEGACY / f"drawable/{stem}.xml").read_bytes()).hexdigest()
            self.assertIn(f"{icon}: ['{stem}', '{digest}']", script)
            self.assertIn(f"R.drawable.{icon}", skin)
            self.assertEqual("@android:color/transparent", stock.find(f"item[@name='{icon}']").text)
            self.assertFalse((MAIN / f"res/drawable/{icon}.xml").exists())
        self.assertEqual(source.count(".setIconViewColor(i);"), 7)
        self.assertIn("this.dgS.setDrawableTint(i);", source)
        self.assertIn("this.dgT.setDrawableTint(i);", source)

    def test_theme_card_follows_original_mine_route_order(self):
        donor = (ROOT / "reference/source/com/mimikko/user/function/main/a.java").read_text(encoding="utf-8")
        self.assertLess(donor.index('"/user/skin/seleted"'), donor.index('"/user/feedback"'))
        self.assertIn("atr.XL().eA(item.path).o(this.mContext, 300);", donor)
        mine = ET.parse(MAIN / "res/layout/local_mine.xml")
        children = [node.get(ANDROID + "id") for node in mine.iter()]
        self.assertLess(children.index("@+id/local_mine_theme"), children.index("@+id/local_mine_feedback"))
        card = mine.find(f".//Button[@{ANDROID}id='@+id/local_mine_theme']")
        self.assertIsNotNone(card)
        self.assertEqual(card.get(ANDROID + "text"), "@string/service_grid_skin")
        for locale in ("values", "values-zh-rCN"):
            strings = ET.parse(MAIN / f"res/{locale}/service_strings.xml")
            self.assertTrue(strings.findtext("string[@name='service_grid_skin']"))
        manifest = ET.parse(MAIN / "AndroidManifest.xml")
        selector = manifest.find(f".//activity[@{ANDROID}name='com.android.launcher3.DesktopTools']")
        self.assertIsNotNone(selector)
        self.assertEqual(selector.get(ANDROID + "exported"), "false")

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_activity_owner_uses_real_profile_model(self):
        probe = (ROOT / "tests/analysis/LocalMineProbe.java.in").read_text(encoding="utf-8")
        for name, declaration, marker in (("LauncherInfo", "final class ", "$INFO"),
                                           ("LocalMineActivity", "public final class ", "$ACTIVITY")):
            source = (JAVA / (name + ".java")).read_text(encoding="utf-8")
            probe = probe.replace(marker, source[source.index(declaration + name):])
        desktop = (MAIN / "java/com/android/launcher3/DesktopTools.java").read_text(encoding="utf-8")
        start = desktop.index("    public static boolean openSettingsTheme(")
        opener = desktop[start:desktop.index("\n    }", start) + len("\n    }")]
        extra = re.search(r"private static final String SETTINGS_THEME = [^;]+;", desktop)
        self.assertIsNotNone(extra)
        probe = probe.replace("$THEME", extra.group(0) + "\n" + opener)
        classes = []
        for kind in ("id", "layout", "string", "drawable"):
            names = sorted(set(re.findall(rf"R\.{kind}\.(\w+)", probe)))
            fields = " ".join(f"static final int {name} = {i};" for i, name in enumerate(names, 1))
            classes.append(f"static class {kind} {{ {fields} }}")
        with tempfile.TemporaryDirectory() as work:
            source = Path(work) / "LocalMineProbe.java"
            source.write_text(probe.replace("$RESOURCES", "static class R {" + "".join(classes) + "}"),
                              encoding="utf-8")
            for route in ((), ("theme",)):
                with self.subTest(route=route):
                    subprocess.run(["java", str(source), *route], check=True, timeout=30)
