"""Replay Classic first-use dock resolution through HomeDefaults.load."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
PROBE = ROOT / "tests/analysis/HomeDefaultsProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "Java development runtime required")
class FirstUseDockResolutionTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        scratch = tempfile.TemporaryDirectory()
        cls.addClassCleanup(scratch.cleanup)
        cls.classes = Path(scratch.name)
        fixture = PROBE.read_text(encoding="utf-8")
        for token, name in (("$HOME_DEFAULTS", "HomeDefaults"), ("$STARTER_LAYOUT", "StarterLayout"),
                            ("$CLASSIC_PRESETS", "ClassicPresets")):
            text = (APP / f"{name}.java").read_text(encoding="utf-8")
            fixture = fixture.replace(token, text[text.index(f"final class {name}"):])
        source = cls.classes / "HomeDefaultsProbe.java"
        source.write_text(fixture, encoding="utf-8")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        "-d", cls.classes, source], check=True, timeout=30)

    def replay(self, *names):
        subprocess.run(["java", "-cp", self.classes, "HomeDefaultsProbe", *names],
                       check=True, timeout=10)

    def test_non_default_handlers_do_not_steal_or_block_the_seeded_camera(self):
        self.replay("phone")

    def test_number_specific_dial_fallback(self):
        self.replay("dial")

    def test_browser_fallback_after_non_launchable_role_handler(self):
        self.replay("browser")

    def test_owner_remains_qualified_through_enumeration_and_role_resolution(self):
        for phase in ("list", "role"):
            for change in ("locked", "quiet", "owner", "denied"):
                with self.subTest(phase=phase, change=change):
                    self.replay("transition", phase, change)

    def test_preserve_independent_phone_and_tablet_xml_ranks_and_groups(self):
        for profile in ("phone", "tablet"):
            with self.subTest(profile=profile):
                self.replay("overlap", profile)

    def test_ambiguous_defaults_and_locked_profile_are_not_seeded(self):
        self.replay("controls")
