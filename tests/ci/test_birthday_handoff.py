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
    def run_replay(self, *args):
        if not shutil.which("java"):
            self.skipTest("Java development runtime required")
        probe = (ROOT / "tests/analysis/BirthdayHandoffProbe.java.in").read_text(encoding="utf-8")
        parts = {
            "$GUIDE": section("GuidePresenter", "final class GuidePresenter"),
            "$WHEEL": section("BirthdayWheel", "final class BirthdayWheel"),
            "$PICKER": section("BirthdayPicker", "final class BirthdayPicker", "private final class Drum"),
            "$INFO": section("LauncherInfo", "final class LauncherInfo"),
            "$FIELDS": section("LauncherInfoEditor", "private GuidePresenter.Career role;", "public static void attach"),
            "$RESTORE": section("LauncherInfoEditor", "public static LauncherInfoEditor open(", "private LauncherInfoEditor("),
            "$INTRODUCTION": section("LauncherInfoEditor", "private void bindIntroduction(", "private void bindIdentityRows()"),
            "$IDENTITY": section("LauncherInfoEditor", "private int displayedGender()", "private void chooseRole()"),
            "$CONTROL": section("LauncherInfoEditor", "private void bindIdentityRows()", "private void bindPageActions()")
                    + section("LauncherInfoEditor", "private boolean acceptsPageAction", "protected void onStop()")
                            .replace("@Override ", "")
                    + section("LauncherInfoEditor", "private void back()", "private String[] roles()"),
            "$MODAL": section("LauncherInfoEditor", "private void chooseRole()", "private void save()"),
            "$SAVE": section("LauncherInfoEditor", "private void save()").rsplit("}", 1)[0],
            "$INSTANCE_STATE": section("FirstRun", "public void saveState(", "public void resume()"),
            "$BACK": section("FirstRun", "private void previous()", "private void cancelEmptyNameToast()"),
            "$ADVANCE": section("FirstRun", "private void advance()", "private void showPage("),
            "$INLINE": section("FirstRun", "private BirthdayPicker datePicker(", "private void styleField("),
        }
        for token, source in parts.items():
            probe = probe.replace(token, source)
        with tempfile.TemporaryDirectory() as work:
            source = Path(work) / "BirthdayHandoffProbe.java"
            source.write_text(probe, encoding="utf-8")
            subprocess.run(["java", str(source), *args], check=True, timeout=30)

    def test_assisted_edit_uses_the_current_owner(self):
        self.run_replay()

    def test_guide_button_back_keeps_typed_date_through_confirmation(self):
        self.run_replay("birthday-button-back")

    def test_guide_system_back_keeps_typed_date_through_confirmation(self):
        self.run_replay("birthday-system-back")

    def test_guide_recreation_keeps_the_live_typed_birthday_through_confirmation(self):
        self.run_replay("birthday-recreation")

    def test_current_introduction_draft_restores_caret_range_and_focus(self):
        self.run_replay("introduction-selection")

    def test_covered_dirty_save_waits_for_same_live_focused_prompt(self):
        self.run_replay("dirty-confirmation-save")

    def test_covered_dirty_discard_waits_for_same_live_focused_prompt(self):
        self.run_replay("dirty-confirmation-discard")

    def test_native_occupation_birthday_and_gender_keep_the_live_picker(self):
        for picker in ("career", "day", "gender"):
            with self.subTest(picker=picker):
                self.run_replay("profile-choice-" + picker)
