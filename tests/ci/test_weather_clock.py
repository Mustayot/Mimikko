"""P8/M309: run real provider and picker lifecycle against local Android seams."""
from pathlib import Path
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
MAIN = ROOT / "app/src/main"
JAVA = MAIN / "java/org/mimikko/launcher/assistant"
A = "{http://schemas.android.com/apk/res/android}"


class WeatherClockTest(unittest.TestCase):
    def test_widget_contract(self):
        app = ET.parse(MAIN / "AndroidManifest.xml").find("application")
        prefix = "org.mimikko.launcher.assistant.WeatherClock"
        receiver = app.find("receiver[@" + A + "name='" + prefix + "']")
        picker = app.find("activity[@" + A + "name='" + prefix + "Picker']")
        self.assertEqual("false", receiver.get(A + "exported"))
        self.assertEqual("false", picker.get(A + "exported"))
        self.assertEqual("android.appwidget.action.APPWIDGET_UPDATE",
                         receiver.find("intent-filter/action").get(A + "name"))
        self.assertEqual("@xml/weather_clock", receiver.find("meta-data").get(A + "resource"))
        provider = ET.parse(MAIN / "res/xml/weather_clock.xml").getroot()
        self.assertEqual("0", provider.get(A + "updatePeriodMillis"))
        self.assertEqual("@layout/weather_clock", provider.get(A + "initialLayout"))
        layout = ET.parse(MAIN / "res/layout/weather_clock.xml").getroot()
        for item in layout.iter():
            self.assertIn(item.tag, ("LinearLayout", "TextClock", "TextView"))
        clocks = layout.findall(".//TextClock")
        self.assertEqual(3, len(clocks))
        for item in clocks:
            self.assertEqual(item.get(A + "format12Hour"), item.get(A + "format24Hour"))
        self.assertEqual("HH:mm", clocks[0].get(A + "format24Hour"))
        self.assertEqual("@string/weather_clock_date", clocks[1].get(A + "format24Hour"))
        self.assertEqual("@string/weather_clock_weekday", clocks[2].get(A + "format24Hour"))
        self.assertEqual("16dp", clocks[1].get(A + "layout_marginEnd"))
        self.assertIn("mWeatherClockRefresh.start();", (ROOT / "app/launcher3.patch").read_text())
        self.assertIn("mWeatherClockRefresh.stop();", (ROOT / "app/launcher3.patch").read_text())
        toolbar = ET.parse(MAIN / "res/layout/weather_clock_toolbar.xml").getroot()
        back = toolbar.find("ImageButton[@" + A + "id='@+id/weather_clock_back']")
        self.assertEqual("@string/weather_clock_back", back.get(A + "contentDescription"))
        self.assertEqual("?android:attr/homeAsUpIndicator", back.get(A + "src"))
        self.assertEqual("true", toolbar.find("TextView").get(A + "layout_centerInParent"))
        for locale in ("values", "values-zh-rCN"):
            strings = ET.parse(MAIN / "res" / locale / "weather_clock.xml")
            self.assertTrue(strings.find("string[@name='weather_clock_back']").text)
            date = strings.find("string[@name='weather_clock_date']").text
            day = strings.find("string[@name='weather_clock_weekday']").text
            if locale.endswith("rCN"):
                self.assertEqual("MM月dd日", date)
                self.assertEqual("EEEEE", day)
            else:
                self.assertEqual("MMM dd", date)
                self.assertEqual("EEE", day)
            self.assertIsNotNone(strings.find("string[@name='weather_clock_offline']"))

    def test_widget_ownership(self):
        probe = (ROOT / "tests/analysis/WeatherClockProbe.java.in").read_text()
        browser = (JAVA / "WeatherCityBrowser.java").read_text()
        start = browser.index("    static String label(")
        probe = probe.replace("$LABEL", browser[start:browser.index("\n    }", start) + 6])
        for name in ("WeatherClock", "WeatherClockPicker", "WeatherClockRefresh"):
            source = (JAVA / (name + ".java")).read_text()
            body = source[source.index("public final class "):]
            probe += "\n" + body.replace("public final class ", "final class ", 1)
        with tempfile.TemporaryDirectory() as out:
            path = Path(out) / "WeatherClockProbe.java"
            path.write_text(probe)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", out,
                            path, JAVA / "WeatherCities.java", JAVA / "WeatherCityIndex.java"],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", out, "org.mimikko.launcher.assistant.WeatherClockProbe"],
                           check=True, timeout=30)

    def test_mimikko_drop_requires_city_and_rechecks_placement(self):
        launcher = MAIN / "java/com/android/launcher3"
        hosted = (launcher / "HostedWidgets.java").read_text()
        start = hosted.index("    private void advance(")
        advance = hosted[start:hosted.index("\n    }", start) + 6]
        probe = (ROOT / "tests/analysis/WeatherDropProbe.java.in").read_text()
        with tempfile.TemporaryDirectory() as out:
            source = Path(out) / "WeatherDropProbe.java"
            source.write_text(probe.replace("$ADVANCE", advance))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", out,
                            source, launcher / "WidgetDrop.java"], check=True, timeout=30)
            subprocess.run(["java", "-cp", out, "com.android.launcher3.WeatherDropProbe"],
                           check=True, timeout=30)
