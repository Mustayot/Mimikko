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


class ProjectReadmeTests(unittest.TestCase):
    def test_bilingual_landing_pages(self):
        for path in ci.PROJECT_READMES:
            other = next(iter(ci.PROJECT_READMES - {path}))
            with self.subTest(path=path):
                text = (f'<div align="center">\n<h1>M I M I K K O</h1>\n'
                        f'<a href="{other}">Language</a>\n'
                        '<img src="https://example.org/badge" alt="Version">\n'
                        '<a href="docs/architecture/">Architecture</a>\n</div>\n### Origins\n')
                ci.check_document(path, text.encode(),
                                  ci.PROJECT_READMES | {"docs/architecture/overview.md"})
                ci.check_document(path, b"# Mimikko\n", ci.PROJECT_READMES)

    def test_landing_pages_reject_invalid_documents(self):
        for path in ci.PROJECT_READMES:
            for text in ('<p>Missing title</p>\n', '<h1>Title</h1>\n# Duplicate\n',
                         '<h1>Title</h1>\n<h1>Duplicate</h1>\n',
                         '<h1>Title</h1>\n<a href="missing.md">Link</a>\n',
                         '<h1>Title</h1>\n<img src="missing.png">\n',
                         '<h1>Title</h1>\n[x](missing.md)\n',
                         '<h1>Title</h1>\r\n', '<h1>Title</h1>', '\ufeff<h1>Title</h1>\n'):
                with self.subTest(path=path, text=text), self.assertRaises(SystemExit):
                    ci.check_document(path, text.encode(), ci.PROJECT_READMES)

    def test_engineering_rules_are_unchanged(self):
        for path in ('AGENTS.md', 'docs/development/README.md'):
            for text in ('<h1>Title</h1>\n## Sources\n', '# Title\n'):
                with self.subTest(path=path, text=text), self.assertRaises(SystemExit):
                    ci.check_document(path, text.encode(), ci.PROJECT_READMES)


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
