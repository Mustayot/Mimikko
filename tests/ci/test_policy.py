"""Offline controls for engineering documents; no repository files are modified."""

import sys
import unittest
from tempfile import TemporaryDirectory
from zipfile import ZipFile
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
    def test_only_line_endings_of_unchanged_raw_text_can_be_restored(self):
        with TemporaryDirectory() as temp:
            work = Path(temp)
            source = work / "source"
            sample = work / "vendor.zip"
            files = {
                "assets/unchanged.txt": (b"a\nb\n", b"a\r\nb\n"),
                "res/raw/raw.txt": (b"x\ny", b"x\r\ny"),
                "assets/edited.txt": (b"new\n", b"old\r\n"),
                "assets/binary.bin": (b"\0\n", b"\0\r\n"),
                "res/values/strings.xml": (b"src\n", b"src\r\n"),
            }
            with ZipFile(sample, "w") as archive:
                for name, (decoded, original) in files.items():
                    path = source / name
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_bytes(decoded)
                    archive.writestr(name.replace("raw.txt", "renamed.txt"), original)
            staged = ci.prepare_decode(work, source, sample)
            for name, (decoded, original) in files.items():
                self.assertEqual((source / name).read_bytes(), decoded)
                expected = original if name in {"assets/unchanged.txt", "res/raw/raw.txt"} else decoded
                self.assertEqual((staged / name).read_bytes(), expected)
