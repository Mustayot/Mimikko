"""Check original M188 IDs and the real local Region adapter with a synthetic city feed."""
from pathlib import Path
import importlib.util
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/assistant"


def body(file, start):
    source = (APP / (file + ".java")).read_text(encoding="utf-8")
    return source[source.index(start):]


def method(source, signature):
    start = source.index("    " + signature)
    end = source.index("\n    }", start) + len("\n    }")
    return source[start:end]


class ProfileIdentityTest(unittest.TestCase):
    def test_donor_uses_city_result_and_two_localized_gender_options(self):
        activity = (ROOT / "reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java").read_text()
        self.assertIn("CityPickerActivity.class), dug", activity)
        self.assertIn("i2 == -1 && i == dug", activity)
        self.assertIn('intent.getStringExtra("picked_city")', activity)
        self.assertIn("arrayList.add(getString(bic.m.gender_male))", activity)
        self.assertIn("arrayList.add(getString(bic.m.gender_female))", activity)
        strings = ET.parse(ROOT / "archived/decoded/res/values/strings.xml").getroot()
        public = ET.parse(ROOT / "archived/decoded/res/values/public.xml").getroot()
        by_id = {row.get("id"): row.get("name") for row in public if row.get("type") == "string"}
        values = {row.get("name"): row.text for row in strings if row.tag == "string"}
        self.assertEqual([values[by_id[id_]] for id_ in
                          ("0x7f1201b4", "0x7f1201b6", "0x7f1201b5", "0x7f120277", "0x7f1203e2")],
                         ["性别", "男", "女", "地区", "选择城市"])

    def region_program(self):
        probe = (ROOT / "tests/analysis/ProfileRegionPickerProbe.java.in").read_text(encoding="utf-8")
        for token, source in {
            "$CITIES": body("WeatherCities", "enum WeatherCities"),
            "$INDEX": body("WeatherCityIndex", "final class WeatherCityIndex"),
            "$PICKER": body("LocalProfileRegionPicker", "public final class LocalProfileRegionPicker"),
            "$PROJECTION": body("WeatherCityProjection", "final class WeatherCityProjection"),
            "$LOAD_WEATHER": method((APP / "WeatherCityAsset.java").read_text(encoding="utf-8"),
                                    "static WeatherCityIndex loadWeather("),
            "$REGION_RULE": self.region_rule(),
        }.items():
            probe = probe.replace(token, source)
        return probe

    def region_rule(self):
        source = (ROOT / "app/src/main/java/org/mimikko/launcher/LauncherInfo.java").read_text(encoding="utf-8")
        start = source.index("    static final int MAX_REGION")
        return source[start:source.index("\n", start)] + "\n" + method(source, "static boolean validRegion(")

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_local_region_adapter_keeps_owned_selection_and_retires_the_browser(self):
        with tempfile.TemporaryDirectory() as work:
            path = Path(work) / "ProfileRegionPickerProbe.java"
            path.write_text(self.region_program(), encoding="utf-8")
            subprocess.run(["java", str(path)], check=True, timeout=30)

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_ordinary_region_uses_exact_original_projection(self):
        # Same checked generator as the ordinary debug package. No extra source or media.
        spec = importlib.util.spec_from_file_location("profile_weather_catalog", ROOT / "tools/build/weather_catalog.py")
        catalog = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(catalog)
        with tempfile.TemporaryDirectory() as work:
            folder = Path(work)
            projection = folder / "weather"
            self.assertTrue(catalog.project(ROOT, projection))
            path = folder / "ProfileRegionPickerProbe.java"
            path.write_text(self.region_program(), encoding="utf-8")
            result = subprocess.run(["java", str(path), str(projection / catalog.OUTPUT)],
                                    capture_output=True, text=True, timeout=60)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn("all 374 exact rows", result.stdout)
            print(result.stdout.strip())
