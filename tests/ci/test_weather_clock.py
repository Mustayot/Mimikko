"""P8/M309: run real provider and picker lifecycle against local Android seams."""
from pathlib import Path
import re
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
        self.assertEqual("horizontal|vertical", provider.get(A + "resizeMode"))
        self.assertIsNone(provider.get(A + "targetCellWidth"))
        self.assertIsNone(provider.get(A + "targetCellHeight"))
        layout = ET.parse(MAIN / "res/layout/weather_clock.xml").getroot()
        art, = layout.findall(".//ImageView")
        self.assertEqual({A + "id": "@+id/weather_clock_decoration", A + "layout_width": "96dp",
                          A + "layout_height": "84dp", A + "layout_marginStart": "4dp",
                          A + "scaleType": "fitCenter", A + "importantForAccessibility": "no",
                          A + "visibility": "gone"}, art.attrib)
        for item in layout.iter():
            if item is not art:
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
            else:
                self.assertEqual("MMM dd", date)
                self.assertEqual("EEE", day)
            self.assertIsNotNone(strings.find("string[@name='weather_clock_offline']"))

    def test_tall_widget_picker_registration_and_offline_layout(self):
        app = ET.parse(MAIN / "AndroidManifest.xml").find("application")
        receiver = app.find("receiver[@" + A + "name='org.mimikko.launcher.assistant.TallWeatherClock']")
        self.assertEqual("false", receiver.get(A + "exported"))
        self.assertEqual("@xml/weather_clock_tall", receiver.find("meta-data").get(A + "resource"))
        provider = ET.parse(MAIN / "res/xml/weather_clock_tall.xml").getroot()
        self.assertEqual("1", provider.get(A + "targetCellWidth"))
        self.assertEqual("3", provider.get(A + "targetCellHeight"))
        self.assertEqual("none", provider.get(A + "resizeMode"))
        self.assertEqual("0", provider.get(A + "updatePeriodMillis"))
        self.assertEqual("@layout/weather_clock_tall", provider.get(A + "initialLayout"))
        layout = ET.parse(MAIN / "res/layout/weather_clock_tall.xml").getroot()
        self.assertEqual(["HH:mm", "@string/weather_clock_date", "@string/weather_clock_weekday"],
                         [clock.get(A + "format24Hour") for clock in layout.findall(".//TextClock")])
        self.assertEqual(["@string/weather_select_city", "@string/weather_clock_offline"],
                         [item.get(A + "text") for item in layout.findall(".//TextView")])
        self.assertIsNone(layout.find(".//ImageView"))

    def test_both_ordinary_bottles_are_fixed_widgets_without_clock_or_sample_forecast(self):
        app = ET.parse(MAIN / "AndroidManifest.xml").find("application")
        for cls, style, columns in (("BottleInWeather", "in", "2"),
                                    ("BottleOutWeather", "out", "1")):
            name = "org.mimikko.launcher.assistant." + cls
            receiver = app.find("receiver[@" + A + "name='" + name + "']")
            self.assertIsNotNone(receiver, f"ordinary Widgets does not expose {cls}")
            self.assertEqual("false", receiver.get(A + "exported"))
            self.assertEqual("android.appwidget.action.APPWIDGET_UPDATE",
                             receiver.find("intent-filter/action").get(A + "name"))
            resource = "weather_bottle_" + style
            self.assertEqual("@xml/" + resource, receiver.find("meta-data").get(A + "resource"))
            provider = ET.parse(MAIN / f"res/xml/{resource}.xml").getroot()
            self.assertEqual((columns, "3", "none", "0"),
                             tuple(provider.get(A + field) for field in
                                   ("targetCellWidth", "targetCellHeight", "resizeMode", "updatePeriodMillis")))
            self.assertEqual("@layout/" + resource, provider.get(A + "initialLayout"))
            self.assertEqual("@drawable/" + resource + "_preview", provider.get(A + "previewImage"))
            aliases = ET.parse(MAIN / "res/values/weather_bottles.xml").getroot()
            preview = aliases.find("item[@name='" + resource + "_preview']")
            self.assertEqual("@drawable/weather_bottle_outline", preview.text)
            self.assertEqual("@drawable/weather_bottle_outline",
                             aliases.find("item[@name='weather_bottle_art']").text)
            layout = ET.parse(MAIN / f"res/layout/{resource}.xml").getroot()
            self.assertIsNone(layout.find(".//TextClock"))
            self.assertEqual(["@string/weather_clock_offline", "@string/weather_select_city"],
                             [item.get(A + "text") for item in layout.findall(".//TextView")])
            art = layout.find(".//ImageView")
            self.assertEqual("@+id/weather_bottle_panel", art.get(A + "id"))
            self.assertEqual("fitCenter", art.get(A + "scaleType"))
            holder = next(view for view in layout.iter() if art in list(view))
            self.assertEqual("FrameLayout" if style == "in" else "LinearLayout", holder.tag)

    def test_widget_zh_weekday_matches_original_launcher_label(self):
        original = ROOT / "reference/source"
        weather = original / "com/mimikko/mimikkoui/weather_widget_feature"
        presenter = (weather / "plugins/base/AbsWeatherPluginPresenter.java").read_text()
        launcher = (original / "def/LauncherWeatherTimePlugin.java").read_text()
        bridge = (original / "def/ProviousWeatherTimePluginPresenter.java").read_text()
        self.assertIn("getResources().getString(this.daF[i])", presenter)
        self.assertIn("return new ProviousWeatherTimePluginPresenter();", launcher)
        self.assertIn("getString(b.n.dateformat_date_week, str3)", bridge)
        self.assertIn("this.cZV.setText(str3)", launcher)
        resource = (weather / "b.java").read_text()
        self.assertIn("dateformat_date_week = 2131886370;", resource)
        decoded = ROOT / "archived/decoded/res"
        public = ET.parse(decoded / "values/public.xml")
        self.assertEqual("h5", public.find(
            "public[@type='string'][@id='0x7f120122']").get("name"))
        template = ET.parse(decoded / "values/strings.xml").find("string[@name='h5']").text
        self.assertEqual("星期%1$s", template)
        for locale in ("zh", "zh-rCN", "zh-rHK", "zh-rTW"):
            localized = ET.parse(decoded / ("values-" + locale) / "strings.xml")
            self.assertIsNone(localized.find("string[@name='h5']"), locale)

        strings = ET.parse(MAIN / "res/values-zh-rCN/weather_clock.xml")
        pattern = strings.find("string[@name='weather_clock_weekday']").text
        self.assertEqual(template.replace("%1$s", "EEEEE"), pattern)
        with tempfile.TemporaryDirectory() as out:
            probe = Path(out) / "Weekdays.java"
            probe.write_text("""
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
class Weekdays {
    public static void main(String[] args) {
        var formatter = DateTimeFormatter.ofPattern(args[0], Locale.SIMPLIFIED_CHINESE);
        var sunday = LocalDate.of(2026, 12, 13);
        for (int i = 0; i < 7; i++) System.out.println(formatter.format(sunday.plusDays(i)));
    }
}
""")
            output = subprocess.check_output(["java", probe, pattern], text=True, timeout=30)
        self.assertEqual([template.replace("%1$s", day) for day in "日一二三四五六"],
                         output.splitlines())

    def test_production_clock_language_level_matches_gradle(self):
        # The host callback probe deliberately uses newer Java syntax in its doubles.
        # Parse the actual Android production sources with Gradle's Java 8 setting,
        # not the host script runner's default source level.
        gradle = (ROOT / "app/build.gradle").read_text()
        self.assertIn("sourceCompatibility JavaVersion.VERSION_1_8", gradle)
        self.assertIn("targetCompatibility JavaVersion.VERSION_1_8", gradle)
        with tempfile.TemporaryDirectory() as out:
            parser = Path(out) / "ClockSourceLevel.java"
            parser.write_text("""
import com.sun.source.util.JavacTask;
import java.nio.file.Path;
import java.util.*;
import javax.tools.*;
class ClockSourceLevel {
    public static void main(String[] args) throws Exception {
        JavaCompiler compiler = ToolProvider.getSystemJavaCompiler();
        DiagnosticCollector<JavaFileObject> diagnostics = new DiagnosticCollector<>();
        try (StandardJavaFileManager files = compiler.getStandardFileManager(diagnostics, null, null)) {
            JavacTask task = (JavacTask) compiler.getTask(null, files, diagnostics,
                    List.of("-source", "8", "-target", "8", "-Xlint:-options", "-proc:none"), null,
                    files.getJavaFileObjectsFromPaths(Arrays.stream(args).map(Path::of).toList()));
            task.parse();
        }
        for (Diagnostic<?> diagnostic : diagnostics.getDiagnostics()) {
            if (diagnostic.getKind() == Diagnostic.Kind.ERROR
                    || diagnostic.getKind() == Diagnostic.Kind.WARNING
                    || diagnostic.getKind() == Diagnostic.Kind.MANDATORY_WARNING)
                throw new AssertionError(diagnostic.toString());
        }
    }
}
""")
            subprocess.run(["java", parser, *(JAVA / f"{name}.java" for name in
                           ("WeatherClock", "WeatherClockDecoration", "WeatherClockCornerMask",
                            "WeatherClockRefresh", "TallWeatherClock", "BottleInWeather",
                            "BottleOutWeather"))], check=True, timeout=40)

    def test_widget_ownership(self):
        probe = (ROOT / "tests/analysis/WeatherClockProbe.java.in").read_text()
        fit = (JAVA / "WeatherClockDecoration.java").read_text()
        start = fit.index("    static boolean fitsMeasured(")
        probe = probe.replace("$FIT", fit[start:fit.index("\n    }", start) + 6])
        browser = (JAVA / "WeatherCityBrowser.java").read_text()
        start = browser.index("    static String label(")
        probe = probe.replace("$LABEL", browser[start:browser.index("\n    }", start) + 6])
        for name in ("WeatherClock", "TallWeatherClock", "WeatherClockPicker", "WeatherClockRefresh",
                     "BottleInWeather", "BottleOutWeather"):
            if not (JAVA / (name + ".java")).is_file():
                # Permit the new controls to run against the previous baseline.
                probe += f"\nfinal class {name} extends WeatherClock {{}}\n"
                continue
            source = (JAVA / (name + ".java")).read_text()
            declaration = "public class " if name == "WeatherClock" else "public final class "
            body = source[source.index(declaration):]
            probe += "\n" + body.removeprefix("public ")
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
        clock = (JAVA / "WeatherClock.java").read_text()
        signatures = ["private enum Form", "public static boolean isLocalProvider(",
                      "public static boolean isHorizontalProvider("]
        # Run the true predicate for both baseline and candidate, not a copied allowlist.
        signatures.append("private static Form providerForm(" if "private static Form providerForm(" in clock
                          else "public static boolean isTallProvider(")
        registry = []
        for signature in signatures:
            begin = clock.index("    " + signature)
            registry.append(clock[begin:clock.index("\n    }", begin) + 6])
        minimum, = re.findall(r"(?m)^    public static final int HORIZONTAL_MIN_COLUMNS = \d+;", clock)
        probe = probe.replace("$REGISTRY", "\n".join([minimum, *registry])
                              .replace("SharedPreferences store", "Object store"))
        start = hosted.index("    private boolean vacant(")
        vacancy = hosted[start:hosted.index("\n    }", start) + 6]
        probe = probe.replace("$VACANCY", vacancy)
        with tempfile.TemporaryDirectory() as out:
            source = Path(out) / "WeatherDropProbe.java"
            source.write_text(probe.replace("$ADVANCE", advance))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", out,
                            source, launcher / "WidgetDrop.java"], check=True, timeout=30)
            subprocess.run(["java", "-cp", out, "com.android.launcher3.WeatherDropProbe"],
                           check=True, timeout=30)
