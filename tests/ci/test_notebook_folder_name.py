"""P5/Planner folder prompt production callbacks on synthetic UI and storage."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class NotebookFolderNameTest(unittest.TestCase):
    def test_folder_prompt_dispatch(self):
        source = (PLANNER / "FolderDialogs.java").read_text(encoding="utf-8")
        dialog = source[source.index("final class FolderDialogs"):]
        dialog = dialog.replace("final class FolderDialogs", "static final class FolderDialogs", 1)
        dialog = dialog.replace("android.R.string.", "R.string.")
        dialog = dialog.replace("R.string.cancel", "77").replace("R.string.ok", "78")
        probe = (ROOT / "tests/analysis/NotebookFolderNameProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            generated = Path(tmp) / "NotebookFolderNameProbe.java"
            generated.write_text(probe.replace("@DIALOG@", dialog),
                                 encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-d", tmp, generated], check=True, timeout=30)
            for case in ("new", "retire", "rename"):
                with self.subTest(case=case):
                    subprocess.run(["java", "-cp", tmp,
                                    "org.mimikko.launcher.planner.NotebookFolderNameProbe", case],
                                   check=True, timeout=30)
