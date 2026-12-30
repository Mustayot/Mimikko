"""Execute the ordinary pending-widget click and result paths with host doubles."""

import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

from widget_pin_host_peer import manual_pin_peer


ROOT = Path(__file__).resolve().parents[2]
HOME = ROOT / "app/src/main/java/com/android/launcher3"


class PendingWidgetSetup(unittest.TestCase):
    def test_actual_bound_slot_click_and_configuration_result(self):
        java = shutil.which("java")
        if java is None:
            self.skipTest("Widget setup probe NOT_RUN: install JDK 17+")
        host = (HOME / "HostedWidgets.java").read_text(encoding="utf-8")
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        names = ("handles", "result", "snapshotResult", "configurePending", "configurableProvider",
                 "finishExisting", "resolve", "abandon")
        methods = []
        for name in names:
            declaration = re.search(r"^    (?:\w+ )+\b" + name + r"\(", host, re.M)
            self.assertIsNotNone(declaration, name)
            start = declaration.start()
            stop = host.index("\n    }", start) + len("\n    }")
            methods.append(host[start:stop])
        clicks = re.findall(r"^\+        (mHostedWidgets\.configurePending\([^;]+;)$", patch, re.M)
        self.assertEqual(len(clicks), 1)
        probe = (ROOT / "tests/analysis/PendingWidgetSetupProbe.java.in").read_text(encoding="utf-8")
        manual = manual_pin_peer((HOME / "ManualWidgetPinConsent.java").read_text(),
                                 "PendingWidgetSetupProbe")
        probe = probe.replace("$CLICK", clicks[0]).replace("$METHODS", "\n\n".join([manual, *methods]))
        with tempfile.TemporaryDirectory(prefix="mimikko-widget-setup-") as tmp:
            fixture = Path(tmp) / "PendingWidgetSetupProbe.java"
            fixture.write_text(probe, encoding="utf-8")
            built = subprocess.run(
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                 fixture, HOME / "WidgetDrop.java"],
                capture_output=True, text=True, timeout=30,
            )
            self.assertEqual(built.returncode, 0, built.stderr)
            result = subprocess.run(
                [java, "-cp", tmp, "com.android.launcher3.PendingWidgetSetupProbe"],
                capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Existing widget setup:", result.stdout)
