"""Offline controls for engineering documents; no repository files are modified."""

import sys
import unittest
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
