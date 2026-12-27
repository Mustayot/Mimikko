"""Exercise the native P5 file/menu/deletion owners against platform chronology doubles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class NotebookDeleteOwnershipTest(unittest.TestCase):
    def verify(self, *cases):
        template = (ROOT / "tests/analysis/NotebookDeleteOwnershipProbe.java.in").read_text()
        actors = []
        for name in ("NotebookActions", "FolderDialogs"):
            java = (PLANNER / (name + ".java")).read_text(encoding="utf-8")
            actors.append("static " + java[java.index("final class "):])
        source = template.replace("$PRODUCTION", "\n".join(actors))
        resource_names = sorted(set(re.findall(r"(?<!android\.)R\.string\.(\w+)", source)))
        fields = " ".join(f"static final int {name} = {i};"
                          for i, name in enumerate(resource_names, 100))
        source = source.replace("$RESOURCES", "static final class string { " + fields + " }")
        with tempfile.TemporaryDirectory() as temp:
            java = Path(temp) / "NotebookDeleteOwnershipProbe.java"
            java.write_text(source, encoding="utf-8")
            subprocess.run(["java", str(java), *cases], check=True, timeout=25)

    def test_dismissed_confirmation_cannot_delete(self):
        for target in ("file", "folder"):
            with self.subTest(target=target):
                self.verify("canceled:" + target)

    def test_covered_confirmation_cannot_delete(self):
        for target in ("file", "folder"):
            with self.subTest(target=target):
                self.verify("covered:" + target)

    def test_private_exact_control_and_row_required(self):
        self.verify(*(f"{case}:{target}" for case in ("security-lost", "detached", "target-stale")
                      for target in ("file", "folder")))

    def test_only_live_native_affirmative_can_commit_once(self):
        self.verify("valid-and-paused:file", "valid-and-paused:folder",
                    "valid-alternative:file", "valid-alternative:folder")

    def test_cancel_disarms_before_the_queued_framework_dismiss(self):
        for target in ("file", "folder"):
            with self.subTest(target=target):
                self.verify("cancel-fifo:" + target)
