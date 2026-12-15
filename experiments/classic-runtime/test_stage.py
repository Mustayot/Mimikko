"""Host-only checks for the private runtime staging lifecycle."""
from pathlib import Path
import tempfile
import unittest

from stage import stage


class ClassicStageTest(unittest.TestCase):
    root = Path(__file__).resolve().parents[2]

    def test_gradle_output_parent_may_exist_and_repeat_with_new_sources(self):
        with tempfile.TemporaryDirectory() as work:
            parents = [Path(tempfile.mkdtemp(prefix="classic-", dir=work)) for _ in range(2)]
            results = []
            for parent in parents:
                out = parent / "src"
                self.assertFalse(out.exists())
                stage(self.root, out)
                results.append({path.relative_to(out): path.read_bytes()
                                for path in out.rglob("*.java")})
            self.assertEqual(50, len(results[0]))
            self.assertEqual(results[0], results[1])

    def test_precreated_empty_source_root_and_existing_sources_are_never_reused(self):
        with tempfile.TemporaryDirectory() as work:
            out = Path(work) / "src"
            out.mkdir()
            with self.assertRaises(FileExistsError):
                stage(self.root, out)
            self.assertEqual([], list(out.iterdir()))
            marker = out / "existing.java"
            marker.write_bytes(b"unchanged")
            with self.assertRaises(FileExistsError):
                stage(self.root, out)
            self.assertEqual([marker], list(out.iterdir()))
            self.assertEqual(b"unchanged", marker.read_bytes())


if __name__ == "__main__":
    unittest.main()
