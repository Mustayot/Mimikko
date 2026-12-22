"""M219 first-use guide: drive the production listener through synthetic window events."""
import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / 'app/src/main/java/org/mimikko/launcher/planner'


class CalendarHintTest(unittest.TestCase):
    def test_ordinary_and_isolated_original_art(self):
        base = ET.parse(ROOT / 'app/src/main/res/values/roster_calendar.xml')
        self.assertEqual(base.find(".//array[@name='roster_calendar_hint_art']/item").text, '@null')
        pin = 'archived/decoded/res/drawable-xxhdpi/a2p.9.png'
        digest = hashlib.sha256((ROOT / pin).read_bytes()).hexdigest()
        recipe = (ROOT / 'app/local-classic.gradle').read_text()
        self.assertIn("read('res/drawable-xxhdpi/a2p.9.png', '" + digest + "')", recipe)
        self.assertIn('<item>@drawable/classic_calendar_hot_area</item>', recipe)
        self.assertFalse(list((ROOT / 'app/src/main/res').rglob('classic_calendar_hot_area*')))
        source = (PLANNER / 'ScheduleCalendar.java').read_text()
        self.assertIn('setView(hint.surface())', source)
        self.assertIn('hint.start(() -> dialog == window && window.isShowing() && ownsWindow(body))', source)
        self.assertIn('if (ownsWindow(v)) today();', source)

    @unittest.skipUnless(shutil.which('java'), 'JDK required')
    def test_mount_once_and_dismiss_without_date_action(self):
        source = re.sub(r'(?m)^import (?:android\.[^;]+|com\.android\.launcher3\.R);\n', '',
                        (PLANNER / 'ScheduleCalendarHint.java').read_text())
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            (tmp / 'ScheduleCalendarHint.java').write_text(source)
            (tmp / 'CalendarHintProbe.java').write_bytes(
                (ROOT / 'tests/analysis/CalendarHintProbe.java.in').read_bytes())
            build = subprocess.run(['java', '-m', 'jdk.compiler/com.sun.tools.javac.Main', '-d', td,
                                    str(tmp/'CalendarHintProbe.java'), str(tmp/'ScheduleCalendarHint.java')],
                                   capture_output=True, text=True)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(['java', '-ea', '-cp', td, 'org.mimikko.launcher.planner.CalendarHintProbe'],
                                 capture_output=True, text=True)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn('CALENDAR_HINT_OK', run.stdout)
