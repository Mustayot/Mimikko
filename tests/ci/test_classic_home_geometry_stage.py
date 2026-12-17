"""Targeted controls for private Home geometry staging, not Android evidence."""
import hashlib
import importlib.util
from pathlib import Path
import re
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

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_hide_attachment_refresh_and_retirement(self):
        source = (ROOT / "app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java").read_text()
        methods = ("geometryPresent", "stopGeometryPreview", "updateGeometryPreview",
                   "desktopHidesFigure", "setResumed")
        actual = [re.search(r"(?m)^    (?:private|public) \w+ " + name
                            + r"\([^\n]*\) \{\n.*?^    }", source, re.S).group() for name in methods]
        header = self.root / "GeometryOwnerHost.java"
        header.write_text(OWNER_HOST.replace("/* METHODS */", "\n".join(actual)), encoding="utf-8")
        stub = self.root / "DesktopStore.java"
        stub.write_text("package com.android.launcher3; public final class DesktopStore {"
                        " public static boolean hide; public static boolean hideBird(Object c) { return hide; } }",
                        encoding="utf-8")
        classes = self.root / "owner-classes"
        classes.mkdir()
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                        "-d", str(classes), str(header), str(stub)], check=True)
        subprocess.run(["java", "-cp", str(classes),
                        "org.mimikko.launcher.companion.GeometryOwnerHost"], check=True)
        self.assertRegex(source, r"boolean onPreDraw\(\) \{\s+updateGeometryPreview\(\);")

    def test_caption_only_after_current_latched_footprint(self):
        file = (ROOT / "experiments/classic-runtime/home-geometry/org/mimikko/launcher/companion"
                / "LocalHomeGeometryPreview.java")
        source = file.read_text()
        constructor = re.search(r"(?ms)^    LocalHomeGeometryPreview\(.*?^    }", source).group()
        retire = re.search(r"(?ms)^    private void retire\(\).*?^    }", source).group()
        latch = re.search(r"(?ms)^    private void latch\(.*?^    }", source).group()
        self.assertLess(constructor.index("label.setVisibility(INVISIBLE)"),
                        constructor.index("addView(label"))
        self.assertIn("label.setVisibility(INVISIBLE)", retire)
        self.assertEqual(source.count("label.setVisibility(VISIBLE)"), 1)
        self.assertLess(latch.index("w.lease.inspectable"), latch.index("HistoricalGeometryFootprint.positive"))
        self.assertLess(latch.index("HistoricalGeometryFootprint.positive"),
                        latch.index("label.setVisibility(VISIBLE)"))

    def test_reject_redirected_input(self):
        digest = self.index()
        p = self.source / self.names[0]
        file = self.root / "elsewhere.moc"
        p.rename(file)
        p.symlink_to(file)
        with self.assertRaises(ValueError):
            STAGE.stage_geometry(self.root, self.output, digest)
        self.assertFalse(self.output.exists())


OWNER_HOST = """package org.mimikko.launcher.companion;
import com.android.launcher3.DesktopStore;
class Context {}
class BuildConfig { static boolean DEBUG = true; }
class ClassicReadiness {
    static boolean catalog;
    static boolean hasOriginalSource() { return catalog; }
}
class View {
    boolean displayed;
    Object parent;
    Object getParent() { return parent; }
}
class LocalHomeGeometryPreview extends View implements HomeCompanion.GeometryPreview {
    static int made;
    LocalHomeGeometryPreview(Context context) { ++made; }
    public boolean framePresented() { return displayed; }
}
class HomeCompanion {
    interface GeometryPreview { boolean framePresented(); }
    interface ResumeInput { void setResumed(boolean value); }
    Runnable cardsAction = () -> {};
    final ResumeInput returnInput = value -> {};
    final class Cards { void refreshWeather() { cardsAction.run(); } }
    final Cards cards = new Cards();
    final Object launcher = new Object();
    Object wardrobeOrigin;
    long wardrobeDialogRevision;
    boolean geometryUnavailable, resumed, visible = true;
    View geometryPreview;
    View lastRemoved;
    int invalidates;
    static class LayoutParams { static final int MATCH_PARENT = -1; }
    Context getContext() { return new Context(); }
    boolean canPrepareClassic() { return resumed; }
    boolean canPresentCharacter() { return visible; }
    void addView(View v, int width, int height) { v.parent = this; }
    void removeView(View v) { v.parent = null; lastRemoved = v; }
    void cancelStartup() {}
    void cancelPreparation() {}
    void cancelWardrobe() {}
    void prepareClassic() {}
    void stop() { stopGeometryPreview(); }
    void invalidate() { ++invalidates; }
    /* METHODS */
    static void expect(boolean pass) { if (!pass) throw new AssertionError(); }
    static void controls() {
        HomeCompanion home = new HomeCompanion();
        DesktopStore.hide = true;
        home.setResumed(true);
        home.updateGeometryPreview();
        expect(LocalHomeGeometryPreview.made == 0 && home.geometryPreview == null);
        DesktopStore.hide = false;
        home.updateGeometryPreview();
        View old = home.geometryPreview;
        expect(old != null && old.parent == home && !home.geometryPresent());
        old.displayed = true;
        expect(home.geometryPresent());
        DesktopStore.hide = true;
        home.updateGeometryPreview();
        expect(home.lastRemoved == old && old.parent == null && !home.geometryPresent());
        home.updateGeometryPreview();
        expect(LocalHomeGeometryPreview.made == 1);
        DesktopStore.hide = false;
        home.updateGeometryPreview();
        View next = home.geometryPreview;
        expect(next != null && next != old && !home.geometryPresent());
        DesktopStore.hide = true;
        home.cardsAction = () -> expect(home.geometryPreview == null);
        home.setResumed(true);
        expect(home.lastRemoved == next && next.parent == null && home.invalidates == 2);
        DesktopStore.hide = false;
        ClassicReadiness.catalog = true;
        home.updateGeometryPreview();
        expect(home.geometryPreview == null && LocalHomeGeometryPreview.made == 2);
    }
}
public final class GeometryOwnerHost {
    public static void main(String[] args) { HomeCompanion.controls(); }
}
"""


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
