"""P5 Search and File list native callback checks; synthetic windows and IME."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class NotebookSearchNavigationTest(unittest.TestCase):
    def test_focused_search_and_file_list(self):
        view = (PLANNER / "NotebookView.java").read_text(encoding="utf-8")
        paths = ("button", "activeControl", "title", "back", "place", "show", "restoreViewport",
                 "updateHeading", "bindSearchMode", "startSearch", "showSearchKeyboard", "retireSearchInput",
                 "folderRow", "current", "ownsPage", "bind", "refreshRows", "moveBar", "ownsMove",
                 "startMove", "commitMove", "finishMove")
        routes = re.findall(r"^    ((?:private )?[\w.]+ (?:%s)\(.*?\n    })" % "|".join(paths),
                            view, re.M | re.S)
        self.assertTrue(any("void show()" in method for method in routes))
        probe = (ROOT / "tests/analysis/NotebookSearchNavigationProbe.java.in").read_text(encoding="utf-8")
        names = ("Notebook", "NotebookViewport", "FolderIndex", "FolderMove", "Reminder", "Recurrence", "Roster")
        with tempfile.TemporaryDirectory() as tmp:
            test = Path(tmp) / "NotebookSearchNavigationProbe.java"
            test.write_text(probe.replace("$ROUTES", "\n".join(routes)), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, test,
                            *(PLANNER / f"{name}.java" for name in names)], check=True, timeout=30)
            for host in ("home", "planner"):
                for case in ("keyboard", "modes", "folder", "move", "refine", "headingMatch", "headingMiss", "emptySearch", "removedOrigin"):
                    with self.subTest(host=host, case=case):
                        subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.planner.NotebookSearchNavigationProbe",
                                        host, case], check=True, timeout=30)
