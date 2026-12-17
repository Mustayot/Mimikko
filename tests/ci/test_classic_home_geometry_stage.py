"""Targeted controls for private Home geometry staging, not Android evidence."""
import hashlib
import importlib.util
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
SPEC = importlib.util.spec_from_file_location("classic_stage", ROOT / "experiments/classic-runtime/stage.py")
STAGE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(STAGE)


class GeometryStageTest(unittest.TestCase):
    def setUp(self):
        scratch = tempfile.TemporaryDirectory()
        self.addCleanup(scratch.cleanup)
        self.root = Path(scratch.name).resolve()
        self.source = self.root / "build/private-classic-runtime/local-inputs/geometry"
        self.output = self.root / "out"
        self.names = (
            "skins/a/a.moc", "skins/a/a.physics.json", "skins/a/a.hitarea.json",
            "skins/a/b/b.model.json", "skins/a/b/textures/one.png",
            "skins/a/b/textures/two.png", "skins/a/b/textures/three.png",
        )
        self.content = b"fake fixture; this is not media"
        self.sha = hashlib.sha256(self.content).hexdigest()
        for name in self.names + ("unapproved.ogg",):
            p = self.source / name
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(self.content)

    def index(self, names=None):
        before = ("classic-visual-v1\nrelease=historical-formula-geometry-v1\nskin=a\ncolor=b\n"
                  "placement=1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1\nview=1,1,0,0\n")
        content = (before + "".join(f"{k} {len(self.content)} {self.sha}\n"
                                     for k in (names or self.names))).encode("ascii")
        (self.source / "classic-visual-manifest.txt").write_bytes(content)
        return hashlib.sha256(content).hexdigest()

    def test_stage_exact_package_and_no_neighbors(self):
        digest = self.index()
        STAGE.stage_geometry(self.root, self.output, digest)
        packed = self.output / "historical-geometry"
        self.assertEqual({p.relative_to(packed).as_posix() for p in packed.rglob("*") if p.is_file()},
                         set(self.names) | {"classic-visual-manifest.txt"})
        self.assertTrue(all((packed / k).read_bytes() == self.content for k in self.names))
        with self.assertRaises(FileExistsError):
            STAGE.stage_geometry(self.root, self.output, digest)

    def test_bad_input_never_stages(self):
        for names in (self.names[:-1] + ("unapproved.ogg",),
                      self.names[:-1] + ("skins/a/b/textures/../one.png",),
                      self.names[:-1] + (self.names[0],)):
            with self.subTest(names=names), self.assertRaises(ValueError):
                STAGE.stage_geometry(self.root, self.output, self.index(names))
            self.assertFalse(self.output.exists())
        digest = self.index()
        with self.assertRaises(ValueError):
            STAGE.stage_geometry(self.root, self.output, "0" * 64)
        (self.source / self.names[0]).write_bytes(b"x" * len(self.content))
        with self.assertRaises(ValueError):
            STAGE.stage_geometry(self.root, self.output, digest)
        self.assertFalse(self.output.exists())

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_first_latch_and_teardown_controls(self):
        exp = ROOT / "experiments/classic-runtime"
        helper = self.root / "HomeGeometryHost.java"
        helper.write_text(HOST, encoding="utf-8")
        classes = self.root / "classes"
        classes.mkdir()
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                        "-d", str(classes), str(helper),
                        str(exp / "android-visual/VisualSurfaceLease.java"),
                        str(exp / "home-geometry/org/mimikko/launcher/companion/HistoricalGeometryFootprint.java")],
                       check=True)
        subprocess.run(["java", "-cp", str(classes),
                        "org.mimikko.launcher.companion.HomeGeometryHost"], check=True)

    def test_reject_redirected_input(self):
        digest = self.index()
        p = self.source / self.names[0]
        file = self.root / "elsewhere.moc"
        p.rename(file)
        p.symlink_to(file)
        with self.assertRaises(ValueError):
            STAGE.stage_geometry(self.root, self.output, digest)
        self.assertFalse(self.output.exists())


HOST = """package org.mimikko.launcher.companion;
public final class HomeGeometryHost {
    static void expect(boolean pass) { if (!pass) throw new AssertionError(); }
    public static void main(String[] args) throws Exception {
        VisualSurfaceLease live = new VisualSurfaceLease();
        live.begin(42);
        live.updated(); // unrelated update before drawing
        live.beforeSwap();
        expect(!live.returnedOnUi());
        expect(!live.inspectable(true, 44));
        live.updated();
        expect(!live.inspectable(true, 42));
        expect(live.inspectable(true, 44));
        expect(!live.inspectable(false, 44)); // replaced Home
        expect(live.destroyed());
        expect(!live.inspectable(true, 45)); // late signal after detach
        VisualSurfaceLease lost = new VisualSurfaceLease();
        lost.begin(11);
        lost.beforeSwap();
        expect(!lost.destroyed()); // transfer release to asynchronous worker completion
        lost.updated();
        expect(lost.returnedOnUi());
        expect(!lost.returnedOnUi());
        expect(!lost.inspectable(true, 77));
        int[] picture = new int[400 * 560];
        expect(!HistoricalGeometryFootprint.positive(picture, 5000, 5000));
        for (int y = 200; y < 300; ++y) {
            for (int x = 120; x < 220; ++x) picture[y * 400 + x] = 0xff943717;
        }
        expect(VisualSurfaceLease.copiedVisible(picture, picture.clone()) == 10000);
        expect(HistoricalGeometryFootprint.positive(picture, 10002, 10000));
        expect(!HistoricalGeometryFootprint.positive(picture, 5000, 10000));
        int[] wrong = picture.clone();
        wrong[0] = 1;
        try {
            VisualSurfaceLease.copiedVisible(picture, wrong);
            throw new AssertionError("untouched sentinel destination admitted");
        } catch (java.io.IOException expected) { }
    }
}
"""


if __name__ == "__main__":
    unittest.main()
