"""P5 selector: actual owner, Back and typed-folder methods with window/editor doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


def source(name):
    return (PLANNER / (name + ".java")).read_text()


def method(owner, signature):
    text = source(owner)
    start = text.index("    " + signature)
    return text[start:text.index("\n    }", start) + 6]


class NotebookDrawerChoiceTest(unittest.TestCase):
    def test_drawer_uses_own_overlay_and_defers_until_attachment(self):
        pane = source("NotebookPane")
        self.assertIn("new NotebookView(actions, list, surface, shell, this::valid)", pane)
        self.assertIn("main.removeCallbacks(load)", pane)
        self.assertIn("main.post(load)", method("NotebookPane", "private void bind()"))
        load = method("NotebookPane", "private void load()")
        self.assertLess(load.index("!valid()"), load.index("Planner.get(activity)"))
        self.assertNotIn("inlineChoices", source("NotebookView"))
        self.assertIn("if (loaded) syncFloatingMenu()", source("NotebookView"))
        self.assertIn("if (menu != null && menu.back()) return;", source("NotebookView"))
        self.assertIn("() -> actions.guard(this::createFromFloatingMenu)",
                      method("NotebookView", "private void syncFloatingMenu()"))
        for kind in ("Note", "Todo"):
            self.assertIn(f"planner.save{kind}(item, draft, folder)", source(f"{kind}Editor"))
            self.assertIn(f"store.editorParent(old, Reminder.Kind.{kind.upper()}, folder)",
                          source("Planner"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_secured_menu_back_and_editor_ownership(self):
        probe = (ROOT / "tests/analysis/NotebookDrawerProbe.java.in").read_text()
        groups = {
            "NotebookPane": ["private boolean valid()", "public boolean handleBack()"],
            "NotebookView": ["private boolean canFloat(", "boolean atRoot()",
                             "private void createFromFloatingMenu()", "private boolean ownsPage()"],
            "NotebookMenu": ["boolean handlesBack()", "boolean back()"],
            "FolderStore": ["int editorParent("],
        }
        for name, signatures in groups.items():
            probe = probe.replace("$" + name, "\n".join(method(name, sig) for sig in signatures))
        # The extracted Add action preserves its real collapse/dispatch order;
        # non-Android view initialization and persistence are fixture boundaries.
        menu = source("NotebookMenu")
        start = menu.index("        add = action(this, () -> {")
        end = menu.index("\n        });", start) + len("\n        });")
        probe = probe.replace("$ADD", menu[start:end])
        with tempfile.TemporaryDirectory() as path:
            test = Path(path) / "NotebookDrawerProbe.java"
            test.write_text(probe)
            sources = [PLANNER / (name + ".java") for name in
                       ("NotebookMount", "NotebookChoice", "Notebook", "FolderIndex",
                        "Reminder", "Roster", "Recurrence")]
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", path,
                            test, *sources], check=True, timeout=30)
            subprocess.run(["java", "-cp", path, "org.mimikko.launcher.planner.NotebookDrawerProbe", path],
                           check=True, timeout=30)
