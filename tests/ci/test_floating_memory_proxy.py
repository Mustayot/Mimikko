"""Run the production M266 floating control with local Android UI and memory doubles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"
HARNESS = ROOT / "tests/analysis/FloatingMemoryProxyProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "Java development runtime required")
class FloatingMemoryProxyTest(unittest.TestCase):
    def test_native_mode_selection_sample_and_retirement(self):
        self.run_probe("menu")

    def test_settings_previews_the_same_mode_surface_without_actions(self):
        self.run_probe("preview")

    def test_all_settings_swatches_keep_original_rgb_and_home_contrast(self):
        self.run_probe("tint")

    def test_private_original_miniature_uses_the_donor_local_hour(self):
        self.run_probe("private-mini")

    def test_reselecting_private_assistant_creates_a_fresh_timed_miniature(self):
        donor = ROOT / "reference/source"
        manager = (donor / "com/mimikko/mimikkoui/float_ball/d.java").read_text(encoding="utf-8")
        choose = manager.split("public void w(", 1)[1].split("public void v(", 1)[0]
        self.assertLess(choose.index("floatBallProxy.getType() == i"), choose.index("new axw(context)"))
        self.assertIn("setFloatBallProxy(eVar)", choose)
        ball = (donor / "com/mimikko/mimikkoui/float_ball/ball/FloatBallView.java").read_text(encoding="utf-8")
        bind = ball.split("public void setFloatBallProxy(", 1)[1].split("public e getFloatBallProxy(", 1)[0]
        self.assertLess(bind.index("this.cgs.agU();"), bind.index("this.cgs.i(this);"))
        self.assertIn("this.cgn.addView(i, layoutParams);", bind)
        proxy = (donor / "def/ServantBallProxy.java").read_text(encoding="utf-8")
        self.assertIn("!com.mimikko.mimikkoui.servant_library.utils.d.asF() ? axw.che : axw.chf", proxy)
        create = proxy.split("public View i(", 1)[1].split("public void agT()", 1)[0]
        self.assertLess(create.index("inflate("), create.index("this.chr.run();"))
        self.run_probe("private-reentry")

    def run_probe(self, mode):
        names = ("HomeFloatingButton", "FloatingModeMenu", "FloatingProxyMode",
                 "FloatingBounds", "FloatingMemory", "FloatingControlSettings",
                 "FloatingControlAppearance", "FloatingControlColors")
        parts = []
        for name in names:
            file = SOURCE / (name + ".java")
            if not file.exists():
                continue
            source = file.read_text(encoding="utf-8")
            start = source.index(next(start for start in (f"final class {name}", f"enum {name}")
                                      if start in source))
            parts.append("static " + source[start:])
        fixture = HARNESS.read_text(encoding="utf-8")
        snapshot = (SOURCE / "DesktopSnapshot.java").read_text(encoding="utf-8")
        flag = re.search(r"static final int FLOAT = ([^;]+);", snapshot)[1]
        body = fixture.replace("$NATIVE", "\n".join(parts)).replace("$FLOAT_FLAG", flag)
        resources = sorted(set(re.findall(r"(?<!android\.)\bR\.string\.(\w+)", body)))
        body = body.replace("$STRINGS", " ".join(f"static final int {key}={i};"
                                                 for i, key in enumerate(resources, 1)))
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "FloatingMemoryProxyProbe.java"
            path.write_text(body, encoding="utf-8")
            result = subprocess.run(["java", str(path), mode], capture_output=True, text=True, timeout=35)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        print(result.stdout.strip())
