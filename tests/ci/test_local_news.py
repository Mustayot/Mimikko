"""P9.2-0 → M245/M247/M246 local routes, with no Android device or feed."""
from pathlib import Path
from xml.etree import ElementTree
import re
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
SOURCE = APP / "java/org/mimikko/launcher/discover"
NS = "{http://schemas.android.com/apk/res/android}"


class LocalNewsTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_actual_center_search_and_detail(self):
        sources = []
        for name in ("Catalog", "Edition", "LocalNewsActivity"):
            source = (SOURCE / (name + ".java")).read_text(encoding="utf-8")
            body = re.sub(r"(?m)^(package|import) .*;\n", "", source)
            if name == "Edition":
                body = re.sub(r"\b(Item|Page)\b", lambda match: "Catalog." + match[0], body)
            body = body.replace("android.view.WindowManager.LayoutParams", "WindowManager.LayoutParams")
            sources.append(re.sub(r"(?m)^(public )?final class ", r"\1static final class ", body))
        template = (ROOT / "tests/analysis/LocalNewsProbe.java.in").read_text(encoding="utf-8")
        probe = template.replace("$SOURCES", "\n".join(sources))
        fields = []
        for kind in ("id", "layout", "string", "drawable"):
            names = sorted(set(re.findall(rf"\bR\.{kind}\.(\w+)", probe)))
            values = " ".join(f"static final int {name} = {i + 1};" for i, name in enumerate(names))
            fields.append(f"static final class {kind} {{ {values} }}")
        probe = probe.replace("$SOURCES", "")
        probe = probe.replace("final class LocalNewsProbe {",
                              "final class LocalNewsProbe { static final class R { " + " ".join(fields) + " }")
        with tempfile.TemporaryDirectory() as workspace:
            path = Path(workspace) / "LocalNewsProbe.java"
            path.write_text(probe, encoding="utf-8")
            result = subprocess.run(["java", str(path)], capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("Local News:", result.stdout)

    def test_isolated_local_task_and_native_controls(self):
        manifest = ElementTree.parse(APP / "AndroidManifest.xml")
        activities = manifest.findall("./application/activity")
        news = [a for a in activities if a.get(NS + "taskAffinity") == "${applicationId}.news"]
        self.assertEqual(len(news), 1)
        self.assertEqual(news[0].get(NS + "name"), "org.mimikko.launcher.discover.LocalNewsActivity")
        self.assertEqual(news[0].get(NS + "exported"), "false")
        self.assertEqual(list(news[0]), [])
        layout = ElementTree.parse(APP / "res/layout/local_news.xml").getroot()
        self.assertEqual([item.tag for item in layout], ["LinearLayout", "LinearLayout", "ScrollView", "RadioGroup"])
        self.assertEqual([item.get(NS + "id") for item in layout[-1]],
                         ["@+id/news_local_picks", "@+id/news_local_discover"])
        self.assertEqual(layout.find(".//EditText").get(NS + "imeOptions"), "actionSearch")
        share = layout.find(f"./LinearLayout/Button[@{NS}id='@+id/news_local_share']")
        self.assertIsNotNone(share)
        self.assertEqual(share.get(NS + "visibility"), "gone")
        self.assertEqual(share.get(NS + "text"), "@string/news_local_share")
        for locale in ("values", "values-zh-rCN"):
            values = ElementTree.parse(APP / "res" / locale / "local_news.xml").getroot()
            self.assertEqual({v.get("name") for v in values}, {
                "news_local_picks", "news_local_discover", "news_local_search",
                "news_local_search_hint", "news_local_source", "news_local_no_results", "news_local_unavailable",
                "news_local_share", "news_local_offline_edition",
            })
        source = (SOURCE / "LocalNewsActivity.java").read_text(encoding="utf-8")
        self.assertNotRegex(source, r"android\.net|WebView|ACTION_VIEW|SharedPreferences|FLAG_ACTIVITY_(?:NEW|CLEAR)_TASK\)")
        self.assertNotIn("Uri.parse", source)


if __name__ == "__main__":
    unittest.main()
