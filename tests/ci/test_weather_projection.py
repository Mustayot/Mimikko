"""Product input-to-payload and fallback boundaries; no network, build or device."""
import hashlib
import importlib.util
from pathlib import Path
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location("weather_catalog", ROOT / "tools/build/weather_catalog.py")
catalog = importlib.util.module_from_spec(spec)
spec.loader.exec_module(catalog)


class Projection(unittest.TestCase):
    def test_project_exact_existing_input(self):
        with tempfile.TemporaryDirectory() as work:
            out = Path(work) / "weather"
            self.assertTrue(catalog.project(ROOT, out))
            self.assertEqual(sorted(p.name for p in out.iterdir()), ["CityPicker-NOTICE", "weather-cities.tsv"])
            self.assertEqual(hashlib.sha256((out / "CityPicker-NOTICE").read_bytes()).hexdigest(),
                             "be5d23021509aea2d7537acb0271028031a444bb1a0d05497a3b3a5ca8479fc3")
            rows = (out / catalog.OUTPUT).read_text(encoding="utf-8").splitlines()
            self.assertEqual(len(rows), 374)
            self.assertEqual(len({r.split("\t")[1][0] for r in rows}), 22)
            self.assertIn("西安\txian", rows)

    def test_missing_or_corrupt(self):
        with tempfile.TemporaryDirectory() as work:
            root = Path(work)
            out = root / "weather"
            self.assertFalse(catalog.project(root, out))
            src = root / catalog.INPUT
            src.parent.mkdir(parents=True)
            src.write_bytes(b"x" * 13312)
            with self.assertRaises(ValueError):
                catalog.project(root, out)
            self.assertFalse(out.exists())
