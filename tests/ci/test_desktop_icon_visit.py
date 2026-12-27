"""M163's actual size controls and write adapter with deterministic Android/store doubles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class DesktopIconVisitTest(unittest.TestCase):
    def test_m163_native_sliders_and_transaction_boundary(self):
        sources = []
        for part in ("DesktopSizingSettings", "DesktopIconSizing", "DesktopIconPreferences"):
            content = (JAVA / (part + ".java")).read_text(encoding="utf-8")
            sources.append("static " + content[content.index("final class "):])
        snapshot = (JAVA / "DesktopSnapshot.java").read_text(encoding="utf-8")
        sources.append(snapshot[snapshot.index("    static final class Options"):
                                snapshot.index("    static final class Spot")])
        source = (ROOT / "tests/analysis/DesktopIconVisitProbe.java.in").read_text(encoding="utf-8")
        source = source.replace("$OWNERS", "\n".join(sources))
        ids = sorted({n for n in re.findall(r"R\.\w+\.(\w+)", source)})
        classes = []
        for kind in ("id", "layout", "string"):
            entries = [f"static final int {name}={ids.index(name)+1};" for name in ids
                       if f"R.{kind}.{name}" in source]
            classes.append(f"static class {kind} {{ {' '.join(entries)} }}")
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "DesktopIconVisitProbe.java"
            path.write_text(source.replace("$RESOURCES", "\n".join(classes)), encoding="utf-8")
            subprocess.run(["java", str(path)], check=True, timeout=35)

    def test_donor_m163_stages_two_values_then_notifies_on_pause(self):
        source = (ROOT / "archived/decoded/smali_classes3/def/axd.smali").read_text(encoding="utf-8")
        pause = source.split(".method public onPause()V", 1)[1].split(".end method", 1)[0]
        icon = pause.index('"settings_key_desktop_icon_size_scale"')
        label = pause.index('"settings_key_desktop_icon_text_size_scale"')
        write = pause.index("SharedPreferences$Editor;->apply()V")
        notify = pause.index("Ldef/axd;->aff()V")
        self.assertTrue(icon < label < write < notify)
        self.assertEqual(pause.count("SharedPreferences$Editor;->putInt("), 2)

    def test_settings_activity_routes_the_current_size_panel(self):
        source = (JAVA / "DesktopTools.java").read_text(encoding="utf-8")
        self.assertIn("desktopSizing = new DesktopSizingSettings(this, body)", source)
        resume = source[source.index("protected void onResume()"):source.index("protected void onPause()")]
        pause = source[source.index("protected void onPause()"):source.index("public void onWindowFocusChanged")]
        self.assertIn("desktopSizing.resume();", resume)
        self.assertLess(pause.index("desktopSizing.saveChanges();"), pause.index("super.onPause();"))
