"""Compare the offline matrix check to executable archived matrix operations."""
import importlib.util
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location("check_placement", HERE / "check-placement.py")
checker = importlib.util.module_from_spec(spec)
spec.loader.exec_module(checker)


class PlacementTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required for the archived comparison")
    def test_exact_archived_matrix_operations(self):
        root = ROOT / "reference/source"
        source = (root / "def/Live2dModel.java").read_text(encoding="utf-8")
        layout = source.split("            HashMap hashMap = new HashMap();", 1)[1].split(
            "            for (int i3 =", 1)[0]
        self.assertIn('this.bMF.aM', layout)
        layout = layout.replace("this.bPs.t(hashMap)", "load(hashMap, keys)")
        layout = layout.replace("SocializeProtocolConstants.WIDTH", '"width"')
        layout = layout.replace("SocializeProtocolConstants.HEIGHT", '"height"')
        cases = [{}, {"width": 4.2}, {"height": 3.1, "x": .33},
                 {"width": 2.4, "height": 1.5, "center_x": .2, "center_y": .1},
                 {"width": 2.4, "height": 1.5, "x": .2, "y": .1, "center_x": .4, "center_y": -.25,
                  "top": .5, "bottom": -.25, "left": -.13, "right": 1.25}]
        calls = []
        for case in cases:
            fields = ", ".join('"%s", %sf' % (key, value) for key, value in case.items())
            calls.append("p.layout(Map.of(" + fields + "));")
        probe = '''package com.mimikko.live2d.framework;
import java.util.*;
public final class LayoutProbe {
    g bMF;
    boolean load(HashMap<String, Float> store, Map<String, Float> keys) {
        store.putAll(keys);
        return !keys.isEmpty();
    }
    void layout(Map<String, Float> keys) {
        bMF = new g(100f, 200f);
        bMF.aQ(2f);
        bMF.w(0f, 0f);
        HashMap<String, Float> hashMap = new HashMap<>();
        EXACT_LAYOUT
        f view = new f();
        view.scale(1.5f, 1.25f);
        view.translate(.13f, -.57f);
        float[] combined = new float[16];
        f.a(view.getArray(), bMF.getArray(), combined);
        for (float value : combined) System.out.print(Float.toHexString(value) + " ");
        System.out.println();
    }
    public static void main(String[] args) {
        LayoutProbe p = new LayoutProbe();
        CALLS
    }
}
'''.replace("EXACT_LAYOUT", layout).replace("CALLS", "\n".join(calls))
        with tempfile.TemporaryDirectory() as out:
            path = Path(out) / "LayoutProbe.java"
            path.write_text(probe, encoding="utf-8")
            framework = root / "com/mimikko/live2d/framework"
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", out,
                            path, framework / "f.java", framework / "g.java"], check=True, timeout=20)
            result = subprocess.run(["java", "-cp", out, "com.mimikko.live2d.framework.LayoutProbe"],
                                    check=True, capture_output=True, text=True, timeout=15)
        actual = [tuple(float.fromhex(value) for value in line.split())
                  for line in result.stdout.splitlines()]
        expected = [checker.composed((100, 200), {"layout": case}, (1.5, 1.25, .13, -.57))
                    for case in cases]
        self.assertEqual(expected, actual)
        self.assertNotEqual(actual[0], actual[3], "the authored placement must not reduce to the default")

    def test_cli_matches_the_authored_factor_not_the_default(self):
        with tempfile.TemporaryDirectory() as out:
            descriptor = Path(out) / "setting.json"
            descriptor.write_text('{"layout":{"height":1,"center_x":0,"center_y":0}}')
            args = [sys.executable, "-B", str(HERE / "check-placement.py"), str(descriptor),
                    "--canvas", "16", "32", "--view", "1", "1", "0", "0", "--placement"]
            reviewed = [".03125", "0", "0", "0", "0", "-.03125", "0", "0",
                        "0", "0", "1", "0", "-.25", ".5", "0", "1"]
            matched = subprocess.run(args + reviewed, capture_output=True, text=True, timeout=10)
            self.assertEqual(0, matched.returncode, matched.stderr)
            reviewed[0], reviewed[5], reviewed[12], reviewed[13] = ".125", "-.125", "-1", "2"
            prior = subprocess.run(args + reviewed, capture_output=True, text=True, timeout=10)
            self.assertEqual(1, prior.returncode, prior.stderr)
            self.assertTrue(prior.stdout.startswith("DIFFERENT "))
            descriptor.write_text('{"layout":{"x":0,"x":1}}')
            blocked = subprocess.run(args + reviewed, capture_output=True, text=True, timeout=10)
            self.assertEqual(2, blocked.returncode, blocked.stderr)
            self.assertNotIn(str(descriptor), blocked.stdout + blocked.stderr)

    def test_cli_blocks_degenerate_and_unbounded_input_quietly(self):
        with tempfile.TemporaryDirectory() as out:
            root = Path(out)
            descriptor = root / "subject.json"
            matrix = ["0"] * 16
            matrix[10] = matrix[15] = "1"
            args = ["--canvas", "16", "32", "--view", "1e-22", "1e-22", "0", "0",
                    "--placement", *matrix]

            def blocked(path):
                run = subprocess.run([sys.executable, "-B", str(HERE / "check-placement.py"),
                                      str(path), *args],
                                     capture_output=True, text=True, timeout=3)
                self.assertEqual(2, run.returncode, run.stdout + run.stderr)
                self.assertTrue(run.stdout.startswith("BLOCKED "))
                self.assertEqual("", run.stderr)
                self.assertNotIn(str(path), run.stdout)

            for body in ('{"layout":{"width":1e-22,"x":0,"y":0}}',
                         '{"layout":{"x":' + "9" * 420 + '}}'):
                with self.subTest(length=len(body)):
                    descriptor.write_text(body)
                    blocked(descriptor)
            descriptor.write_text("{}")
            regular = [".125", "0", "0", "0", "0", "-.125", "0", "0",
                       "0", "0", "1", "0", "-1", "2", "0", "1"]
            args = ["--canvas", "16", "32", "--view", "1", "1", "0", "0",
                    "--placement", *regular]
            control = subprocess.run([sys.executable, "-B", str(HERE / "check-placement.py"),
                                      str(descriptor), *args],
                                     capture_output=True, text=True, timeout=3)
            self.assertEqual(0, control.returncode, control.stderr)
            if hasattr(os, "mkfifo"):
                with self.subTest(path="FIFO with no writer"):
                    fifo = root / "pipe"
                    os.mkfifo(fifo)
                    blocked(fifo)
            if hasattr(os, "O_NOFOLLOW"):
                with self.subTest(path="symlink"):
                    link = root / "link"
                    link.symlink_to(descriptor)
                    blocked(link)
            with self.subTest(path="directory"):
                blocked(root)

    def test_ambiguous_and_unsupported_input_is_not_a_readiness_result(self):
        with self.assertRaises(ValueError):
            checker.unique([("width", 1), ("width", 3)])
        for canvas, layout, view in (
                ((0, 200), {}, (1, 1, 0, 0)),
                ((100, 200), {"width": False}, (1, 1, 0, 0)),
                ((100, 200), {"height": 0}, (1, 1, 0, 0)),
                ((100, 200), {"x": float("nan")}, (1, 1, 0, 0)),
                ((100, 200), {}, (1, 0, 0, 0))):
            with self.subTest(canvas=canvas, layout=layout, view=view), self.assertRaises(ValueError):
                checker.composed(canvas, {"layout": layout}, view)


if __name__ == "__main__":
    unittest.main()
