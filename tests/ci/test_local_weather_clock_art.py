"""Exercise exact opt-in Weather & Time widget art projection, not an APK."""
from hashlib import sha256
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
ORIGINAL = ROOT / "archived/decoded/res"
STOCK = ROOT / "app/src/main/res"
TOOL = ROOT / "tools/build/PrepareWeatherClockArt.java"
ANDROID = "{http://schemas.android.com/apk/res/android}"
LEGACY = "{http://schemas.android.com/apk/res-auto}"
NAMES = {
    "a2k": "weather_clock_horizontal_picker",
    "a2n": "weather_clock_tall_picker",
}


class LocalWeatherClockArtTest(unittest.TestCase):
    def project(self, archive, stock, output, success=True):
        self.assertTrue(TOOL.is_file(), "The local Classic build cannot project the retained Weather & Time art")
        run = subprocess.run(
            ["java", TOOL, archive, stock, output], capture_output=True, text=True, timeout=40,
        )
        if success:
            self.assertEqual(0, run.returncode, run.stderr)
        else:
            self.assertNotEqual(0, run.returncode, run.stdout)
        return run

    def test_resource_mapping_and_debug_scope(self):
        entries = {node.get(LEGACY + "oz").rsplit(".", 1)[-1]: node.get(LEGACY + "p7")
                   for node in ET.parse(ORIGINAL / "xml/r.xml").getroot()}
        self.assertEqual(entries["LauncherWeatherTimePlugin"], "@drawable/a2k")
        self.assertEqual(entries["PreviousWeatherTimePlugin"], "@drawable/a2n")
        for layout, name, scale in [("m0", "a37", "fitCenter"), ("m3", "a46", "fitEnd")]:
            node, = [n for n in ET.parse(ORIGINAL / f"layout/{layout}.xml").iter()
                     if n.get(ANDROID + "src") == "@drawable/" + name]
            self.assertEqual(node.get(ANDROID + "scaleType"), scale)
        config = (ROOT / "app/local-layout-art.gradle").read_text()
        self.assertIn("if (classic) {\n    def clockProjection", config)
        self.assertIn("android.sourceSets.debug.res.srcDir(res)", config)
        self.assertNotIn("android.sourceSets.main.res.srcDir(res)", config)
        self.assertIn("def classic = gradle.startParameter.projectProperties['localClassic'] == 'true'", config)
        for resource in NAMES.values():
            self.assertFalse(list(STOCK.glob(f"drawable*/{resource}.*")))

    def test_exact_previews_with_no_runtime_layout_changes(self):
        with tempfile.TemporaryDirectory(prefix="weather-art-local-") as folder:
            out = Path(folder) / "isolated"
            self.project(ORIGINAL, STOCK, out)
            self.assertFalse((out / "layout").exists(),
                             "live clock layouts must not be overlaid by static picker art")
            for original, resource in NAMES.items():
                src = ORIGINAL / f"drawable-xxhdpi/{original}.png"
                dst = out / f"drawable-xxhdpi/{resource}.png"
                self.assertEqual(sha256(src.read_bytes()).digest(), sha256(dst.read_bytes()).digest())
            self.assertEqual({p.relative_to(out).as_posix() for p in out.rglob("*") if p.is_file()},
                             {"xml/weather_clock.xml", "xml/weather_clock_tall.xml",
                              "drawable-xxhdpi/weather_clock_horizontal_picker.png",
                              "drawable-xxhdpi/weather_clock_tall_picker.png"})

            for variant, suffix in (("weather_clock", "horizontal"), ("weather_clock_tall", "tall")):
                provider = ET.parse(STOCK / f"xml/{variant}.xml").getroot()
                projected = ET.parse(out / f"xml/{variant}.xml").getroot()
                self.assertNotIn(ANDROID + "previewImage", provider.attrib)
                self.assertEqual(projected.attrib.pop(ANDROID + "previewImage"),
                                 f"@drawable/weather_clock_{suffix}_picker")
                self.assertEqual(provider.attrib, projected.attrib)
    def test_partial_checkout_falls_back_and_corrupt_input_fails_closed(self):
        with tempfile.TemporaryDirectory(prefix="weather-art-bad-") as folder:
            area = Path(folder)
            image_dir = area / "archive/drawable-xxhdpi"
            image_dir.mkdir(parents=True)
            out = area / "isolated"
            for name in ["a2k"]:
                shutil.copyfile(ORIGINAL / f"drawable-xxhdpi/{name}.png", image_dir / f"{name}.png")
            self.project(image_dir.parent, STOCK, out)
            self.assertFalse(out.exists(), "partial archive must leave all stock resources in use")
            target = image_dir / "a2n.png"
            source = ORIGINAL / "drawable-xxhdpi/a2n.png"
            target.symlink_to(source)
            self.project(image_dir.parent, STOCK, out, success=False)
            self.assertFalse(out.exists(), "symlink input must not register resources")
            target.unlink()
            altered = bytearray(source.read_bytes())
            altered[-1] ^= 1
            target.write_bytes(altered)
            self.project(image_dir.parent, STOCK, out, success=False)
            self.assertFalse(out.exists(), "a corrupted asset must not partially register any resource")
            shutil.copyfile(source, target)
            # The two previews are complete without any live backdrop assets.
            self.project(image_dir.parent, STOCK, out)
            self.assertTrue((out / "xml/weather_clock_tall.xml").is_file())
            self.assertFalse((out / "layout").exists())

    def test_provider_projection_tracks_base_size_changes_without_overwriting_them(self):
        with tempfile.TemporaryDirectory(prefix="weather-art-size-") as folder:
            area = Path(folder)
            stock = area / "stock"
            for kind in ("layout", "xml"):
                (stock / kind).mkdir(parents=True)
                for name in ("weather_clock", "weather_clock_tall"):
                    shutil.copyfile(STOCK / f"{kind}/{name}.xml", stock / f"{kind}/{name}.xml")
            provider = stock / "xml/weather_clock.xml"
            template = ET.parse(provider)
            for field, value in (("minWidth", "212dp"), ("targetCellWidth", "4"),
                                 ("targetCellHeight", "1"), ("resizeMode", "none")):
                template.getroot().set(ANDROID + field, value)
            ET.register_namespace("android", ANDROID[1:-1])
            template.write(provider, encoding="utf-8")
            out = area / "isolated"
            self.project(ORIGINAL, stock, out)
            result = ET.parse(out / "xml/weather_clock.xml").getroot()
            result.attrib.pop(ANDROID + "previewImage")
            self.assertEqual(result.get(ANDROID + "minWidth"), "212dp")
            self.assertEqual(result.attrib, ET.parse(provider).getroot().attrib)
