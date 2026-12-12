"""Offline controls for engineering documents; no repository files are modified."""

import sys
import unittest
from tempfile import TemporaryDirectory
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import ci


class EngineeringDocumentTests(unittest.TestCase):
    def check(self, text):
        ci.check_document("docs/test.md", text.encode(), {"README.md"})

    def test_links_and_code_examples(self):
        self.check("# Test\n[Root](../README.md#usage)\n~~~\n# Example\n[x](missing)\n~~~\n## Sources\n")

    def test_invalid_documents_fail(self):
        for text in ("# Test\n", "# Test\r\n## Sources\r\n", "# Test\n# Duplicate\n## Sources\n",
                     "# Test\n[Root](../readme.md)\n## Sources\n", "# Test\n## Sources"):
            with self.subTest(text=text), self.assertRaises(SystemExit):
                self.check(text)


class StagingTests(unittest.TestCase):
    def test_only_selected_text_changes_in_the_temporary_copy(self):
        with TemporaryDirectory() as temp:
            work = Path(temp)
            source = work / "source"
            files = {
                "assets/a.txt": b"a\nb\n",
                "assets/binary.bin": b"\0\n",
                "assets/c.txt": b"not selected\n",
                "res/raw/z.txt": b"x\ny",
                "res/values/strings.xml": b"not raw\n",
            }
            for name, data in files.items():
                path = source / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(data)
            staged = ci.prepare_decode(work, source, {0: 2, 2: 1})
            for name, data in files.items():
                self.assertEqual((source / name).read_bytes(), data)
                if name in {"assets/a.txt", "res/raw/z.txt"}:
                    data = data.replace(b"\n", b"\r\n")
                self.assertEqual((staged / name).read_bytes(), data)

    def test_changed_or_missing_slot_fails(self):
        with TemporaryDirectory() as temp:
            work = Path(temp)
            source = work / "source"
            (source / "assets").mkdir(parents=True)
            (source / "assets/file").write_bytes(b"one\n")
            with self.assertRaises(SystemExit):
                ci.prepare_decode(work / "drift", source, {0: 2})
            with self.assertRaises(SystemExit):
                ci.prepare_decode(work / "missing", source, {1: 1})
