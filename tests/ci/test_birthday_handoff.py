"""Compile the real shared birthday view and both editor paths against host doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher"


def section(name, start, stop=None):
    source = (APP / (name + ".java")).read_text(encoding="utf-8")
    begin = source.index(start)
    return source[begin:source.index(stop, begin) if stop else None]


class BirthdayHandoffTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_assisted_edit_uses_the_current_owner(self):
        probe = (ROOT / "tests/analysis/BirthdayHandoffProbe.java.in").read_text(encoding="utf-8")
        parts = {
            "$GUIDE": section("GuidePresenter", "final class GuidePresenter"),
            "$WHEEL": section("BirthdayWheel", "final class BirthdayWheel"),
            "$PICKER": section("BirthdayPicker", "final class BirthdayPicker", "private final class Drum"),
            "$INFO": section("LauncherInfo", "final class LauncherInfo"),
            "$FIELDS": section("LauncherInfoEditor", "private GuidePresenter.Career role;", "public static void attach"),
            "$RESTORE": section("LauncherInfoEditor", "public static LauncherInfoEditor open(", "private LauncherInfoEditor("),
            "$IDENTITY": section("LauncherInfoEditor", "private int displayedGender()", "private void chooseRole()"),
            "$CONTROL": section("LauncherInfoEditor", "private void bindIdentityRows()", "private void bindPageActions()")
                    + section("LauncherInfoEditor", "private boolean acceptsPageAction", "protected void onStop()")
                            .replace("@Override ", "")
                    + section("LauncherInfoEditor", "private void back()", "private String[] roles()"),
            "$MODAL": section("LauncherInfoEditor", "private void chooseRole()", "private void save()"),
            "$SAVE": section("LauncherInfoEditor", "private void save()").rsplit("}", 1)[0],
            "$ADVANCE": section("FirstRun", "private void advance()", "private void showPage("),
            "$INLINE": section("FirstRun", "private BirthdayPicker datePicker(", "private void styleField("),
        }
        for token, source in parts.items():
            probe = probe.replace(token, source)
        with tempfile.TemporaryDirectory() as work:
            source = Path(work) / "BirthdayHandoffProbe.java"
            source.write_text(probe, encoding="utf-8")
            subprocess.run(["java", str(source)], check=True, timeout=30)
