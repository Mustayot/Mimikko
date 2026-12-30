"""Execute the Android adapter's motion commands with the staged L3 MTN parser and queues."""
from pathlib import Path
import subprocess
import tempfile
import unittest

from stage import repair

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


class MotionEnqueueTest(unittest.TestCase):
    def test_donor_overwrites_the_next_order_until_its_draw_consumes_it(self):
        source = (ROOT / "reference/source/com/mimikko/live2d/view/a.java").read_text(encoding="utf-8")
        sender = source.split("void a(ServantOrder servantOrder)", 1)[1].split("\n    }", 1)[0]
        frame = source.split("void f(GL10 gl10)", 1)[1].split("\n    }", 1)[0]
        self.assertIn("this.bQz = servantOrder;", sender)
        self.assertLess(frame.index("a(this.bQz, true);"), frame.index("this.bQz = null;"))
        consume = source.split("void a(ServantOrder servantOrder, boolean z)", 1)[1].split("\n    }", 1)[0]
        self.assertIn("playSound(servantOrder);", consume)
        self.assertIn("this.bQu.eS(servantOrder.getSoundPath());", consume)
        self.assertIn("if (z && auh.eT(servantOrder.getMotionPath()))", consume)
        self.assertLess(consume.index("this.bQu.c(servantOrder.getMotionPath()"),
                        consume.index("auc.Yt().d(this.mContext, (long) servantOrder.getDurMsec())"))
        controller = (ROOT / "reference/source/com/mimikko/servant/service/"
                      "ServantControllerService.java").read_text(encoding="utf-8")
        idle = controller.split("void cM(long j)", 1)[1].split("\n    }", 1)[0]
        self.assertIn("this.mHandler.postDelayed(this.cgu, j + 10);", idle)

    def test_donor_shortens_previous_motion_at_native_queue_entry(self):
        java = ROOT / "reference/source"
        model = (java / "def/Live2dModel.java").read_text()
        enqueue = model.split("public void c(String str, int i, int i2)", 1)[1].split("\n    }", 1)[0]
        self.assertIn("this.bMH.a(R, false);", enqueue)
        queue = (java / "jp/live2d/motion/d.java").read_text()
        successor = queue.split("public int a(jp.live2d.motion.a aVar", 1)[1].split("\n    }", 1)[0]
        self.assertLess(successor.index("aVar2.dg(aVar2.dMM.aLR());"), successor.index("this.a.add(aVar3);"))
        fade = queue.split("public void dg(long j)", 1)[1].split("\n        }", 1)[0]
        self.assertIn("long aMp = bvl.aMp() + j;", fade)
        self.assertIn("if (this.f < 0 || aMp < this.f)", fade)

    def test_original_visible_view_keeps_its_gaze_when_the_surface_changes(self):
        view = (ROOT / "reference/source/com/mimikko/live2d/view/Live2dView.java").read_text()
        manager = (ROOT / "reference/source/com/mimikko/live2d/view/a.java").read_text()
        renderer = (ROOT / "reference/source/com/mimikko/live2d/view/b.java").read_text()
        self.assertEqual(view.count("this.bQK = new m();"), 1)
        self.assertIn("this.bQK = new m();",
                      view.split("void setLive2DManager(a aVar)", 1)[1].split("\n    }", 1)[0])
        self.assertNotIn("bQK", view.split("void setupView(int i, int i2)", 1)[1].split("\n    }", 1)[0])
        self.assertIn("this.bQv.setupView(i, i2);",
                      manager.split("void onSurfaceChanged(GL10 gl10, int i, int i2)", 1)[1].split("\n    }", 1)[0])
        creation = renderer.split("void onSurfaceCreated(", 1)[1].split("\n    }", 1)[0]
        self.assertNotIn("this.bQB", creation)
        self.assertIn("this.bQB.s(this.bQK.getX(), this.bQK.getY());", view)

    def test_original_resizes_without_replacing_its_physically_moving_model(self):
        java = ROOT / "reference/source"
        manager = (java / "com/mimikko/live2d/view/a.java").read_text()
        resize = manager.split("void onSurfaceChanged(GL10 gl10, int i, int i2)", 1)[1].split("\n    }", 1)[0]
        self.assertIn("this.bQv.setupView(i, i2);", resize)
        self.assertNotIn("this.bQu", resize)
        view = (java / "com/mimikko/live2d/view/Live2dView.java").read_text()
        viewport = view.split("void setupView(", 1)[1].split("\n    }", 1)[0]
        self.assertNotIn("bQI", viewport)
        self.assertIn("this.bQI.update();", view)
        self.assertIn("this.bQB.i(this.bQI.Yx(),", view)
        renderer = (java / "com/mimikko/live2d/view/b.java").read_text()
        self.assertIn("aud Zm = this.bQB.Zm();", renderer)
        self.assertIn("Zm.update();", renderer)
        model = (java / "def/Live2dModel.java").read_text()
        self.assertIn("this.bMK.a(this.bME);", model)

    def test_original_declared_pose_uses_model_identity_not_viewport(self):
        framework = ROOT / "archived/decoded/smali/com/mimikko/live2d/framework/k.smali"
        apply = framework.read_text().split(".method public a(Ljp/live2d/ALive2DModel;)V", 1)[1]
        apply = apply.split(".end method", 1)[0]
        self.assertIn("->equals(Ljava/lang/Object;)Z", apply)
        self.assertIn("->d(Ljp/live2d/ALive2DModel;)V", apply)
        self.assertIn("->lastTime:J", apply)
        manager = (ROOT / "archived/decoded/smali/com/mimikko/live2d/view/a.smali").read_text()
        resize = manager.split(".method public declared-synchronized onSurfaceChanged(", 1)[1]
        resize = resize.split(".end method", 1)[0]
        self.assertIn("->setupView(II)V", resize)
        self.assertNotIn("->bQu:", resize)

    def test_original_draw_deadline_controls_admission_as_well_as_idle(self):
        source = ROOT / "archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali"
        smali = source.read_text()
        deadline = smali.split(".method public cM(J)V", 1)[1].split(".end method", 1)[0]
        eligibility = smali.split(".method private synthetic ak(", 1)[1].split(".end method", 1)[0]
        self.assertIn("->elapsedRealtime()J", deadline)
        self.assertIn("iput-wide v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diL:J", deadline)
        self.assertIn("iget-wide v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diL:J", eligibility)
        manager = ROOT / "archived/decoded/smali/com/mimikko/live2d/view/a.smali"
        self.assertIn("->d(Landroid/content/Context;J)V", manager.read_text())

    def test_donor_forces_only_dotted_priority_two_app_requests(self):
        original = (ROOT / "archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali").read_text()
        dispatch = original.split(".method private synthetic a(Ljava/lang/String;Ljava/lang/String;Z", 1)[1]
        dispatch = dispatch.split(".end method", 1)[0]
        self.assertIn("const/16 v1, 0x2e", dispatch)
        self.assertIn("Ljava/lang/String;->indexOf(I)I", dispatch)
        self.assertIn("if-lez v1", dispatch)
        self.assertIn("->getPriority()I", dispatch)
        self.assertIn("const/4 v4, 0x2", dispatch)
        self.assertIn("if-ne v1, v4", dispatch)

    def test_original_home_manager_keeps_model_through_ordinary_pause(self):
        paths = (
            "archived/decoded/smali/com/mimikko/live2d/view/a.smali",
            "archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali",
            "archived/decoded/smali_classes3/def/bkx.smali",
        )
        for path in paths:
            source = (ROOT / path).read_text(encoding="utf-8")
            for name in ("onPause", "onResume"):
                body = source.split(".method public " + name + "()V", 1)[1].split(".end method", 1)[0]
                self.assertNotIn("->Zi()V", body)
                self.assertNotIn("->bQu:Ldef/aud;", body)
                self.assertNotIn("->bQw:Z", body)
        manager = (ROOT / paths[0]).read_text(encoding="utf-8")
        self.assertIn("->bQu:Ldef/aud;", manager.split(".method private declared-synchronized Zi()V", 1)[1]
                      .split(".end method", 1)[0])
        surface = (ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicSurface.java").read_text()
        for signature in ("protected void onDetachedFromWindow()", "public void onSurfaceTextureAvailable(",
                          "public void onSurfaceTextureSizeChanged(", "public boolean onSurfaceTextureDestroyed("):
            native_event = surface[surface.index(signature):]
            self.assertIn("discardPausedPaint();", native_event.split("\n    }", 1)[0])

    def test_original_m128_keeps_the_same_undetached_bound_model(self):
        java = ROOT / "reference/source"
        activity = (java / "com/mimikko/servant/function/servant/ServantPageActivity.java").read_text()
        self.assertEqual(activity.count("this.dhH = new bkz(this);"), 1)
        self.assertIn("this.dhI.run();", activity.split("protected void onStart()", 1)[1].split("\n    }", 1)[0])
        self.assertIn("this.dhJ.run();", activity.split("protected void onStop()", 1)[1].split("\n    }", 1)[0])
        presenter = (java / "def/ServantViewPresenter.java").read_text()
        self.assertIn("this.dia.b(this.dif);", presenter.split("public void onResume()", 1)[1].split("\n    }", 1)[0])
        self.assertIn("this.dia.onPause();", presenter.split("public void onPause()", 1)[1].split("\n    }", 1)[0])
        manager = (java / "com/mimikko/live2d/view/a.java").read_text()
        bound = manager.split("public void b(InterfaceC0037a interfaceC0037a)", 1)[1].split("\n    }", 1)[0]
        self.assertIn("if (Zf())", bound)
        self.assertIn("onResume();", bound)
        for name in ("onPause", "onResume"):
            lifecycle = manager.split("public void " + name + "()", 1)[1].split("\n    }", 1)[0]
            self.assertNotIn("bQu", lifecycle)
            self.assertNotIn("Zi()", lifecycle)
            self.assertNotIn("bQw", lifecycle)
        view = (java / "com/mimikko/live2d/view/Live2dView.java").read_text()
        attach = view.split("protected void onAttachedToWindow()", 1)[1].split("\n    }", 1)[0]
        self.assertIn("this.bQB.Zg();", attach)  # A genuine detached/re-attached view reloads.
        model = (java / "def/Live2dModel.java").read_text()
        update = model.split("public void update()", 1)[1].split("\n    }", 1)[0]
        self.assertLess(update.index("this.bME.aLe()"), update.index("this.bMH.b(this.bME)"))
        self.assertLess(update.index("this.bMI.b(this.bME)"), update.index("this.bME.aLf()"))

    def test_body_lip_and_restored_fades_only_sample_on_draw(self):
        source = HERE / "android/org/mimikko/launcher/companion/ClassicGles.java"
        java = source.read_text(encoding="utf-8")
        imports = [line for line in java.splitlines()
                   if line.startswith(("import def.bvl;", "import jp.live2d.motion."))]
        begin = java.index("    @Override public void idle()")
        end = java.index("    @Override public void position", begin)
        commands = java[begin:end].replace("@Override public", "public").replace(
            "ClassicSurface.Model.", "TextureRun.Model.")
        begin_look = java.index("    @Override public void look(")
        end_look = java.index("    @Override public ClassicFrame draw(", begin_look)
        physics_start = java.index("    private static final class HairFrame")
        look = java[begin_look:physics_start]
        physics_draw = next(line for line in java.splitlines() if "strand.a(model, poseMillis" in line)
        physics_frame = java[physics_start:java.index(
            "    @Override public ClassicSurface.Model.HairState sampleHair")].replace("ClassicSurface.Model", "Model")
        accel = (ROOT / "reference/source/def/AccelHelper.java").read_text(encoding="utf-8")

        def original_method(signature):
            start = accel.index(signature)
            return accel[start:accel.index("\n    }", start) + len("\n    }")]

        roll_fields = "\n".join(line.replace(" static ", " ") for line in accel.splitlines()
                                if line.startswith(("    private static float bP", "    private static long bPE",
                                                    "    private float[] bPO")))
        donor_roll = roll_fields + "\n" + "\n".join(original_method(signature) for signature in (
            "    private float aS(", "    public void k(", "    public void update()", "    public float Yx()"))
        donor_roll = donor_roll.replace("bvl.aMp()", "now")
        motion_start = java.index("    private static final class SettledFrame")
        pose_start = java.index("    @Override public ClassicPose.Drawn samplePose")
        physics_transfer = java[java.index("    @Override public ClassicSurface.Model.HairState sampleHair"):
                                motion_start].replace("ClassicSurface.Model", "Model")
        settled_transfer = java[motion_start:pose_start].replace("ClassicSurface.Model", "Model")
        pose_transfer = java[pose_start:end_look]
        surface = (ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicSurface.java").read_text()
        resize = surface[surface.index("    @Override public void onSurfaceTextureSizeChanged("):
                         surface.index("    @Override public boolean onSurfaceTextureDestroyed(")]
        resize = resize.replace("@Override ", "").replace("Graphics.LOOP", "loop")
        recovery = surface[surface.index("    private boolean recoverContext("):
                           surface.index("    private void stop()")]
        native_open = surface[surface.index("    private void open()"):
                              surface.index("    private boolean recoverContext(")]
        native_open = native_open.replace("void open(", "void openActual(").replace(
            "open(false,", "openActual(false,").replace("Graphics.LOOP", "loop").replace(
            "trackingScene = scene;", "latest = trackingScene = scene;")
        lifecycle = surface[surface.index("    @Override public void resume("):
                            surface.index("    @Override public void idle()")]
        lifecycle = lifecycle.replace("@Override ", "").replace("open();", "openActual();").replace(
            "Graphics.LOOP", "loop")
        has_basis = "private static final class ForegroundBasis" in surface
        cover_start = ("    private static final class ForegroundBasis" if has_basis else
                       "    @Override public BooleanSupplier retireForPassiveBackdrop()")
        cover = surface[surface.index(cover_start):surface.index("    @Override public void bind(")]
        cover = cover.replace("@Override ", "").replace("Graphics.LOOP", "loop")
        cover_fields = ("ForegroundBasis retiredForegroundBasis; Model.SettledMotion offeredForegroundBasis; "
                        "long foregroundBasisDetachEpoch;" if has_basis else "")
        cover += ("\nObject takeCover() { return takeRetiredForegroundBasis(); }"
                  "\nvoid offerCover(Object basis) { offerForegroundBasis(basis); }"
                  "\nBooleanSupplier coverNative() { return retiredForegroundBasisNative(); }"
                  "\nvoid detachCycle() { foregroundBasisDetachEpoch++; }" if has_basis else
                  "\nObject takeCover() { return null; }\nvoid offerCover(Object basis) {}"
                  "\nBooleanSupplier coverNative() { return null; }\nvoid detachCycle() {}")
        bridge = (ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicHomePlayback.java").read_text()
        resize_owner = next(line for line in bridge.splitlines() if "boolean ownsResize(" in line)
        basis_capability = next((line for line in bridge.splitlines() if "boolean canCarryForegroundBasis(" in line),
                                "boolean canCarryForegroundBasis() { return false; }")
        shared_policy = next((line for line in bridge.splitlines() if "sharedOriginalForeground = " in line),
                             "sharedOriginalForeground = false;")
        model = surface[surface.index("    interface Model {"):surface.index("    interface Factory ")]
        scene = surface[surface.index("    private static final class ResizedLook"):surface.rindex("\n}")]
        begin = surface.index("    @Override public void omitBody()")
        end = surface.index("    @Override public void lip", begin)
        surface_omission = surface[begin:end].replace("@Override ", "").replace("Graphics.LOOP", "loop")
        begin = surface.index("    @Override public boolean queueOrder(")
        end = surface.index("    @Override protected void onDetachedFromWindow", begin)
        surface_order = surface[begin:end].replace("@Override ", "")
        manager = (ROOT / "reference/source/com/mimikko/live2d/view/a.java").read_text()
        slot_start = manager.index("        if (this.bQz != null")
        donor_slot = manager[slot_start:manager.index("\n    }", slot_start)]
        order_start = manager.index("    public void a(ServantOrder servantOrder, boolean z)")
        donor_order = manager[order_start:manager.index("\n    }", order_start) + len("\n    }")]
        with tempfile.TemporaryDirectory() as out:
            tmp = Path(out)
            paths = []
            for name in ("def/bvj", "def/bvk", "def/bvl", "def/bvo", "def/bvp",
                         "jp/live2d/motion/a", "jp/live2d/motion/b", "jp/live2d/motion/d",
                         "jp/live2d/physics/PhysicsHair"):
                donor = (ROOT / "reference/source" / (name + ".java")).read_text(encoding="utf-8")
                path = tmp / (name.split("/")[-1] + ".java")
                source = repair(name, donor)
                if name == "def/bvl":
                    source = source.replace("System.nanoTime()", "298002000000L")
                path.write_text(source, encoding="utf-8")
                paths.append(path)
            files = {
                "ALive2DModel.java": MODEL,
                "b.java": """package jp.live2d;
public class b {
    int k = 2;
    float[] q = new float[k];
    public float qY(int id) { return 1f; }
    public float qZ(int id) { return -1f; }
    public float qQ(int id) { return ALive2DModel.last(); }
}""",
                "bvi.java": """package def;
public final class bvi { public static void n(String format, Object... args) {} }""",
                "Probe.java": (PROBE.replace("IMPORTS", "\n".join(imports)).replace("COMMANDS", commands)
                               .replace("EXACT_RESIZE_OWNER", resize_owner)
                               .replace("EXACT_FOREGROUND_CAPABILITY", basis_capability)
                               .replace("EXACT_SHARED_POLICY", shared_policy)
                               .replace("EXACT_ACCEL_ROLL", donor_roll)
                               .replace("EXACT_RESIZE", resize).replace("EXACT_RECOVERY", recovery)
                               .replace("EXACT_NATIVE_OPEN", native_open).replace("EXACT_LIFECYCLE", lifecycle)
                               .replace("EXACT_COVER_FIELDS", cover_fields).replace("EXACT_COVER", cover)
                               .replace("EXACT_MODEL", model).replace("EXACT_SCENE", scene)
                               .replace("EXACT_LOOK", look)
                               .replace("EXACT_PHYSICS_DRAW", physics_draw)
                               .replace("EXACT_PHYSICS_FRAME", physics_frame)
                               .replace("EXACT_PHYSICS_TRANSFER", physics_transfer)
                               .replace("EXACT_SETTLED_TRANSFER", settled_transfer)
                               .replace("EXACT_POSE_TRANSFER", pose_transfer)
                               .replace("EXACT_SURFACE_OMISSION", surface_omission)
                               .replace("EXACT_SURFACE_ORDER", surface_order)
                               .replace("EXACT_DONOR_SLOT", donor_slot)
                               .replace("EXACT_DONOR_ORDER", donor_order)),
                "ClassicGles.java": """package org.mimikko.launcher.companion;
class ClassicGles {
    static void fadeAt(jp.live2d.motion.d queue, long now) { Probe.fadeAt(queue, now); }
}""",
            }
            doubles = tmp / "host"
            doubles.mkdir()
            for name, content in files.items():
                path = doubles / name
                path.write_text(content, encoding="utf-8")
                paths.append(path)
            paths.extend([
                HERE / "android/jp/live2d/motion/ClassicMotionStart.java",
                HERE / "android/jp/live2d/ClassicSavedParameters.java",
                HERE / "android/jp/live2d/physics/ClassicHairState.java",
                HERE / "android-visual/BodyBlendHost.java",
                *[ROOT / "app/src/main/java/org/mimikko/launcher/companion" / (name + ".java")
                  for name in ("ClassicFrame", "ClassicHitAreas", "ClassicMotionState", "ClassicRenderLoop")],
            ])
            gesture_sources = ROOT / "app/src/main/java"
            # The extended renderer uses only the public Presentation/Window contract on the host.
            # Other production dependency types needed for compilation are discovered here.
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                            "-sourcepath", str(gesture_sources), "-d", out, *map(str, paths)], check=True)
            for probe in ("Probe", "BodyBlendHost"):
                subprocess.run(["java", "-cp", out, "org.mimikko.launcher.companion." + probe], check=True)


MODEL = """
package jp.live2d;
import java.util.HashMap;
import java.util.Map;

public final class ALive2DModel {
    private static ALive2DModel target;
    private String last;
    private final Map<String, Float> live = new HashMap<>(), saved = new HashMap<>();
    private final b context = new b();
    public int writes;

    public int mH(String key) { target = this; last = key; return 0; }
    public b aLj() { return context; }
    static float last() { return target.get(target.last); }
    public float get(String key) { return live.getOrDefault(key, 0f); }
    public float mG(String key) { return get(key); }
    public void c(String key, float value, float weight) {
        live.put(key, get(key) * (1f - weight) + value * weight);
    }
    public void d(String key, float value) { writes++; live.put(key, value); }
    public void aLe() {
        live.clear();
        live.putAll(saved);
        live.put("body", context.q[0]);
        live.put("mouth", context.q[1]);
    }
    public void aLf() {
        saved.clear();
        saved.putAll(live);
        context.q[0] = get("body");
        context.q[1] = get("mouth");
    }
}
"""

PROBE = """
package org.mimikko.launcher.companion;
IMPORTS
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.time.LocalTime;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.function.BiConsumer;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.LongSupplier;
import jp.live2d.ALive2DModel;
import jp.live2d.ClassicSavedParameters;
import jp.live2d.physics.ClassicHairState;
import jp.live2d.physics.PhysicsHair;

public final class Probe {
    private final BodyChannel body = new BodyChannel();
    private final d lip = new d();
    private final ALive2DModel model = new ALive2DModel();
    private final Pack pack = new Pack();
    private final ClassicGaze gaze = new ClassicGaze(new ClassicGaze.View(1, 1, 0, 0));

    private static final class Pack {
        Consumer<String> beforeOpen = ignored -> {};
        InputStream open(String key) throws IOException {
            beforeOpen.accept(key);
            String data;
            switch (key) {
                case "pose-base": data = "VISIBLE:coat=1,1,1,1,1,1,1,1"; break;
                case "pose-switch": data = "VISIBLE:coat=0,0,0,0,0,0,0,0\\nVISIBLE:face=1,1,1,1,1,1,1,1";
                    break;
                case "idle": data = "VISIBLE:coat=.4,.4,.4,.4,.4,.4,.4,.4"
                        + "\\nbody=.1,.2,.3,.4,.5,.6,.7,.8"; break;
                case "tap": data = "VISIBLE:coat=.9,.9,.9,.9,.9,.9,.9,.9\\nbody=.1,.2,.3,.4,.5,.6,.7,.8"; break;
                case "line": data = "mouth=0,.25,.5,.75,.5,.25,0,0"; break;
                case "line-short": data = "mouth=0,.3,.6"; break;
                case "unshown": data = "unshown=.9,.9,.9,.9,.9,.9,.9,.9"; break;
                case "body-return": data = "body=.8,.8,.8,.8,.8,.8,.8,.8"; break;
                case "body-blend": data = "body=.2,.2,.2,.2,.2,.2,.2,.2"; break;
                case "base": data = "base=0,0,1,1,1,1,1,1"; break;
                case "base-long": data = "base=0,0,1,1,1,1,1,1,1,1,1,1"; break;
                case "indented":
                    return bytes("  \\t# hidden=1\\r\\n\\t$fps=10\\r\\n"
                            + " \\t$fadein:PARAM_EXACT=0\\r\\n"
                            + "  PARAM_EXACT=.1,.3,.5\\r\\n\\tVISIBLE:coat=.2,.6,.9\\r\\n"
                            + "\\tLAYOUT:X=1,2,3\\r\\n");
                case "header-list":
                    return bytes("$fps=15 , 10\\n$fadein:PARAM_EXACT=120,\\t0\\n"
                            + "PARAM_EXACT=.1,.3,.5\\nVISIBLE:coat=.2,.6,.9\\nLAYOUT:X=1,2,3");
                case "signed-fades":
                    return bytes("$fps=10\\n$fps=30,-1\\n$fadein=100\\n$fadein=600,-1\\n"
                            + "$fadeout=80\\n$fadeout=-2\\n"
                            + "$fadein:inherited=-1\\n$fadeout:inherited=120,-1\\n"
                            + "$fadein:inheritedIn=120,-1\\n$fadeout:inheritedIn=0\\n"
                            + "$fadein:inheritedOut=0\\n$fadeout:inheritedOut=-3\\n"
                            + "$fadein:instant=-.5\\n$fadeout:instant=0\\n"
                            + "inherited=1,1,1,1\\ninheritedIn=1,1,1,1\\ninheritedOut=1,1,1,1\\n"
                            + "instant=1,1,1,1\\nplain=1,1,1,1");
                case "invalid-signed-header":
                    return bytes("$fadeout:PARAM_EXACT=-Infinity,0\\nPARAM_EXACT=.1,.3");
                case "invalid-header":
                    return bytes("\\t$fps=10,NaN\\n\\tPARAM_EXACT=.1,.3");
                case "invalid-header-prefix":
                    return bytes("$fps=Infinity,10\\nPARAM_EXACT=.1,.3");
                case "invalid-curve":
                    return bytes("\\t$fps=10\\n\\tPARAM_EXACT=.1,Infinity");
                default: throw new IOException();
            }
            return bytes("$fps=10\\n" + data);
        }

        private static InputStream bytes(String data) {
            return new ByteArrayInputStream(data.getBytes(StandardCharsets.UTF_8));
        }
    }

    COMMANDS

    private void draw(long now) {
        bvl.di(now);
        try {
            model.aLe();
            body.b(model);
            lip.b(model);
            model.aLf();
        } finally {
            bvl.aMr();
        }
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    private static void near(float value, float expected, String name) {
        check(Math.abs(value - expected) < .00001f, name + ": " + value);
    }

    private static void originalTextRows(String key, boolean onLip) {
        Probe probe = new Probe();
        if (onLip) probe.lip(key, 2000);
        else probe.body(key, 150, 0, 2000);
        check(probe.model.writes == 0, "Parsing sampled on motion enqueue");
        probe.draw(2050);
        near(probe.model.get("PARAM_EXACT"), .2f, key + ": exact 10fps sample, lip=" + onLip);
        near(probe.model.get("VISIBLE:coat"), .2f, key + ": original discrete part visibility");
        check(probe.model.writes == 2 && probe.model.get("X") == 0f,
                "A comment, header, or excluded layout row was sampled");
        probe.draw(2100);
        near(probe.model.get("PARAM_EXACT"), .3f, key + ": next authored sample");
        near(probe.model.get("VISIBLE:coat"), .6f, key + ": next discrete part visibility");
    }

    private static void originalSignedFades() throws IOException {
        Probe raw = new Probe();
        try (InputStream input = raw.pack.open("signed-fades")) {
            b clip = b.H(input);
            check(clip.aLX() == 10f && clip.aLV() == 400 && clip.aLR() == 80,
                    "Negative clip-wide metadata rewrote an earlier valid row");
            ClassicMotionStart.enqueue(raw.body, clip, 2000);
        } catch (IllegalArgumentException rejected) {
            throw new AssertionError("Readable L3 signed fade metadata was rejected", rejected);
        }
        raw.draw(2050);
        near(raw.model.get("inherited"), .5f, "Negative clip fade did not preserve the last valid fade-in");

        Probe early = new Probe();
        early.body("signed-fades", 200, 200, 2000);
        check(early.model.writes == 0, "Signed fade performed work before the draw");
        early.draw(2050);
        near(early.model.get("plain"), .1464466f, "ordinary whole-motion fade");
        near(early.model.get("inherited"), .1464466f, "both signed sides follow the ordinary fade");
        near(early.model.get("inheritedIn"), 0f, "single inherited side uses donor's integer fallback");
        near(early.model.get("inheritedOut"), 1f, "opposite zero override stays immediate");
        near(early.model.get("instant"), 1f, "signed fractional value truncates toward zero");

        Probe late = new Probe();
        late.body("signed-fades", 200, 200, 2000);
        late.draw(2300);
        near(late.model.get("inherited"), .5f, "both inherited sides use the current tail weight");
        near(late.model.get("inheritedIn"), 1f, "authored fade-out zero preserved");
        near(late.model.get("inheritedOut"), 0f, "inherited out uses donor's integer fallback");

        Probe lip = new Probe();
        lip.lip("signed-fades", 2000);
        check(lip.model.writes == 0, "Signed lip metadata made writes on enqueue");
        lip.draw(2050);
        near(lip.model.get("inherited"), 1f, "lip inherits its separate no-fade policy");
        near(lip.model.get("inheritedIn"), 1f, "named lip fade-in fallback");
        near(lip.model.get("inheritedOut"), 1f, "named lip fade-out fallback");
        System.out.println("PASS: signed L3 global/parameter fades, body and lip");
    }

    // Synthetic independent workers, not the shared Home/M128 Graphics queue.
    // Force both interleavings on different JVM threads without sleeps.
    private static void overlappingWindows() throws Exception {
        Probe expected = new Probe(), home = new Probe(), page = new Probe();
        for (Probe rig : new Probe[]{expected, home}) {
            rig.body("idle", 0, 0, 1000);
            rig.lip("line", 1000);
        }
        expected.draw(1250);
        java.util.concurrent.ExecutorService other = java.util.concurrent.Executors.newSingleThreadExecutor();
        try {
            bvl.di(1250);
            other.submit(() -> {
                page.body("tap", 0, 0, 4000);
                page.lip("line", 4000);
                bvl.di(4130);
            }).get(5, java.util.concurrent.TimeUnit.SECONDS);
            home.model.aLe();
            home.body.b(home.model);
            other.submit(() -> {
                // Read the foreground window's own clock after the Home body sampled.
                check(bvl.aMp() == 4130, "foreground epoch replaced by Home");
                page.model.aLe();
                page.body.b(page.model);
                page.lip.b(page.model);
                page.model.aLf();
                bvl.aMr(); // The foreground frame releases its override before Home's lip.
            }).get(5, java.util.concurrent.TimeUnit.SECONDS);
            home.lip.b(home.model);
            home.model.aLf();
            near(home.model.get("body"), expected.model.get("body"), "Home body after foreground enqueue");
            near(home.model.get("mouth"), expected.model.get("mouth"), "Home lip after foreground release");
            check(bvl.aMp() == 1250, "foreground release cleared Home frame");
            Probe local = new Probe();
            local.body("tap", 0, 0, 4000);
            local.lip("line", 4000);
            local.draw(4130);
            near(page.model.get("body"), local.model.get("body"), "foreground body");
            near(page.model.get("mouth"), local.model.get("mouth"), "foreground mouth");
            check(other.submit(() -> {
                long wall = bvl.aMq();
                try { return bvl.aMp() == wall && wall == bvl.aMt(); }
                finally { bvl.aMr(); }
            }).get(5, java.util.concurrent.TimeUnit.SECONDS), "reused foreground thread inherited epoch");
        } finally {
            bvl.aMr();
            other.shutdownNow();
        }
        check(bvl.aMp() == bvl.aMt(), "Home release did not restore the free clock");
        System.out.println("PASS: independent synthetic worker body and lip match isolated timelines");
    }

    private static final class Clock implements ClassicSession.Timer {
        final Map<Runnable, Long> tasks = new LinkedHashMap<>();
        long time = 1000L;

        @Override public long now() { return time; }
        @Override public boolean schedule(Runnable task, long delay) {
            return tasks.put(task, time + delay) == null;
        }
        @Override public void cancel(Runnable task) { tasks.remove(task); }
        void through(long end) {
            for (int count = 0; count < 20; count++) {
                Runnable first = null;
                long when = Long.MAX_VALUE;
                for (Map.Entry<Runnable, Long> task : tasks.entrySet()) {
                    if (task.getValue() <= end && task.getValue() < when) {
                        first = task.getKey();
                        when = task.getValue();
                    }
                }
                if (first == null) {
                    time = end;
                    return;
                }
                time = when;
                tasks.remove(first);
                first.run();
            }
            throw new AssertionError("unexpected idle retry loop");
        }
    }

    private static ClassicActions.Row motionRow(String action, int priority, String body) {
        // Catalogue ordering duration is not the eight 10fps samples in the MTN.
        return new ClassicActions.Row(action, "role", "ja", 1, "default",
                new ClassicSession.Order(priority, 100, "voice", "line", body, 1, 1));
    }

    private static void timedIdle(boolean hasSleepingRow, boolean rejectSleepingRow) {
        Clock clock = new Clock();
        LocalTime[] wall = {LocalTime.of(22, 59, 59)};
        Probe engine = new Probe();
        ClassicPerformer.Presentation[] window = {null};
        List<ClassicActions.Row> rows = hasSleepingRow ? Arrays.asList(
                motionRow("idle", 1, "idle"), motionRow("tap_face", 3, "tap"),
                motionRow("sleeping", 1, "idle")) : Arrays.asList(
                motionRow("idle", 1, "idle"), motionRow("tap_face", 3, "tap"));
        ClassicActions actions = new ClassicActions(rows, "role", "ja", 1, "default", new Random(0));
        if (rejectSleepingRow) actions = actions.guardSelection((request, category, order) ->
                !"sleeping".equals(category));
        ClassicPerformer.Surface surface = new ClassicPerformer.Surface() {
            @Override public void resume(ClassicPerformer.Presentation visible) { window[0] = visible; }
            @Override public void pause() { engine.idle(); }
            @Override public void release() { engine.idle(); }
            @Override public void idle() { engine.idle(); }
            @Override public void lip(String key, long start, int duration) { engine.lip(key, start); }
            @Override public void body(String key, int in, int out, long start, int duration) {
                engine.body(key, in, out, start);
            }
        };
        ClassicPerformer.Speaker silent = new ClassicPerformer.Speaker() {
            @Override public void play(String key, long at, int length,
                    ClassicPerformer.VoiceSource source, BooleanSupplier owner) {
                throw new AssertionError("muted ownership attempted speech");
            }
            @Override public void stop() {}
            @Override public void release() {}
        };
        ClassicPerformer performer = new ClassicPerformer(actions,
                new ClassicActionTiming(Collections.emptyList()), clock, () -> wall[0],
                () -> true, ignored -> false, surface, silent);
        ClassicSession session = new ClassicSession(performer, clock,
                () -> { throw new AssertionError("empty idle closed the qualified owner"); });
        performer.bind(session);
        session.resume();
        window[0].present(null, () -> true);
        clock.through(1000);
        check(performer.request("tap_face"), "real performer refused the original tap submission path");

        clock.through(1100);
        engine.draw(1100);
        near(engine.model.get("body"), .2f, "tap before the idle deadline");
        near(engine.model.get("mouth"), .25f, "muted tap retains its authored lip curve");
        near(engine.model.get("VISIBLE:coat"), .9f, "tap's exact part visibility");

        wall[0] = LocalTime.of(23, 0);
        clock.through(1110);
        engine.draw(1200);
        if (hasSleepingRow && !rejectSleepingRow) {
            near(engine.model.get("VISIBLE:coat"), .4f, "available sleeping order replaces the tap pose");
            check(clock.tasks.size() == 1, "genuine idle did not arm its own completion");
        } else {
            near(engine.model.get("body"), .3f, "unadmitted idle froze the already-running tap body");
            near(engine.model.get("mouth"), .5f, "unadmitted idle froze the already-running tap lip");
            near(engine.model.get("VISIBLE:coat"), .9f, "empty idle substituted a pose");
            check(clock.tasks.isEmpty(), "empty idle manufactured a retry");
            wall[0] = LocalTime.NOON;
            clock.through(1200);
            check(performer.request("tap_face"), "a new authentic tap could not enter after the empty idle");
            check(clock.tasks.size() == 1, "the new tap did not arm its own completion");
        }
    }

    private static ClassicSession beginTimedTap(TextureRun run) {
        run.permitsVoice = false;
        ClassicSession session = orders(run, true);
        run.drainUi();
        run.orderClock.through(1000); // No noon idle category. There is no older idle timer.
        run.wallTime = LocalTime.of(19, 0);
        check(run.performer.request("tap_face"), "ordinary hit order was not accepted");
        return session;
    }

    private static void assertIdleAt(TextureRun run, long deadline) {
        run.orderClock.through(deadline - 1);
        run.draw(deadline - 1);
        run.drainUi();
        near(run.engine.model.get("VISIBLE:coat"), .9f, "idle anticipated the exact swap-based deadline");
        run.orderClock.through(deadline);
        run.draw(deadline + 10);
        run.drainUi();
        near(run.engine.model.get("VISIBLE:coat"), .4f, "qualified swap never returned to normal idle");
        check(run.speech == 0, "the muted reaction or idle opened media");
    }

    private static void idleCannotEraseTheFirstTapFrame() {
        TextureRun run = wholeOrderTexture();
        beginTimedTap(run);
        run.orderClock.through(1120); // The old 110 ms idle task ran before the overdue draw.
        run.draw(1120);
        System.out.println("OVERDUE_FIRST_TAP coat=" + run.engine.model.get("VISIBLE:coat")
                + " body=" + run.engine.model.get("body") + " mouth=" + run.engine.model.get("mouth"));
        near(run.engine.model.get("VISIBLE:coat"), .9f, "automatic idle erased the never-sampled tap");
        near(run.engine.model.get("body"), 0f, "overdue tap skipped its native first sample");
        near(run.engine.model.get("mouth"), 0f, "overdue tap pre-aged its authored mouth");
        run.draw(1170);
        near(run.engine.model.get("body"), .15f, "tap next authored sample");
        near(run.engine.model.get("mouth"), .125f, "tap next mouth sample");
        assertIdleAt(run, 1230);
    }

    private static void aProvenTapOwnsItsConsumedPriorityWindow() {
        TextureRun run = wholeOrderTexture();
        run.delayUi = true;
        beginTimedTap(run);
        run.orderClock.through(1120);
        run.draw(1120);
        near(run.engine.model.get("VISIBLE:coat"), .9f, "overdue native tap never drew");
        run.orderClock.through(1140);
        run.drainUi(); // The controller now knows precisely which tap consumed a frame.
        run.orderClock.through(1150);
        boolean admitted = run.performer.request("tap_body");
        run.draw(1150);
        float coat = run.engine.model.get("VISIBLE:coat");
        System.out.println("DRAWN_TAP_PRIORITY earlyLower=" + admitted + " coat=" + coat);
        check(!admitted, "unfinished acknowledged tap yielded to a lower priority reaction during its drawn window");
        near(coat, .9f, "lower-priority touch replaced the still-owned original appearance");
        run.orderClock.through(1219);
        check(!run.performer.request("tap_body"), "drawn priority lost the final pre-deadline millisecond");
        run.orderClock.through(1220);
        check(run.performer.request("tap_body"), "inclusive draw-based cutoff did not let a fresh lower-priority touch in");
        run.draw(1230);
        run.drainUi();
        near(run.engine.model.get("VISIBLE:coat"), .4f, "the admitted boundary touch did not draw its real body");

        TextureRun high = wholeOrderTexture();
        beginTimedTap(high);
        high.orderClock.through(1120);
        high.draw(1120);
        high.orderClock.through(1150);
        check(high.performer.request("tap_high"), "consumed cutoff wrongly blocked the higher-priority original touch");
        high.draw(1150);
        near(high.engine.model.get("VISIBLE:coat"), .4f, "higher-priority reaction never drew");
    }

    private static void onlyTheConsumedVisitOwnsTheNextIdle() {
        java.util.concurrent.ExecutorService graphics = java.util.concurrent.Executors.newSingleThreadExecutor();
        try {
            for (String mode : Arrays.asList("late", "replacement", "failed", "newer", "paused", "retired")) {
                TextureRun run = wholeOrderTexture();
                run.delayUi = true;
                Thread uiOwner = Thread.currentThread();
                run.onNative = task -> {
                    try {
                        graphics.submit(() -> {
                            check(Thread.currentThread() != uiOwner, "GL ran on the UI thread");
                            task.run();
                        }).get(5, java.util.concurrent.TimeUnit.SECONDS);
                    } catch (Exception failure) {
                        throw new AssertionError("separate native draw failed", failure);
                    }
                };
                ClassicSession session = beginTimedTap(run);
                long firstSwap = mode.equals("replacement") ? 1070 : 1120;
                run.orderClock.through(firstSwap);
                run.loseSwap = mode.equals("failed");
                run.draw(firstSwap);
                check(run.orderClock.tasks.isEmpty(), "idle was armed before a successful receipt");
                long expected = firstSwap + 110;
                if (mode.equals("paused") || mode.equals("retired")) {
                    if (mode.equals("paused")) session.pause();
                    else session.release();
                    run.drainUi();
                    check(run.orderClock.tasks.isEmpty(), "retired visit armed idle from an old receipt");
                    continue;
                }
                if (mode.equals("failed") || mode.equals("replacement")) {
                    run.open(mode.equals("replacement") ? 1085 : 1160, false);
                    run.onNative.accept(run::flush);
                    if (mode.equals("failed")) expected = 1270;
                    near(run.engine.model.get("VISIBLE:coat"), .9f,
                            "replacement lost the current tap or restored a failed result as idle");
                }
                if (mode.equals("newer")) {
                    // Same catalogue object and equal priority are still a fresh admission
                    // at the inclusive dispatch cutoff. Only its own swap can arm idle.
                    check(run.performer.request("tap_face"), "fresh tap lost its original priority cutoff");
                }
                run.orderClock.through(mode.equals("late") ? 1210 : 1160);
                run.drainUi();
                if (mode.equals("newer")) {
                    check(run.orderClock.tasks.isEmpty(), "old swapped tap armed idle for its successor");
                    run.orderClock.through(1240);
                    run.draw(1240);
                    run.drainUi();
                    expected = 1350;
                }
                check(run.orderClock.tasks.size() == 1 && run.orderClock.tasks.containsValue(expected),
                        mode + " got a software-delivery deadline instead of the exact GL swap: "
                                + run.orderClock.tasks.values());
                assertIdleAt(run, expected);
            }
        } finally {
            graphics.shutdownNow();
        }
        System.out.println("PASS: swap-based idle, delayed receipts, newest tap, EGL failure/replacement, pause and retirement");
    }

    private static void stagedBodyConsumesOnlyTheLastBeforeFrame() {
        Probe represented = new Probe();
        Probe superseded = new Probe();
        for (Probe rig : new Probe[]{represented, superseded}) {
            rig.body("idle", 0, 400, 1000);
            rig.draw(1100); // This older animation did have a frame and may keep fading.
        }
        superseded.body("unshown", 0, 400, 1120);
        for (Probe rig : new Probe[]{represented, superseded}) {
            rig.body("tap", 0, 400, 1130);
            rig.draw(1230);
        }
        near(superseded.model.get("unshown"), 0f,
                "a superseded body wrote a parameter without owning any displayed frame");
        near(superseded.model.get("body"), .2f, "latest body kept its original elapsed start");
        check(superseded.model.writes == represented.model.writes,
                "latest and previously displayed fading body must match a queue without the superseded one");
        near(superseded.model.get("VISIBLE:coat"), represented.model.get("VISIBLE:coat"),
                "a superseded body changed the displayed transition");

        Probe first = new Probe();
        first.body("unshown", 0, 400, 1400);
        first.body("tap", 0, 400, 1405);
        first.draw(1505);
        near(first.model.get("unshown"), 0f, "initial frame kept a superseded body");
        near(first.model.get("body"), .2f, "first published body did not sample its authored second frame");

        Probe retired = new Probe();
        retired.body("unshown", 0, 400, 1700);
        retired.idle();
        retired.draw(1800);
        check(retired.model.writes == 0, "explicit rest retained an unrendered body");
        System.out.println("PASS: one received body per frame, actual staged queue and existing fades");
    }

    // Real render loop and exact native Scene methods; only platform/GL pixels
    // and the parameter sink are peers. The motion parser and queues are staged L3.
    private static final class TextureRun {
        static final class SurfaceTexture {}
        static final class GL10 {}
        static final class SystemClock {
            static long time;
            static long elapsedRealtime() { return time; }
        }
        static final class ClassicPack {
            final ClassicVisualPack visual;
            ClassicPack(ClassicVisualPack visual) { this.visual = visual; }
        }
        static final class ClassicVisualPack { final Object paintIdentity = new Object(); }
        ClassicVisualPack visual = new ClassicVisualPack();
        static final class LookPoint {
            final float x, y;
            LookPoint(float x, float y) { this.x = x; this.y = y; }
        }
        static final class ClassicPositionInput {
            void start() {}
            static final class Pose { ClassicGaze.View view; LookPoint point; }
            Pose pose() { throw new AssertionError("host has no placement input"); }
        }
        static final class ClassicHeldFrame {
            static void mask(HeldBuffer buffer, int w, int h, int bw, int bh) {}
        }
        static final class HeldBuffer { HeldBuffer(GL10 gl) {} }
        boolean drawOrders;
        ClassicGaze.Drawn gazeHistory = new ClassicGaze.Drawn();
        Model.HairHistory hairHistory = new Model.HairHistory();
        Model.MotionHistory settledMotionHistory = new Model.MotionHistory();
        ClassicPositionInput position;
        ClassicPack pack = new ClassicPack(visual);
        final ClassicMotionState motion = new ClassicMotionState();
        final ArrayDeque<Runnable> work = new ArrayDeque<>();
        final ArrayDeque<Runnable> frames = new ArrayDeque<>();
        final ArrayDeque<Runnable> ui = new ArrayDeque<>();
        boolean delayUi;
        Consumer<Runnable> onNative = Runnable::run;
        final ClassicRenderLoop loop = new ClassicRenderLoop(new ClassicRenderLoop.Queue() {
            @Override public void post(Runnable task) { work.add(task); }
            @Override public long nowMillis() { return SystemClock.time; }
            @Override public void nextFrame(Runnable task, long delay) { frames.add(task); }
        }, callback -> { if (delayUi) ui.add(callback); else callback.run(); });
        ClassicPerformer.Presentation target =
                new ClassicPerformer.Presentation((owner, available) -> {});
        Probe engine;
        Scene latest;
        boolean simulateHair;
        boolean simulatePose;
        final float[] opacities = new float[3];
        private static final ClassicPose.Definition POSE = ClassicPose.Definition.parse(
                Collections.singletonMap("parts_visible", Collections.singletonList(
                        Collections.singletonMap("group", Arrays.asList(
                                Collections.singletonMap("id", "coat"),
                                java.util.Map.of("id", "face", "link", List.of("outline")))))));
        final String[] parts = {"coat", "face", "outline"};
        float hairInput;
        boolean holdPresentation;
        boolean loseSwap;
        boolean allowContextRecovery, contextRetried, released, attached = true;
        Consumer<BooleanSupplier> workspaceWindow;
        Runnable beforePose, beforeSwap;
        int errors, speech, stops;
        int speechDuration = 800;
        boolean touchOnset;
        ClassicPerformer.VoiceSource onsetSource = ClassicPerformer.VoiceSource.TOUCH;
        long touchAudioStart;
        long expectedSpeechStart = 1130;
        int delayNextTapOpen;
        boolean permitsVoice = true, permitsAppVoice = true;
        final List<String> audible = new java.util.ArrayList<>();
        ClassicPerformer performer;
        ClassicSession session;
        LocalTime wallTime = LocalTime.NOON;
        Clock orderClock;
        SurfaceTexture surface = new SurfaceTexture();
        boolean useRealLifecycle;
        Object rehearsal;
        Runnable rehearsalAccepted;
        Consumer<BooleanSupplier> failed = current -> { if (current.getAsBoolean()) errors++; };
        SurfaceTexture texture = surface;
        int width = 100, height = 160;
        private long viewportVersion;
        float modelRoll;
        ClassicGesture stroke;
        long strokeDownTime;
        int pointer;

        void stop() {
            stopInputs();
            loop.stop(target);
        }

        Runnable beforeStopInputs;
        void stopInputs() {
            if (beforeStopInputs != null) {
                Runnable changed=beforeStopInputs;
                beforeStopInputs=null;
                changed.run();
            }
            if (stroke != null) stroke.cancel();
            stroke = null;
            if (trackingScene != null && trackingScene.tilt != null) trackingScene.tilt.retire();
            trackingScene = null;
        }

        Scene trackingScene;
        ClassicHomePlayback playback = new ClassicHomePlayback();
        final class ClassicHomePlayback {
            boolean focused = true;
            // usesL3Activities remains strictly Home-only, as in the real bridge.
            boolean foreground, l3Activities, sharedOriginalForeground;
            ClassicHomePlayback() { this(false, true, false); }
            ClassicHomePlayback(boolean foreground, boolean l3Activities, boolean sharedOriginal) {
                this.foreground=foreground;
                this.l3Activities=l3Activities;
                EXACT_SHARED_POLICY
            }
            boolean isForegroundPage() { return foreground; }
            boolean usesL3Activities() { return !foreground && l3Activities; }
            EXACT_FOREGROUND_CAPABILITY
            void nativeViewResumed() {}
            EXACT_RESIZE_OWNER
            boolean canTrackPose() { return performer.canDispatch(); }
            void stopActivities() {
                if (trackingScene != null && trackingScene.tilt != null) trackingScene.tilt.retire();
            }
        }

        void open(boolean replacement, ClassicShake.Roll shown, ClassicPose.Drawn pose, ResizedLook look) {
            open(SystemClock.time, holdPresentation, width, height, shown, pose, look, replacement);
        }
        boolean shown = true;
        boolean isAttachedToWindow() { return attached; }
        boolean isShown() { return attached && shown; }
        boolean isAvailable() { return attached && texture == surface; }
        SurfaceTexture getSurfaceTexture() { return texture; }
        void cancelGesture() {
            if (stroke != null) stroke.cancel();
            stroke = null;
        }
        interface Factory { Model create(); }
        EXACT_PHYSICS_FRAME
        final Factory factory = () -> {
            Probe renderer = new Probe();
            engine = renderer;
            renderer.pack.beforeOpen = key -> {
                if ("tap".equals(key) && delayNextTapOpen != 0) {
                    SystemClock.time += delayNextTapOpen;
                    delayNextTapOpen = 0;
                }
            };
            return new Model() {
                final ClassicVisualPack visual = TextureRun.this.visual;
                final List<PhysicsHair> hair = new java.util.ArrayList<>();
                final ALive2DModel model = renderer.model;
                final int authoredParameters = ClassicSavedParameters.authoredCount(model);
                final d body = renderer.body, lip = renderer.lip;
                final ClassicPose pose = simulatePose ? new ClassicPose(POSE, new ClassicPose.Model() {
                    @Override public int parameterIndex(String id) {
                        return Arrays.asList(parts).indexOf(id.substring("VISIBLE:".length()));
                    }
                    @Override public int partIndex(String id) { return Arrays.asList(parts).indexOf(id); }
                    @Override public float parameter(int i) { return model.get("VISIBLE:" + parts[i]); }
                    @Override public void parameter(int i, float value) { model.d("VISIBLE:" + parts[i], value); }
                    private final float[] values = {1f, 1f, 1f};
                    @Override public float opacity(int i) { return values[i]; }
                    @Override public void opacity(int i, float value) { values[i] = value; opacities[i] = value; }
                }) : null;
                long physicsStarted;
                @Override public void load(GL10 gl, ClassicPack pack) {
                    physicsStarted = SystemClock.time;
                    if (!simulateHair) return;
                    PhysicsHair strand = new PhysicsHair(.3f, .5f, .1f);
                    strand.a(PhysicsHair.Src.SRC_TO_X, "angle_in", .1f, .7f);
                    strand.a(PhysicsHair.Target.TARGET_FROM_ANGLE, "hair_angle", .02f, 1f);
                    strand.a(PhysicsHair.Target.TARGET_FROM_ANGLE_V, "hair_velocity", .001f, 1f);
                    hair.add(strand);
                }
                @Override public void idle() { renderer.idle(); }
                @Override public void lip(String key, long at) { renderer.lip(key, at); }
                @Override public int orderedLip(String key, long at) { return renderer.orderedLip(key, at); }
                @Override public int orderedBody(String key, int in, int out, long at) {
                    return renderer.orderedBody(key, in, out, at);
                }
                @Override public int orderedBody(String key, int in, int out, long at, long fadePreviousAt) {
                    return renderer.orderedBody(key, in, out, at, fadePreviousAt);
                }
                @Override public DrawSample consumeOrder(ClassicSession.Order order, String mouth, LongSupplier clock) {
                    return renderer.consumeOrder(order, mouth, clock);
                }
                @Override public BodyEnqueue consumeBody(String key, int in, int out, long at,
                        LongSupplier clock) {
                    return renderer.consumeBody(key, in, out, at, clock);
                }
                @Override public void body(String key, int in, int out, long at) {
                    renderer.body(key, in, out, at);
                }
                @Override public void stageBody(String key, int in, int out, long at, BooleanSupplier consume) {
                    renderer.stageBody(key, in, out, at, consume);
                }
                @Override public void restoreBody(String key, int in, int out, long at) {
                    renderer.restoreBody(key, in, out, at);
                }
                @Override public void fadingBody(String key, int in, int out, long at, long interrupted) {
                    renderer.fadingBody(key, in, out, at, interrupted);
                }
                @Override public void fadingBody(String key, int in, int out, long at,
                        long fadePreviousAt, long interrupted) {
                    renderer.fadingBody(key, in, out, at, fadePreviousAt, interrupted);
                }
                final ClassicGaze gaze = renderer.gaze;
                EXACT_LOOK
                EXACT_PHYSICS_TRANSFER
                EXACT_SETTLED_TRANSFER
                EXACT_POSE_TRANSFER
                @Override public void tilt(float degrees) { modelRoll = degrees; }
                @Override public ClassicFrame draw(int w, int h) { return drawAt(w, h, SystemClock.time); }
                @Override public ClassicFrame drawAt(int w, int h, long sample) {
                    if (beforePose != null) {
                        Runnable transition = beforePose;
                        beforePose = null;
                        transition.run();
                    }
                    gaze.update(SystemClock.time);
                    renderer.draw(sample);
                    if (simulateHair) {
                        model.d("angle_in", hairInput);
                        long poseMillis = SystemClock.time;
                        EXACT_PHYSICS_DRAW
                    }
                    if (pose != null) pose.apply(SystemClock.time);
                    if (touchOnset) {
                        ClassicHitAreas.Region face = ClassicHitAreas.Region.fromVertices(
                                ClassicHitAreas.TAP, "tap_face", 1, 1, new float[]{-.5f, -.5f, .5f, .5f});
                        return new ClassicFrame(new ClassicHitAreas(Collections.singletonList(face)),
                                new float[]{1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1}, w, h);
                    }
                    return new ClassicFrame(new ClassicHitAreas(Collections.emptyList()), new float[16], w, h);
                }
                @Override public void release() { renderer.idle(); }
            };
        };
        final class ClassicGlWindow {
            GL10 open(SurfaceTexture exact) {
                check(exact == surface, "opened an unexpected native window");
                return new GL10();
            }
            int width() { return 100; }
            int height() { return 160; }
            void swap() {
                if (beforeSwap != null) {
                    Runnable transition = beforeSwap;
                    beforeSwap = null;
                    transition.run();
                }
                if (loseSwap) {
                    loseSwap = false;
                    throw new ClassicRenderLoop.ContextLost();
                }
            }
            void close() {}
        }
        void flush() { while (!work.isEmpty()) work.remove().run(); }
        void open(long at, boolean held) { open(at, held, 100, 160); }
        void open(long at, boolean held, int width, int height) {
            open(at, held, width, height, null, null, null);
        }
        void open(long at, boolean held, int width, int height, ClassicShake.Roll shown, ClassicPose.Drawn pose,
                ResizedLook look) {
            open(at, held, width, height, shown, pose, look, false);
        }
        void open(long at, boolean held, int width, int height, ClassicShake.Roll shown, ClassicPose.Drawn pose,
                ResizedLook look, boolean replacement) {
            SystemClock.time = at;
            holdPresentation = held;
            latest = trackingScene = new Scene(surface, width, height, shown, pose);
            latest.resizedLook = look;
            Scene opened = latest;
            ClassicPerformer.Presentation currentTarget = target;
            loop.start(currentTarget, opened, motion.restore(SystemClock::elapsedRealtime),
                    current -> { if (current.getAsBoolean()) errors++; }, held, replacement,
                    exact -> allowContextRecovery && recoverContext(opened, currentTarget, exact));
        }
        void body(String key, long at) { loop.command(target, motion.body(key, 0, 400, at, 800)); }
        void lip(String key, long at) { loop.command(target, motion.lip(key, at, 800)); }
        void draw(long at) {
            onNative.accept(() -> {
                SystemClock.time = at;
                flush();
                for (int left = frames.size(); left > 0; left--) frames.remove().run();
            });
        }
        void drainUi() { while (!ui.isEmpty()) ui.remove().run(); }
        EXACT_RESIZE
        EXACT_RECOVERY
        EXACT_NATIVE_OPEN
        EXACT_LIFECYCLE
        EXACT_COVER_FIELDS
        EXACT_COVER
        EXACT_SURFACE_OMISSION
        EXACT_SURFACE_ORDER
        EXACT_MODEL
        EXACT_SCENE
    }

    private static ClassicSession orders(TextureRun run) {
        return orders(run, false);
    }

    private static ClassicSession orders(TextureRun run, boolean timedDraws) {
        return orders(run,timedDraws,1000);
    }

    private static ClassicSession orders(TextureRun run, boolean timedDraws, long at) {
        Clock clock = new Clock();
        clock.time = at;
        Thread uiOwner = Thread.currentThread();
        ClassicActions actions = run.touchOnset
                ? new ClassicActions(Arrays.asList("tap_face", "morning_resume", "shake", "charging",
                        "wifi_yes", "com.example.ordinary", "dressup", "idle").stream().map(name ->
                        new ClassicActions.Row(name, "role", "ja", 1, "default",
                        new ClassicSession.Order(3, 180, "touch-onset", "line", "tap", 1, 1)))
                        .collect(java.util.stream.Collectors.toList()),
                        "role", "ja", 1, "default", new Random(0))
                : timedDraws
                ? new ClassicActions(Arrays.asList(motionRow("idle_night", 1, "idle"),
                        motionRow("tap_face", 3, "tap"), motionRow("tap_body", 2, "idle"),
                        motionRow("tap_high", 4, "idle")),
                        "role", "ja", 1, "default", new Random(0))
                : new ClassicActions(Arrays.asList(
                        appRow("com.example.fixture", 2, "speech", "line", null),
                        appRow("com.example.quiet", 2, null, null, "tap"),
                        appRow("com.example.voiced", 2, "forced", "line", "tap"),
                        appRow("com.example.denied", 1, null, null, "tap"),
                        appRow("com.example.normal", 3, "speech", "line", "tap"),
                        appRow("android", 2, "speech", "line", "tap"),
                        appRow("com.example.timed", 2, "speech", "line", "tap"),
                        appRow("com.example.timed_morning", 3, "speech", "line", "tap")),
                        "exact", "zh", 1, "默认称呼", new Random(1));
        ClassicPerformer performer = new ClassicPerformer(actions,
                new ClassicActionTiming(ClassicActionTiming.l3NamedActionBands()), clock, () -> run.wallTime,
                () -> run.playback.focused, source -> run.permitsVoice
                        && (source != ClassicPerformer.VoiceSource.APP_LAUNCH || run.permitsAppVoice),
                new ClassicPerformer.Surface() {
                    @Override public void resume(ClassicPerformer.Presentation current) {
                        if (run.useRealLifecycle) run.resume(current);
                        else {
                            run.target = current;
                            run.open(1000, false);
                        }
                        run.onNative.accept(run::flush);
                    }
                    @Override public void pause() { if (run.useRealLifecycle) run.pause(); }
                    @Override public void release() { if (run.useRealLifecycle) run.release(); }
                    @Override public void idle() { throw new AssertionError("not an idle/rest command"); }
                    @Override public void body(String key, int in, int out, long at, int duration) {
                        run.loop.command(run.target, run.motion.body(key, in, out, at, duration));
                    }
                    @Override public void omitBody() { run.omitBody(); }
                    @Override public boolean queueOrder(ClassicSession.Order order, long at, boolean consumeAtDraw,
                            ClassicPerformer.OrderFrame drawn) {
                        return run.queueOrder(order, at, consumeAtDraw, drawn);
                    }
                    @Override public void lip(String key, long at, int duration) {
                        run.loop.command(run.target, run.motion.lip(key, at, duration));
                    }
                }, new ClassicPerformer.Speaker() {
                    @Override public void play(String key, long at, int duration,
                            ClassicPerformer.VoiceSource source, BooleanSupplier window) {
                        boolean expected = "speech".equals(key) && at == run.expectedSpeechStart
                                || "forced".equals(key) && at == 1240
                                    && source == ClassicPerformer.VoiceSource.APP_LAUNCH;
                        if (run.touchOnset) {
                            run.touchAudioStart = at;
                            expected = "touch-onset".equals(key) && source == run.onsetSource;
                        }
                        check(expected && duration == run.speechDuration && window.getAsBoolean()
                                && Thread.currentThread() == uiOwner,
                                "voice order lost its action time, current window or UI owner");
                        run.speech++;
                        run.audible.add(key);
                    }
                    @Override public void stop() { run.stops++; }
                    @Override public void release() {}
                });
        performer.waitForIdleUntil(() -> timedDraws);
        ClassicSession session = new ClassicSession(performer, clock, () -> {});
        performer.bind(session);
        run.orderClock = clock;
        run.performer = performer;
        run.session = session;
        session.resume();
        return session;
    }

    private static ClassicActions.Row appRow(String name, int priority, String voice, String mouth, String body) {
        return new ClassicActions.Row(name, "exact", "zh", 1, "默认称呼",
                new ClassicSession.Order(priority, 800, voice, mouth, body, 1, 400));
    }

    private static void firstTwoOrders(TextureRun run, ClassicSession session) {
        firstTwoOrders(run, session, 1, 2);
    }

    private static void firstTwoOrders(TextureRun run, ClassicSession session, int shown, int pending) {
        run.orderClock.time = 1000;
        check(session.submit(0, new ClassicSession.Order(shown, 800, null, null, "base", 1, 40), true),
                "base action could not enter its real session");
        run.draw(1100);
        run.orderClock.time = 1120;
        check(session.submit(0, new ClassicSession.Order(pending, 800, null, null, "unshown", 1, 400), true),
                "first pending motion was not admitted");
    }

    private static boolean voiceOnly(TextureRun run, ClassicSession session, int priority) {
        run.orderClock.time = 1130;
        return session.submit(0, new ClassicSession.Order(priority, 800, "speech", "line", null, 1, 400), true);
    }

    private static void voiceOnlyWinsBeforeDraw(boolean replace) {
        TextureRun run = new TextureRun();
        ClassicSession session = orders(run);
        firstTwoOrders(run, session);
        check(voiceOnly(run, session, 3), "voice-only action was not admitted");
        check(run.speech == 1, "winning speech did not use its one actual session dispatch");
        if (replace) {
            run.open(1230, false);
            run.flush();
        } else {
            run.draw(1230);
        }
        near(run.engine.model.get("unshown"), 0f, (replace ? "replacement" : "live")
                + " frame resuscitated a motion from the superseded order");
        near(run.engine.model.get("base"), 1f, "superseded body cut off the genuinely displayed motion");
        near(run.engine.model.get("mouth"), .25f, "the winning mouth lost its independent elapsed time");
        check(run.speech == (replace ? 2 : 1),
                "omitting a body changed ordinary speech dispatch or existing window re-seek");
    }

    private static void omittedBodyKeepsExactFrameAndOrderOwnership() {
        TextureRun muted = new TextureRun();
        ClassicSession silent = orders(muted);
        firstTwoOrders(muted, silent);
        muted.orderClock.time = 1130;
        check(silent.submit(0, new ClassicSession.Order(3, 800, "speech", "line", null, 1, 400), false),
                "muting an admitted voice-only order changed its motion eligibility");
        muted.draw(1230);
        near(muted.engine.model.get("unshown"), 0f, "muted winner kept a superseded pending body");
        near(muted.engine.model.get("mouth"), .25f, "muted winner lost its permitted mouth curve");
        check(muted.speech == 0, "muted voice-only order played speech");

        TextureRun rejected = new TextureRun();
        ClassicSession rejecting = orders(rejected);
        firstTwoOrders(rejected, rejecting);
        check(!voiceOnly(rejected, rejecting, 1), "lower-priority bodyless order was admitted");
        rejected.draw(1230);
        near(rejected.engine.model.get("unshown"), .9f, "a denied order displaced the valid pending body");
        check(rejected.speech == 0, "a denied order routed speech");

        TextureRun swapped = new TextureRun();
        ClassicSession live = orders(swapped);
        firstTwoOrders(swapped, live);
        swapped.beforeSwap = () -> check(voiceOnly(swapped, live, 3), "in-flight audible order missed admission");
        swapped.draw(1128);
        swapped.open(1230, false);
        swapped.flush();
        near(swapped.engine.model.get("unshown"), .9f, "bodyless order erased a genuine successful overlapping swap");
        near(swapped.engine.model.get("mouth"), .25f, "the winning mouth did not survive in-flight completion");

        TextureRun rejectedSwap = new TextureRun();
        ClassicSession retry = orders(rejectedSwap);
        firstTwoOrders(rejectedSwap, retry);
        rejectedSwap.loseSwap = true;
        rejectedSwap.beforeSwap = () -> check(voiceOnly(rejectedSwap, retry, 3), "in-flight rejection missed order admission");
        rejectedSwap.draw(1128);
        check(rejectedSwap.errors == 1, "request did not interleave with a failed swap");
        rejectedSwap.open(1230, false);
        rejectedSwap.flush();
        near(rejectedSwap.engine.model.get("unshown"), 0f, "failed swap retried the superseded body");
        near(rejectedSwap.engine.model.get("base"), 1f, "failed B shortened A on the reopened texture");

        TextureRun newer = new TextureRun();
        ClassicSession next = orders(newer);
        firstTwoOrders(newer, next);
        check(voiceOnly(newer, next, 3), "audible predecessor missed admission");
        newer.orderClock.time = 1140;
        ClassicSession.Order later = new ClassicSession.Order(4, 800, null, null, "tap", 1, 400);
        check(next.submit(0, later, true), "later real body missed admission");
        newer.draw(1240);
        near(newer.engine.model.get("unshown"), 0f, "later order revived the omitted body");
        near(newer.engine.model.get("body"), .2f, "earlier omission erased a later valid body");
        System.out.println("PASS: bodyless orders omit only an unsampled body, on live and replacement frames");
    }

    private static void undrawnVoiceAndLipCannotEnterTheNextOrder() {
        TextureRun run = new TextureRun();
        run.drawOrders = true;
        ClassicSession session = orders(run);
        firstTwoOrders(run, session);
        check(voiceOnly(run, session, 3), "B voice missed legitimate priority admission");
        run.flush(); // B has reached queued GL work, but no draw has consumed it.
        run.orderClock.time = 1140;
        check(session.submit(0, new ClassicSession.Order(4, 800, null, null, "tap", 1, 400), true),
                "C silent touch lost its explicit claim");
        run.draw(1240);
        System.out.println("UNDRAWN_VOICE_AND_LIP auditions=" + run.speech
                + " mouth=" + run.engine.model.get("mouth"));
        check(run.speech == 0, "a voiced B overwritten before any draw opened its media");
        near(run.engine.model.get("mouth"), 0f, "undrawn B put a mouth motion into C's frame");
        near(run.engine.model.get("body"), 0f, "C skipped its native first sample");
        run.draw(1340);
        near(run.engine.model.get("body"), .2f, "C lost its authored pose");
        near(run.engine.model.get("mouth"), 0f, "later C frame revived undrawn B mouth");
        check(run.speech == 0, "later C frame revived undrawn B speech");
    }

    private static TextureRun wholeOrderTexture() {
        TextureRun run = new TextureRun();
        run.drawOrders = true;
        return run;
    }

    // The exact L3 next-order branch and dispatch body run over the repaired
    // native queues. Only the prepared track lookup and sound sink are doubles.
    private static final class LegacyTouchOnset {
        final Probe engine = new Probe();
        final Object bQv = new Object(), mContext = new Object();
        final NativeModel bQu = new NativeModel();
        ServantOrder bQz;
        float bMR;
        long spoken;
        int count;
        static final class ServantOrder {
            boolean isSoundExist() { return true; }
            String getSoundPath() { return "touch-onset"; }
            String getMotionPath() { return "tap"; }
            int getFadeInMsec() { return 1; }
            int getFadeOutMsec() { return 1; }
            int getDurMsec() { return 180; }
        }
        static final class auh {
            static boolean eT(String key) { return "tap".equals(key); }
        }
        static final class bgl {
            static void d(String tag, String text) {}
        }
        static final class auc {
            static auc Yt() { return new auc(); }
            void d(Object context, long duration) {}
        }
        final String mTag = "donor-touch-onset";
        final class NativeModel {
            void eS(String key) {
                check("touch-onset".equals(key), "donor mouth lookup changed");
                engine.lip.aLZ();
                engine.lip.a(engine.loadMotion("line", 0, 0), false);
            }
            void c(String key, int in, int out) {
                engine.body.a(engine.loadMotion(key, in, out), false);
            }
            void aC(float value) {}
        }
        void playSound(ServantOrder order) { count++; spoken = bvl.aMp(); }
        void sample(long now) {
            bvl.di(now);
            try {
                EXACT_DONOR_SLOT
            } finally {
                bvl.aMr();
            }
            engine.draw(now);
        }
        EXACT_DONOR_ORDER
    }

    private static void admitPhysicalTap(TextureRun run) {
        ClassicGesture gesture = ClassicGesture.begin(run.target, 50, 80, 8);
        check(gesture != null && run.performer.hit(gesture.up(run.target)),
                "the qualified down/up did not select its authored order");
    }

    private static void selectedTouchStartsOnTheNativeFrame() {
        TextureRun run = wholeOrderTexture();
        run.touchOnset = true;
        run.speechDuration = 180;
        run.delayUi = true;
        orders(run);
        run.drainUi();
        LegacyTouchOnset donor = new LegacyTouchOnset();
        donor.bQz = new LegacyTouchOnset.ServantOrder();
        run.orderClock.time = 1100;
        admitPhysicalTap(run);
        check(run.audible.isEmpty() && donor.count == 0, "a tap spoke before its frame");
        run.orderClock.time = 1360;
        donor.sample(1360);
        run.draw(1360);
        float initialBody = run.engine.model.get("body"), initialMouth = run.engine.model.get("mouth");
        float donorBody = donor.engine.model.get("body"), donorMouth = donor.engine.model.get("mouth");
        check(run.audible.isEmpty(), "unacknowledged swap started speech");
        run.drainUi();
        run.orderClock.time = 1410;
        donor.sample(1410);
        run.draw(1410);
        float nextBody = run.engine.model.get("body"), nextMouth = run.engine.model.get("mouth");
        System.out.println("TOUCH_FRAME_ONSET donorFirst=" + donorBody + "/" + donorMouth
                + " first=" + initialBody + "/" + initialMouth
                + " donorNext=" + donor.engine.model.get("body") + "/" + donor.engine.model.get("mouth")
                + " next=" + nextBody + "/" + nextMouth
                + " donorAuditions=" + donor.count + " auditions=" + run.speech
                + " donorEpoch=" + donor.spoken + " speechEpoch=" + run.touchAudioStart);
        check(donor.count == 1 && donor.spoken == 1360
                && run.speech == 1 && run.touchAudioStart == donor.spoken, "the short tap lost or aged its own speech");
        near(initialBody, donorBody, "tap body first sample");
        near(initialMouth, donorMouth, "tap mouth first sample");
        near(nextBody, donor.engine.model.get("body"), "tap body follow-up");
        near(nextMouth, donor.engine.model.get("mouth"), "tap mouth follow-up");
        // A rebuilt native queue must use the witnessed sample, not the old UI tick.
        run.onSurfaceTextureSizeChanged(run.surface, 120, 190);
        run.flush();
        near(run.engine.model.get("body"), nextBody, "resized touch body epoch");
        near(run.engine.model.get("mouth"), nextMouth, "resized touch lip epoch");
    }

    private static TextureRun ordinaryOnset(String mode, int[] complete) {
        TextureRun run = wholeOrderTexture();
        run.touchOnset = true;
        run.speechDuration = 180;
        run.delayUi = true;
        run.onsetSource = mode.equals("named") ? ClassicPerformer.VoiceSource.TOUCH
                : mode.equals("shake") ? ClassicPerformer.VoiceSource.SHAKE
                : mode.equals("battery") ? ClassicPerformer.VoiceSource.BATTERY
                : mode.equals("network") ? ClassicPerformer.VoiceSource.NETWORK
                : mode.equals("package") ? ClassicPerformer.VoiceSource.APP_LAUNCH
                : ClassicPerformer.VoiceSource.REGULAR;
        orders(run, mode.equals("idle"));
        run.drainUi();
        if (mode.equals("idle")) {
            run.orderClock.through(1100);
        } else {
            run.orderClock.time = 1100;
            boolean admitted;
            switch (mode) {
                case "named": admitted = run.performer.request("tap_face"); break;
                case "return": admitted = run.performer.requestReturn("morning_resume", LocalTime.NOON); break;
                case "shake": admitted = run.performer.shake(); break;
                case "battery": admitted = run.performer.power(ClassicPower.Action.CHARGING); break;
                case "network": admitted = run.performer.connectivity(ClassicConnectivity.Action.WIFI_ON); break;
                case "package": admitted = run.performer.appLaunch("com.example.ordinary"); break;
                case "dressup": admitted = run.performer.outfitChanged(
                        new ClassicAppearance("role", "old", "color"),
                        new ClassicAppearance("role", "new", "color"), () -> complete[0]++); break;
                default: throw new AssertionError("unknown ordinary source");
            }
            check(admitted, "ordinary source refused: " + mode);
        }
        return run;
    }

    private static void selectedOrdinaryOrdersStartOnTheirNativeFrame() {
        boolean equal = true;
        for (String mode : Arrays.asList("named", "return", "shake", "battery", "network", "package", "idle", "dressup")) {
            int[] complete = {0};
            TextureRun run = ordinaryOnset(mode, complete);
            LegacyTouchOnset donor = new LegacyTouchOnset();
            donor.bQz = new LegacyTouchOnset.ServantOrder();
            check(run.audible.isEmpty() && donor.count == 0, "ordinary order spoke before its frame");
            run.orderClock.time = 1360;
            donor.sample(1360);
            run.draw(1360);
            float body = run.engine.model.get("body"), mouth = run.engine.model.get("mouth");
            float db = donor.engine.model.get("body"), dm = donor.engine.model.get("mouth");
            check(run.audible.isEmpty(), "unacknowledged ordinary swap started speech");
            run.drainUi();
            run.orderClock.time = 1410;
            donor.sample(1410);
            run.draw(1410);
            System.out.println("ORDINARY_FRAME_ONSET " + mode + " donor=" + db + "/" + dm
                    + " first=" + body + "/" + mouth + " donorNext=" + donor.engine.model.get("body")
                    + "/" + donor.engine.model.get("mouth") + " next=" + run.engine.model.get("body")
                    + "/" + run.engine.model.get("mouth") + " heard=" + run.speech
                    + " epoch=" + run.touchAudioStart + " donorEpoch=" + donor.spoken);
            equal &= Math.abs(body - db) < .0001f && Math.abs(mouth - dm) < .0001f
                    && Math.abs(run.engine.model.get("body") - donor.engine.model.get("body")) < .0001f
                    && Math.abs(run.engine.model.get("mouth") - donor.engine.model.get("mouth")) < .0001f
                    && run.speech == 1 && run.touchAudioStart == donor.spoken;
            if (mode.equals("dressup")) {
                run.orderClock.through(1549);
                check(complete[0] == 0, "outfit completion anticipated its consumed catalogue deadline");
                run.orderClock.through(1550);
                check(complete[0] == 1, "shown dress-up order did not finish exactly once");
                run.orderClock.through(1650);
                check(complete[0] == 1, "shown dress-up order repeated navigation");
            }
        }
        check(equal, "ordinary next-order timing differed from the donor's consumed frame");
    }

    private static void ordinaryReceiptBoundaries() {
        int checked = 0;
        for (String source : Arrays.asList("named", "return", "shake", "battery", "network", "package", "idle", "dressup")) {
            for (String mode : Arrays.asList("slow-read", "expired", "muted", "failed", "retired", "covered")) {
                int[] complete = {0};
                TextureRun run = ordinaryOnset(source, complete);
                // Relevant foreground cues can have the dedicated role owner, not a Home cue lease.
                if (!source.equals("return") && !source.equals("package"))
                    run.playback.foreground = true;
                check(run.speech == 0, "unconsumed ordinary order spoke: " + source);
                run.orderClock.time = 1360;
                if (mode.equals("slow-read")) run.delayNextTapOpen = 240;
                if (mode.equals("failed")) run.loseSwap = true;
                if (mode.equals("covered")) run.loop.stop(run.target);
                run.draw(1360);
                check(run.speech == 0 && complete[0] == 0, "unacknowledged ordinary frame escaped: " + source);
                if (mode.equals("slow-read")) {
                    check(TextureRun.SystemClock.time == 1600, "ordinary track read was not delayed");
                    near(run.engine.model.get("body"), 0f, "delayed native body pre-aged: " + source);
                    near(run.engine.model.get("mouth"), 0f, "delayed native mouth pre-aged: " + source);
                    run.orderClock.time = 1600;
                }
                if (mode.equals("expired")) run.orderClock.time = 1540;
                if (mode.equals("muted")) {
                    run.permitsVoice = false;
                    run.performer.voicePolicyChanged();
                    run.permitsVoice = true;
                    run.performer.voicePolicyChanged();
                }
                if (mode.equals("retired")) run.loop.stop(run.target);
                run.drainUi();
                if (mode.equals("slow-read")) {
                    check(run.speech == 1 && run.touchAudioStart == 1600,
                            "slow-read receipt lost its own source and sample clock: " + source);
                    run.orderClock.time = 1650;
                    run.draw(1650);
                    near(run.engine.model.get("body"), .15f, "slow-read next ordinary sample");
                    near(run.engine.model.get("mouth"), .125f, "slow-read next ordinary mouth");
                } else {
                    check(run.speech == 0, mode + " revived ordinary speech: " + source);
                    if (mode.equals("failed")) check(run.errors == 1, "ordinary failure did not exercise swap");
                    if (mode.equals("covered") || mode.equals("retired") || mode.equals("failed")) {
                        // A retired visit must not execute its dress-up completion on a late timer.
                        run.orderClock.through(1800);
                        check(complete[0] == 0, mode + " revived ordinary completion");
                    }
                }
                checked++;
            }
        }
        System.out.println("PASS: " + checked + " ordinary-source receipt controls, slow reads, expiry, mute, failed and retired windows");
    }

    private static void physicalReceiptBoundaries() {
        for (String mode : Arrays.asList("slow-read", "expired", "mute", "failure", "named")) {
            TextureRun run = wholeOrderTexture();
            run.touchOnset = true;
            run.speechDuration = 180;
            run.delayUi = true;
            orders(run);
            run.drainUi();
            run.orderClock.time = 1100;
            if (mode.equals("named")) check(run.performer.request("tap_face"), "named control refused");
            else admitPhysicalTap(run);
            run.orderClock.time = 1360;
            run.loseSwap = mode.equals("failure");
            if (mode.equals("slow-read")) run.delayNextTapOpen = 240;
            run.draw(1360);
            if (mode.equals("slow-read")) {
                check(TextureRun.SystemClock.time == 1600, "body read was not delayed");
                near(run.engine.model.get("body"), 0f, "slow touch first body");
                near(run.engine.model.get("mouth"), 0f, "slow body read aged incoming mouth");
                run.orderClock.time = 1600;
            } else if (mode.equals("expired")) run.orderClock.time = 1540;
            else if (mode.equals("mute")) {
                run.permitsVoice = false;
                run.performer.voicePolicyChanged();
            } else if (mode.equals("named")) {
                near(run.engine.model.get("body"), 0f, "ordinary named body did not begin at native sample");
                near(run.engine.model.get("mouth"), 0f, "ordinary named mouth did not begin at native sample");
            }
            run.drainUi();
            check(mode.equals("slow-read") ? run.speech == 1 && run.touchAudioStart == 1600
                    : mode.equals("named") ? run.speech == 1 && run.touchAudioStart == 1360
                    : run.speech == 0, "incorrect physical or ordinary receipt for " + mode);
        }
    }

    private static void aLiveMotionOutlastsItsShortCatalogueSlotOnResize() {
        TextureRun control = wholeOrderTexture();
        TextureRun resized = wholeOrderTexture();
        for (TextureRun run : new TextureRun[]{control, resized}) {
            ClassicSession session = orders(run, true);
            run.wallTime = LocalTime.NOON;
            run.speechDuration = 100;
            run.orderClock.time = 1130;
            check(session.submit(0, new ClassicSession.Order(3, 100, "speech", "line", "tap", 1, 1), true),
                    "original order was refused");
            run.draw(1130); // Start the actual native queue before testing its independent end.
            run.draw(1180);
            run.orderClock.through(1320); // Catalogue idle expires but there is no daytime idle row.
            check(run.speech == 1, "ordinary line failed to start on its own permitted frame");
        }
        control.draw(1440);
        resized.onSurfaceTextureSizeChanged(resized.surface, 120, 190);
        resized.flush();
        float body = control.engine.model.get("body"), lip = control.engine.model.get("mouth");
        System.out.println("SHORT_CATALOGUE_MTN uninterrupted=" + body + "/" + lip
                + " resized=" + resized.engine.model.get("body") + "/" + resized.engine.model.get("mouth"));
        check(body > .2f && lip > .25f, "the native queues did not actually continue past 100ms");
        near(resized.engine.model.get("body"), body, "resize prematurely lost the still-running body MTN");
        near(resized.engine.model.get("mouth"), lip, "resize prematurely lost the still-running lip MTN");
        check(resized.speech == 1, "resize replayed the already expired catalogue speech");

        // A fresh model must not replay either ended MTN just to reconstruct
        // its last sample. Restore only the previous saved parameter values.
        resized.draw(1940);
        resized.onSurfaceTextureSizeChanged(resized.surface, 140, 200);
        resized.flush();
        check(resized.engine.model.writes == 0 && resized.speech == 1,
                "finished curves or expired audio were restarted on resize");

        TextureRun split = wholeOrderTexture();
        ClassicSession session = orders(split, true);
        split.wallTime = LocalTime.NOON;
        split.orderClock.time = 1130;
        check(session.submit(0, new ClassicSession.Order(3, 100, "speech", "line-short", "tap", 1, 1), false),
                "muted order was refused");
        split.draw(1130);
        split.draw(1180);
        split.orderClock.through(1320);
        split.draw(1440);
        split.onSurfaceTextureSizeChanged(split.surface, 120, 190);
        split.flush();
        near(split.engine.model.get("body"), body, "short lip length truncated the longer body");
        check(split.engine.model.writes == 2 && split.speech == 0,
                "longer body extended a finished short mouth curve or started muted speech");

        TextureRun fading = wholeOrderTexture();
        session = orders(fading, true);
        fading.wallTime = LocalTime.NOON;
        fading.orderClock.time = 1130;
        check(session.submit(0, new ClassicSession.Order(3, 100, null, null, "base", 1, 400), false),
                "predecessor was refused");
        fading.draw(1130);
        fading.draw(1180);
        fading.orderClock.through(1320);
        check(session.submit(0, new ClassicSession.Order(2, 700, null, null, "tap", 1, 1), false),
                "the motion duration incorrectly extended input priority");
        fading.draw(1320);
        fading.draw(1340);
        fading.draw(1440);
        fading.onSurfaceTextureSizeChanged(fading.surface, 120, 190);
        fading.flush();
        check(fading.engine.model.get("base") > .1f, "still-live interrupted body lost its fade on resize");
        near(fading.engine.model.get("body"), .22f, "predecessor altered the successor's independent motion");
    }

    private static void aDelayedReplacementStartsThePriorBodyFadeAtConsumption() {
        for (boolean failedFirstSwap : new boolean[]{false, true}) {
            TextureRun run = wholeOrderTexture();
            ClassicSession session = orders(run, true);
            run.wallTime = LocalTime.NOON;
            run.orderClock.through(1130);
            check(session.submit(0, new ClassicSession.Order(3, 800, null, null, "base-long", 1, 400), false),
                    "delayed blend predecessor did not enter the draw slot");
            run.draw(1180);
            near(run.engine.model.get("base"), 0f, "early sample must leave a clean outgoing-motion witness");
            run.orderClock.through(1200);
            check(session.submit(0, new ClassicSession.Order(4, 800, null, null, "tap", 1, 1), false),
                    "delayed blend successor did not enter the draw slot");
            long consumed = failedFirstSwap ? 1710 : 1660;
            if (failedFirstSwap) {
                run.loseSwap = true;
                run.draw(1660);
                check(run.errors == 1, "failed swap control did not fail");
                run.open(consumed, false);
                run.flush();
            } else {
                run.draw(consumed);
            }
            System.out.println("LATE_INCOMING_BLEND base=" + run.engine.model.get("base")
                    + " successor=" + run.engine.model.get("body") + " failed=" + failedFirstSwap);
            near(run.engine.model.get("base"), 1f,
                    "predecessor fade was spent before the first successful replacement draw");
            near(run.engine.model.get("body"), 0f,
                    "the successor skipped its first successfully sampled authored value");
            run.onSurfaceTextureSizeChanged(run.surface, 114, 184);
            run.flush();
            near(run.engine.model.get("base"), 1f, "native size recreation dropped the actually consumed fade");
            near(run.engine.model.get("body"), 0f, "resize re-timed the native initial body");
            run.draw(consumed + 100);
            near(run.engine.model.get("body"), .2f, "successor's independent next sample");
            check(run.engine.model.get("base") > .1f, "outgoing fade disappeared before its boundary");
            run.draw(consumed + 401);
            run.onSurfaceTextureSizeChanged(run.surface, 120, 190);
            run.flush();
            near(run.engine.model.get("base"), 0f, "reopening revived a predecessor past its own fade");
            check(run.speech == 0, "a silent blend launched media");
        }
    }

    private static void aSlowTrackReadCannotPreAgeTheOutgoingFade() {
        for (boolean failed : new boolean[]{false, true}) {
            TextureRun run = wholeOrderTexture();
            ClassicSession session = orders(run, true);
            run.wallTime = LocalTime.NOON;
            run.orderClock.through(1130);
            check(session.submit(0, new ClassicSession.Order(2, 800, null, null, "base-long", 1, 400), false),
                    "slow-read predecessor was refused");
            run.draw(1180);
            near(run.engine.model.get("base"), 0f, "first witness must start from clean parameters");
            run.orderClock.through(1200);
            check(session.submit(0, new ClassicSession.Order(3, 800, null, null, "tap", 1, 1), false),
                    "slow-read successor was refused");
            run.delayNextTapOpen = 250;
            long readStarts = failed ? 1630 : 1660;
            run.loseSwap = failed;
            run.draw(readStarts);
            check(run.delayNextTapOpen == 0 && TextureRun.SystemClock.time == readStarts + 250,
                    "did not delay the actual MTN open");
            long entered = 1910;
            if (failed) {
                check(run.errors == 1, "slow-read failure did not reach the swap boundary");
                entered = 1900;
                run.open(entered, false);
                run.flush();
            }
            System.out.println("SLOW_NATIVE_MTN_OPEN at=" + TextureRun.SystemClock.time + " predecessor="
                     + run.engine.model.get("base") + " incoming=" + run.engine.model.get("body") + " failed=" + failed);
            near(run.engine.model.get("base"), 1f, "track preparation or a failed swap spent the displayed fade");
            near(run.engine.model.get("body"), 0f, "track preparation pre-aged the incoming body");

            run.onSurfaceTextureSizeChanged(run.surface, 120, 190);
            run.flush();
            near(run.engine.model.get("base"), 1f, "replacement forgot the real post-load enqueue timestamp");
            near(run.engine.model.get("body"), 0f, "replacement forgot the post-load incoming epoch");
            run.draw(entered + 100);
            near(run.engine.model.get("body"), .2f, "incoming body lost its next authored sample");
            run.draw(entered + 399);
            run.onSurfaceTextureSizeChanged(run.surface, 121, 191);
            run.flush();
            check(run.engine.model.get("base") > 0.000001f, "rebuild lost the last millisecond of the actual fade");
            run.draw(entered + 400);
            run.onSurfaceTextureSizeChanged(run.surface, 122, 192);
            run.flush();
            near(run.engine.model.get("base"), 0f, "rebuild extended the outgoing fade beyond its 400 ms endpoint");
            check(run.speech == 0, "silent fade acquired speaker output");
        }
    }

    private static void coexistingFadesKeepTheirOwnNativeEntryHistory() {
        TextureRun run = wholeOrderTexture();
        ClassicSession session = orders(run, true);
        run.wallTime = LocalTime.NOON;
        run.orderClock.through(1130);
        check(session.submit(0, new ClassicSession.Order(2, 800, null, null, "base-long", 1, 400), false),
                "first tail was refused");
        run.draw(1180);
        run.orderClock.through(1200);
        check(session.submit(0, new ClassicSession.Order(3, 800, null, null, "tap", 1, 400), false),
                "second tail was refused");
        run.draw(1660);
        run.orderClock.through(1720);
        check(session.submit(0, new ClassicSession.Order(4, 800, null, null, "idle", 1, 400), false),
                "third body was refused");
        run.draw(1750);
        run.onSurfaceTextureSizeChanged(run.surface, 120, 190);
        run.flush();
        // The original base has 310 ms of its 400 ms outgoing fade remaining.
        // Restoring the delayed second entry must not reapply its earlier UI time (1200).
        float expected = (float)((1d - Math.cos(Math.PI * 310d / 400d)) * .5d);
        near(run.engine.model.get("base"), expected, "restored intermediate body erased the first native fade");
        check(run.speech == 0, "restoring native crossfades started a silent recording");
        System.out.println("MULTIPLE_LATE_FADES restored oldest=" + run.engine.model.get("base"));
    }

    private static boolean silentSuccessor(TextureRun run, ClassicSession session, int priority) {
        run.orderClock.time = 1240;
        return session.submit(0, new ClassicSession.Order(priority, 800, null, null, "tap", 1, 400), true);
    }

    private static void sampledVoiceCanContinueThroughASilentSuccessor() {
        TextureRun run = wholeOrderTexture();
        ClassicSession session = orders(run);
        firstTwoOrders(run, session);
        check(voiceOnly(run, session, 3), "the voiced action was not eligible");
        run.flush();
        check(run.speech == 0, "the renderer callback was mistaken for a swap");
        run.beforeSwap = () -> {
            check(run.speech == 0, "mouth alone started the speaker before the frame succeeded");
            check(silentSuccessor(run, session, 4), "a silent action could not arrive during the swap");
        };
        run.expectedSpeechStart = 1230;
        run.draw(1230);
        check(run.speech == 1, "a genuine voiced B swap could not start the line captured for that frame");
        near(run.engine.model.get("mouth"), 0f, "B's actual first frame skipped its authored start");
        int stops = run.stops;
        run.draw(1340);
        check(run.speech == 1 && run.stops == stops, "silent drawn C restarted or stopped live B speech");
        near(run.engine.model.get("mouth"), .275f, "silent C cleared B's actually drawn mouth");
        near(run.engine.model.get("body"), 0f, "silent C skipped its own first sample");
        run.draw(1440);
        near(run.engine.model.get("body"), .2f, "silent C lost its original body epoch");
        near(run.engine.model.get("mouth"), .525f, "later C frame lost B's still-running mouth");
        check(run.speech == 1 && run.stops == stops, "later C changed the continuing recording");
    }

    private static void onlyTheOriginalForcedPackageCanSpeakBeforeItsFrame() {
        int premature = 0;
        for (String packageName : Arrays.asList("com.example.normal", "android", "com.example.timed")) {
            TextureRun run = wholeOrderTexture();
            run.wallTime = LocalTime.of(7, 30);
            orders(run);
            run.orderClock.time = 1130;
            check(run.performer.appLaunch(packageName), "the test package never selected a real order");
            int beforeDraw = run.speech;
            if (beforeDraw > 0) premature++;
            run.draw(1130); // Observe the first native sample, then the original 100 ms pose.
            run.draw(1230);
            near(run.engine.model.get("mouth"), .25f, "ordinary package lost its authored mouth");
            near(run.engine.model.get("body"), .2f, "ordinary package lost its authored body");
            check(run.audible.equals(Collections.singletonList("speech")),
                    "ordinary package did not speak exactly once on a successful current frame");
            System.out.println("PACKAGE_FORCE_BOUNDARY " + packageName + " beforeDraw=" + beforeDraw
                    + " afterDraw=" + run.speech);
        }
        check(premature == 0, "ordinary package orders used the forced pre-cover speaker path");

        TextureRun evening = wholeOrderTexture();
        evening.wallTime = LocalTime.of(20, 30); // No morning override; the same request now picks priority 2.
        orders(evening);
        evening.orderClock.time = 1130;
        check(evening.performer.appLaunch("com.example.timed") && evening.speech == 1,
                "the same dotted request lost the true priority-2 pre-cover opportunity");
        evening.draw(1230);
        check(evening.speech == 1, "its native draw started a second recording");
    }

    private static void ordinaryPackageStillRequiresItsOwnAudibleFrame() {
        for (String mode : Arrays.asList("before-draw-cover", "before-receipt-cover",
                "failed-swap", "muted", "superseded", "expired")) {
            TextureRun run = wholeOrderTexture();
            ClassicSession session = orders(run);
            run.delayUi = true;
            run.orderClock.time = 1130;
            check(run.performer.appLaunch("com.example.normal") && run.speech == 0,
                    "ordinary package acquired speaker access before the platform frame");
            switch (mode) {
                case "before-draw-cover":
                    run.loop.stop(run.target);
                    break;
                case "failed-swap":
                    run.loseSwap = true;
                    break;
                case "muted":
                    run.permitsAppVoice = false;
                    run.performer.voicePolicyChanged();
                    run.permitsAppVoice = true;
                    run.performer.voicePolicyChanged();
                    break;
                case "superseded":
                    check(silentSuccessor(run, session, 4), "ordinary package did not yield to a higher priority");
                    break;
                case "expired":
                    break; // Expiry is measured after the successful native sample.

                default:
                    break;
            }
            long drawAt = mode.equals("superseded") ? 1340 : 1230;
            run.draw(drawAt);
            if (mode.equals("before-receipt-cover")) {
                check(run.ui.size() >= 2, "ordinary audio receipt never reached the platform queue");
                run.draw(1330);
                near(run.engine.model.get("mouth"), .25f, "cover control did not start from real drawn mouth");
                run.loop.stop(run.target);
            }
            if (mode.equals("expired")) run.orderClock.time = 2030; // 1230 native sample + 800.
            run.drainUi();
            check(run.speech == 0, mode + " authorized ordinary package audio on no current audible frame");
            if (mode.equals("failed-swap")) {
                check(run.errors == 1, "did not exercise the real swap failure");
                run.orderClock.time = 1280;
                run.expectedSpeechStart = 1280;
                run.open(1280, false);
                run.flush();
                check(run.speech == 0, "retry spoke before its own UI receipt");
                run.drainUi();
                check(run.audible.equals(Collections.singletonList("speech")),
                        "same still-current order could not speak on the first successful replacement frame");
            }
        }
        System.out.println("PASS: ordinary app cues stay silent on cover, replacement, mute, swap failure and exact expiry");
    }

    private static void appLaunchBetweenActualSwapAndUiAudio() {
        java.util.concurrent.ExecutorService graphics = java.util.concurrent.Executors.newSingleThreadExecutor();
        try {
            for (String mode : Arrays.asList("silent", "voiced", "expired", "retired",
                    "denied", "muted-app", "muted-line", "before-draw", "late-silent",
                    "failed-silent", "failed-replacement")) {
                TextureRun run = wholeOrderTexture();
                run.delayUi = true;
                Thread uiOwner = Thread.currentThread();
                run.onNative = task -> {
                    try {
                        graphics.submit(() -> {
                            check(Thread.currentThread() != uiOwner, "GL ran on the UI thread");
                            task.run();
                        }).get(5, java.util.concurrent.TimeUnit.SECONDS);
                    } catch (Exception failure) {
                        throw new AssertionError("separate native draw failed", failure);
                    }
                };
                ClassicSession session = orders(run);
                run.drainUi();
                // B precedes the donor's priority-2 forced row. The separate
                // ordinary-action controls still exercise a superseded pending body.
                run.orderClock.time = 1000;
                check(session.submit(0, new ClassicSession.Order(0, 800, null, null, "base", 1, 40), true),
                        "the native force comparison did not show its preceding body");
                run.draw(1100);
                run.drainUi();
                check(voiceOnly(run, session, 1), "the pending B voice did not enter the actual session");
                boolean drawn = !mode.equals("before-draw");
                if (drawn) {
                    run.draw(1130); // B actually starts; keep its receipt queued across the next sample.
                    run.draw(1230);
                    near(run.engine.model.get("mouth"), .25f, "B mouth was not consumed by the separate native frame");
                    check(run.target.lease().getAsBoolean() && run.ui.size() >= 2 && run.audible.isEmpty(),
                            "a posted successful B swap did not leave a live undelivered UI receipt");
                }
                run.orderClock.time = 1240;
                run.permitsAppVoice = !mode.equals("muted-app");
                String category = mode.equals("voiced") || mode.equals("muted-app") ? "com.example.voiced"
                        : mode.equals("denied") ? "com.example.denied" : "com.example.quiet";
                check(run.performer.appLaunch(category) != mode.equals("denied"),
                        "the actual successful app-start cue did not obey admission");
                if (mode.equals("voiced")) {
                    check(run.audible.equals(Collections.singletonList("forced")),
                            "real voiced forced launch lost immediate speech");
                } else {
                    check(run.audible.isEmpty(), "silent or denied forced launch touched the speaker");
                }
                if (mode.equals("expired")) run.orderClock.time = 1930; // B started at 1130, duration 800.
                if (mode.equals("retired")) run.loop.stop(run.target);
                if (mode.equals("muted-line")) {
                    run.permitsVoice = false;
                    run.performer.voicePolicyChanged();
                    run.permitsVoice = true;
                    run.performer.voicePolicyChanged();
                }
                run.drainUi();
                boolean quietReplacement = Arrays.asList("silent", "muted-app", "late-silent",
                        "failed-silent", "failed-replacement").contains(mode);
                String expected = mode.equals("voiced") ? "forced"
                        : quietReplacement || mode.equals("denied") ? "speech" : null;
                if (mode.equals("silent")) System.out.println("SWAPPED_B_THEN_SILENT_APP auditions="
                        + run.audible.size() + " mouth=" + run.engine.model.get("mouth"));
                check(run.audible.equals(expected == null ? Collections.emptyList() : Collections.singletonList(expected)),
                        mode + " app launch changed the already-swapped ordinary voice receipt: " + run.audible);
                if (quietReplacement || mode.equals("voiced") || mode.equals("before-draw")) {
                    boolean failC = mode.equals("failed-silent");
                    boolean lateC = mode.equals("late-silent");
                    run.loseSwap = failC;
                    run.orderClock.time = 1340;
                    run.draw(1340);
                    if (!lateC) run.drainUi();
                    near(run.engine.model.get("body"), .2f, "forced body missed its original epoch");
                    float cMouth = (mode.equals("voiced") || mode.equals("muted-app")) ? .25f
                            : mode.equals("before-draw") ? 0f : .525f;
                    near(run.engine.model.get("mouth"), cMouth, "forced launch replaced or revived the wrong mouth");
                    check(run.audible.size() == (expected == null ? 0 : 1),
                            "a later forced draw played the wrong audio or replayed its own speech");
                    if (failC) check(run.errors == 1, "C did not actually fail its swap");
                    if (lateC) check(run.ui.size() >= 2 && run.target.lease().getAsBoolean(),
                            "actual C receipt was not queued before retiring its EGL window");
                    if (quietReplacement || mode.equals("voiced")) {
                        ClassicPerformer.Presentation presentation = run.target;
                        BooleanSupplier oldLease = presentation.lease();
                        Probe oldRenderer = run.engine;
                        if (mode.equals("failed-replacement")) {
                            run.loseSwap = true;
                            run.orderClock.time = 1360;
                            run.open(1360, false);
                            run.onNative.accept(run::flush);
                            run.drainUi();
                            check(run.errors == 1 && run.audible.equals(Collections.singletonList("speech")),
                                    "failed replacement published another audible B");
                        }
                        run.orderClock.time = 1380;
                        run.open(1380, false);
                        run.onNative.accept(run::flush);
                        run.drainUi();
                        check(run.target == presentation && run.engine != oldRenderer
                                && !oldLease.getAsBoolean() && presentation.lease().getAsBoolean(),
                                "the replacement was not a different window of the same live presentation");
                        float mouth = mode.equals("voiced") || mode.equals("muted-app") ? .35f : .625f;
                        near(run.engine.model.get("mouth"), mouth,
                                "replacement discarded the actually shown mouth or its timeline");
                        if (mode.equals("silent")) System.out.println("SILENT_FORCE_DRAWN_THEN_REPLACE auditions="
                                + run.audible + " mouth=" + run.engine.model.get("mouth"));
                        // A genuinely audible C remains the sole current line and
                        // may re-seek on a replacement. A silent C must not revive B.
                        List<String> shots = mode.equals("voiced") ? Arrays.asList("forced", "forced")
                                : Collections.singletonList("speech");
                        check(run.audible.equals(shots),
                                mode + " replacement changed the exact continuing/current recording: " + run.audible);
                    }
                }
            }
        } finally {
            graphics.shutdownNow();
        }
        System.out.println("PASS: separate GL/UI forced-launch continuity, audio eligibility and exact EGL replacement");
    }

    private static void wholeOrderSubmissionKeepsPermissionAndDeadline() {
        TextureRun denied = wholeOrderTexture();
        ClassicSession admitted = orders(denied);
        firstTwoOrders(denied, admitted);
        check(voiceOnly(denied, admitted, 3), "voiced order did not enter its draw slot");
        check(!silentSuccessor(denied, admitted, 2), "denied C replaced the original winning action");
        denied.expectedSpeechStart = 1230;
        denied.draw(1230);
        denied.draw(1330);

        check(denied.speech == 1, "a denied C silenced the still-current B");
        near(denied.engine.model.get("mouth"), .25f, "a denied C displaced B's mouth");

        TextureRun muted = wholeOrderTexture();
        ClassicSession quiet = orders(muted);
        firstTwoOrders(muted, quiet);
        check(voiceOnly(muted, quiet, 3), "an audible row did not stage before mute");
        muted.permitsVoice = false;
        muted.performer.voicePolicyChanged();
        muted.permitsVoice = true;
        muted.performer.voicePolicyChanged();
        muted.draw(1230);
        muted.draw(1330);
        check(muted.speech == 0, "re-enabling voice rearmed the revoked pending line");
        near(muted.engine.model.get("mouth"), .25f, "a voice setting erased authored mouth");

        TextureRun timed = wholeOrderTexture();
        ClassicSession boundary = orders(timed);
        firstTwoOrders(timed, boundary);
        check(voiceOnly(timed, boundary, 3), "audio deadline probe lacked its order");
        timed.delayUi = true;
        timed.orderClock.time = 1230;
        timed.draw(1230);
        check(!timed.ui.isEmpty() && timed.speech == 0, "expiry requires a real undelivered swap");
        timed.orderClock.time = 2030;
        timed.drainUi();
        check(timed.speech == 0, "exact expired order started after its delayed receipt");

        TextureRun app = wholeOrderTexture();
        ClassicSession appSession = orders(app);
        firstTwoOrders(app, appSession, 0, 1);
        app.orderClock.time = 1130;
        check(app.performer.appLaunch("com.example.fixture") && app.speech == 1,
                "native app-launch voice lost its existing pre-cover opportunity");
        app.draw(1230);
        check(app.speech == 1, "the app-launch swap replayed the same recording");
    }

    private static void wholeOrdersRetireFailuresAndWindows() {
        TextureRun failed = wholeOrderTexture();
        ClassicSession retry = orders(failed);
        firstTwoOrders(failed, retry);
        check(voiceOnly(failed, retry, 3), "the failing frame did not own a real action");
        failed.loseSwap = true;
        failed.draw(1230);
        check(failed.errors == 1 && failed.speech == 0, "a failed swap granted speech");
        failed.expectedSpeechStart = 1230;
        failed.open(1230, false);
        failed.flush();
        check(failed.speech == 1, "current action could not retry after a failed swap");
        near(failed.engine.model.get("mouth"), 0f, "first successful replacement pre-aged the still-current mouth");
        check(silentSuccessor(failed, retry, 4), "silent successor missed the replacement");
        failed.open(1340, false);
        failed.flush();
        check(failed.speech == 1, "a replacement frame reopened the predecessor before the pending silent receipt");
        near(failed.engine.model.get("mouth"), .275f, "a shown mouth did not survive resize");
        near(failed.engine.model.get("body"), 0f, "replacement skipped the current order's first sample");
        failed.draw(1440);
        near(failed.engine.model.get("mouth"), .525f, "later replacement sample lost the continuing mouth");
        near(failed.engine.model.get("body"), .2f, "replacement lost its complete current order");

        TextureRun stale = wholeOrderTexture();
        ClassicSession retired = orders(stale);
        firstTwoOrders(stale, retired);
        check(voiceOnly(stale, retired, 3), "stale-delivery control lacked its action");
        stale.delayUi = true;
        stale.draw(1230);
        check(!stale.ui.isEmpty() && stale.speech == 0, "fixture did not hold a real posted frame effect");
        stale.loop.stop(stale.target);
        while (!stale.ui.isEmpty()) stale.ui.remove().run();
        check(stale.speech == 0, "a receipt from a replaced window started voice");

        TextureRun abandoned = wholeOrderTexture();
        ClassicSession active = orders(abandoned);
        firstTwoOrders(abandoned, active);
        check(voiceOnly(abandoned, active, 3), "failed attempt B did not stage");
        abandoned.loseSwap = true;
        abandoned.beforeSwap = () -> check(silentSuccessor(abandoned, active, 4), "C did not overlap B");
        abandoned.draw(1230);
        abandoned.open(1340, false);
        abandoned.flush();
        check(abandoned.speech == 0, "a superseded failed swap revived speech");
        near(abandoned.engine.model.get("mouth"), 0f, "a failed swap preserved B's mouth behind C");
        near(abandoned.engine.model.get("body"), 0f, "C skipped its first successfully sampled body");
        abandoned.draw(1440);
        near(abandoned.engine.model.get("body"), .2f, "C lost its authored model time");
        check(abandoned.speech == 0, "later C frame revived failed B speech");
        System.out.println("PASS: whole frame receipt, muted/expired/retired voice and last drawn mouth");
    }

    private static void overdueFrameConsumesTheExactCurrentBody(int winnerPriority, int hold) {
        TextureRun run = new TextureRun();
        ClassicSession session = orders(run);
        run.orderClock.time = 1000;
        check(session.submit(0, new ClassicSession.Order(1, 800, null, null, "base", 1, 400), true),
                "the original motion did not enter the real session");
        run.draw(1100);

        run.orderClock.time = TextureRun.SystemClock.time = 1105;
        check(session.submit(0, new ClassicSession.Order(2, hold, null, null, "unshown", 1, 400), true),
                "B did not enter the real session before its draw");
        run.flush(); // The later frame is due at 1116, but has not yet executed.
        check(!run.frames.isEmpty() && run.engine.model.get("unshown") == 0f,
                "B already sampled or the overdue frame was absent");

        boolean won = voiceOnly(run, session, winnerPriority); // UI effective at 1130.
        check(won == (winnerPriority > 2 || hold == 25), "unexpected action deadline boundary");
        TextureRun.SystemClock.time = 1230;
        run.frames.remove().run(); // Older due timestamp runs before the subsequently queued media commands.
        near(run.engine.model.get("unshown"), won ? 0f : .9f,
                "overdue frame sampled an order that was no longer current at its consumption");
        if (won) {
            near(run.engine.model.get("base"), 1f, "rejecting an undrawn body cut its drawn predecessor");
            check(run.speech == 1, "the admitted speech used a different owner or timestamp");
            run.draw(1230);
            near(run.engine.model.get("mouth"), .25f, "the already queued mouth lost its original order time");
        }
    }

    private static void overdueAdmissionKeepsTheNewBodyAndRejectsRetiredGeneration() {
        TextureRun latest = new TextureRun();
        ClassicSession session = orders(latest);
        firstTwoOrders(latest, session);
        latest.flush();
        check(voiceOnly(latest, session, 3), "superseding bodyless order was not accepted");
        latest.orderClock.time = 1140;
        check(session.submit(0, new ClassicSession.Order(4, 800, null, null, "tap", 1, 400), true),
                "a legitimate body could not replace the bodyless order");
        TextureRun.SystemClock.time = 1230;
        latest.frames.remove().run();
        near(latest.engine.model.get("unshown"), 0f, "the overdue frame used B instead of waiting for the new body");
        near(latest.engine.model.get("body"), 0f, "the overdue frame borrowed a not-yet-staged command");
        near(latest.engine.model.get("base"), 1f, "declining B cut the existing body");
        latest.draw(1240);
        near(latest.engine.model.get("body"), .2f, "later valid body missed its authored time");
        near(latest.engine.model.get("unshown"), 0f, "later valid body brought back B");

        TextureRun retired = displayedBase();
        retired.body("unshown", 1120);
        retired.flush();
        retired.motion.clear(); // Existing UI epoch reset beats the already-due old frame.
        TextureRun.SystemClock.time = 1230;
        retired.frames.remove().run();
        near(retired.engine.model.get("unshown"), 0f, "retired motion generation entered the native queue");
        retired.target = new ClassicPerformer.Presentation((owner, visible) -> {});
        retired.open(1230, false);
        retired.flush();
        retired.body("tap", 1240);
        retired.draw(1340);
        near(retired.engine.model.get("body"), .2f, "retirement suppressed a new owner's valid motion");
        System.out.println("PASS: native consumption fences overdue, equal-deadline and retired body tickets");
    }

    private static void oldRunCannotConsumeAfterItsReplacementClaimsTheWindow() {
        TextureRun run = displayedBase();
        Probe retired = run.engine;
        run.body("unshown", 1120);
        run.flush();
        run.beforePose = () -> run.open(1230, false);
        run.draw(1128);
        near(retired.model.get("unshown"), 0f,
                "old run consumed a staged body after a replacement took its window");
        run.flush();
        near(run.engine.model.get("unshown"), .9f, "old run displaced the still-valid replacement body");
    }

    private static TextureRun displayedBase() {
        TextureRun run = new TextureRun();
        run.open(1000, false);
        run.flush();
        run.body("base", 1000);
        run.draw(1100);
        // Keep this coordinate neutral on A's first sample so the fade weight
        // is comparable to the rebuilt model's initial parameter baseline.
        check(run.engine.model.writes == 1 && run.engine.model.get("base") == 0f,
                "the initial body did not own the successful swap");
        return run;
    }

    private static void winner(TextureRun run) {
        run.body("tap", 1130);
        run.lip("line", 1130);
    }

    private static void restoredSceneDoesNotResurrectAnUnshownBody() {
        TextureRun live = displayedBase();
        TextureRun replaced = displayedBase();
        replaced.body("unshown", 1120);
        for (TextureRun run : new TextureRun[]{live, replaced}) winner(run);
        int liveBefore = live.engine.model.writes;
        live.draw(1230);
        replaced.flush();
        // Same presentation, new TextureView scene before either command drew.
        replaced.open(1230, false);
        replaced.flush();
        near(replaced.engine.model.get("unshown"), 0f, "actual replacement Scene replayed an unshown body");
        near(replaced.engine.model.get("base"), live.engine.model.get("base"),
                "unshown B prematurely interrupted sampled A at 1120 rather than C at 1130");
        near(replaced.engine.model.get("body"), .2f, "replacement body kept the authored start");
        near(replaced.engine.model.get("mouth"), .25f, "replacement mouth kept its independent time");
        check(replaced.engine.model.writes == live.engine.model.writes - liveBefore,
                "recreated queue did not match the genuinely sampled layers");
    }

    private static void receiptsRespectFailedRetiredAndAcceptedSwaps() {
        TextureRun lost = displayedBase();
        lost.body("unshown", 1120);
        lost.loseSwap = true;
        lost.draw(1125);
        near(lost.engine.model.get("unshown"), .9f, "failure did not occur after B was sampled");
        check(lost.errors == 1, "native swap seam did not fail exactly once");
        winner(lost);
        lost.open(1230, false);
        lost.flush();
        near(lost.engine.model.get("unshown"), 0f, "an unsuccessful framebuffer promoted a fading body");

        TextureRun retry = displayedBase();
        retry.body("unshown", 1120);
        retry.loseSwap = true;
        retry.draw(1125);
        retry.open(1128, false);
        retry.flush();
        near(retry.engine.model.get("unshown"), .9f, "the still-current body did not retry the failed swap");
        winner(retry);
        retry.open(1230, false);
        retry.flush();
        check(retry.engine.model.get("unshown") > .7f, "successfully retried B did not fade behind C");

        TextureRun retired = displayedBase();
        retired.body("unshown", 1120);
        retired.beforeSwap = () -> {
            winner(retired);
            retired.open(1230, false);
        };
        retired.draw(1125);
        retired.flush();
        near(retired.engine.model.get("unshown"), 0f, "a swap finishing after run replacement blessed B");
        near(retired.engine.model.get("body"), .2f, "retired run rewrote the new body's timeline");

        TextureRun overlapped = displayedBase();
        overlapped.body("unshown", 1120);
        overlapped.beforeSwap = () -> winner(overlapped);
        overlapped.draw(1125);
        overlapped.open(1230, false);
        overlapped.flush();
        check(overlapped.engine.model.get("unshown") > .7f,
                "a successful B did not remain in the blend when C was submitted during swap");
        near(overlapped.engine.model.get("body"), .2f, "receipt for B erased the pending successor C");

        TextureRun held = displayedBase();
        held.body("unshown", 1120);
        held.open(1125, true);
        held.flush();
        winner(held); // Staged in the presentation history, not delivered to the held GL owner.
        held.open(1230, false);
        held.flush();
        near(held.engine.model.get("unshown"), 0f, "the transparent trial became body history");

        TextureRun accepted = displayedBase();
        accepted.body("unshown", 1120);
        accepted.open(1125, true);
        accepted.flush();
        accepted.holdPresentation = false;
        check(accepted.loop.accept(accepted.target, () -> true), "held window could not accept");
        accepted.flush();
        winner(accepted);
        accepted.open(1230, false);
        accepted.flush();
        check(accepted.engine.model.get("unshown") > .7f, "accepted unmasked B lost its legitimate fade");

        TextureRun cleared = displayedBase();
        cleared.body("unshown", 1120);
        cleared.beforeSwap = () -> {
            cleared.motion.clear();
            cleared.target = new ClassicPerformer.Presentation((source, visible) -> {});
            cleared.open(1230, false);
        };
        cleared.draw(1125);
        cleared.flush();
        check(cleared.engine.model.writes == 0, "a retired presentation repopulated its emptied history");

        TextureRun cutoff = displayedBase();
        cutoff.body("unshown", 1120);
        cutoff.open(1125, false);
        winner(cutoff); // Queued after replacement. Its command must not appear on the earlier swap.
        cutoff.flush();
        near(cutoff.engine.model.get("body"), 0f, "restore borrowed a later scene command");
        near(cutoff.engine.model.get("unshown"), 0f, "the earlier restore consumed a superseded body");
        cutoff.draw(1230);
        near(cutoff.engine.model.get("body"), .2f, "queued successor C did not appear on its own frame");
        System.out.println("PASS: actual scenes preserve witnessed bodies across resize, failure, retry and retirement");
    }

    private static TextureRun displayedGaze() {
        TextureRun run = new TextureRun();
        run.open(1000, false);
        run.flush();
        run.latest.point = new TextureRun.LookPoint(80, -40);
        for (long now = 1016; now < 1256; now += 16) run.draw(now);
        check(run.engine.gaze.x() > .2f && run.engine.gaze.y() > .3f,
                "qualified touch never moved the displayed gaze");
        return run;
    }

    private static TextureRun heldForegroundGaze() {
        TextureRun run = wholeOrderTexture();
        run.playback.foreground = true;
        orders(run);
        run.stroke = ClassicGesture.begin(run.target, 80, 40, 8);
        check(run.stroke != null, "sample did not start from an admitted M128 frame");
        run.strokeDownTime = 1000;
        run.pointer = 3;
        run.latest.point = new TextureRun.LookPoint(80, -40);
        for (long now = 1016; now < 1256; now += 16) run.draw(now);
        return run;
    }

    private static void heldForegroundLookSurvivesNativeResize() {
        TextureRun reference = heldForegroundGaze();
        TextureRun resized = heldForegroundGaze();
        TextureRun.SystemClock.time = 1256;
        resized.onSurfaceTextureSizeChanged(resized.surface, 140, 260);
        resized.flush();
        for (long now = 1272; now <= 2440; now += 16) {
            reference.draw(now);
            resized.draw(now);
        }
        System.out.println("M128_HELD_GAZE donor-target=" + reference.engine.gaze.x() + "/"
                + reference.engine.gaze.y() + " resized=" + resized.engine.gaze.x() + "/"
                + resized.engine.gaze.y());
        near(resized.engine.gaze.x(), reference.engine.gaze.x(), "held M128 look re-centered at same-surface resize");
        near(resized.engine.gaze.y(), reference.engine.gaze.y(), "new projection reinterpreted an old pixel target");
        check(resized.stroke == null, "old reaction ticket survived resize");

        for (boolean swapped : new boolean[] {false, true}) {
            TextureRun coalesced = heldForegroundGaze();
            coalesced.delayUi = true;
            TextureRun.SystemClock.time = 1256;
            coalesced.onSurfaceTextureSizeChanged(coalesced.surface, 120, 190);
            if (swapped) coalesced.flush();
            check(coalesced.loop.inputWindow(coalesced.target) == null, "resize published an unproved input window");
            coalesced.onSurfaceTextureSizeChanged(coalesced.surface, 160, 300);
            coalesced.flush();
            coalesced.drainUi();
            for (long now = 1272; now <= 2440; now += 16) coalesced.draw(now);
            near(coalesced.engine.gaze.x(), reference.engine.gaze.x(), "coalesced resize lost held X");
            near(coalesced.engine.gaze.y(), reference.engine.gaze.y(), "coalesced resize lost held Y");
        }

        for (String excluded : new String[] {"Home", "cover", "failed", "different-window", "released"}) {
            TextureRun other = heldForegroundGaze();
            switch (excluded) {
                case "Home": other.playback.foreground = false; break;
                case "cover": other.playback.focused = false; break;
                case "failed": other.loseSwap = true; other.draw(1256); break;
                case "different-window": other.open(1256, false, 140, 260); break;
                case "released": other.stroke.cancel(); other.latest.point = null; break;
                default: throw new AssertionError(excluded);
            }
            TextureRun.SystemClock.time = 1256;
            if (!excluded.equals("different-window")) {
                other.onSurfaceTextureSizeChanged(other.surface, 140, 260);
            }
            other.flush();
            for (long now = 1272; now <= 2440; now += 16) other.draw(now);
            check(other.latest.resizedLook == null && other.engine.gaze.centered(),
                    excluded + " carried a retired or ineligible target");
        }
        System.out.println("PASS: held M128 gaze, coalesced resize, release, Home, cover and failed windows");
    }

    private static void gazeSurvivesNativeSceneReplacement() {
        TextureRun run = displayedGaze();
        ClassicGaze previous = run.engine.gaze;
        float beforeX = previous.x(), beforeY = previous.y();
        run.open(1256, false, 140, 200);
        run.flush();
        float afterX = run.engine.gaze.x(), afterY = run.engine.gaze.y();
        System.out.println("SAME_ROLE_GAZE before=" + beforeX + "/" + beforeY
                + " replacement=" + afterX + "/" + afterY);
        near(afterX, beforeX, "same-role replacement snapped the successfully displayed horizontal gaze");
        near(afterY, beforeY, "same-role replacement snapped the successfully displayed vertical gaze");
        check(run.latest.point == null, "a replacement stole the retired finger");
        previous.center();
        previous.restartFrameClock();
        previous.update(1256);
        for (long now = 1272; now < 2200; now += 16) {
            previous.update(now);
            run.draw(now);
            near(run.engine.gaze.x(), previous.x(), "replacement discarded the prior horizontal velocity");
            near(run.engine.gaze.y(), previous.y(), "replacement discarded the prior vertical velocity");
        }
        check(Math.abs(run.engine.gaze.x()) < .01f && Math.abs(run.engine.gaze.y()) < .01f,
                "the retired target was not released toward neutral");

        for (String interrupted : Arrays.asList("failed", "retired-before-swap")) {
            TextureRun changed = displayedGaze();
            float x = changed.engine.gaze.x(), y = changed.engine.gaze.y();
            changed.latest.point = new TextureRun.LookPoint(12, -133);
            Probe rejected = changed.engine;
            changed.loseSwap = interrupted.equals("failed");
            if (!changed.loseSwap) {
                changed.beforeSwap = () -> changed.open(1390, false, 140, 200);
            }
            changed.draw(1372);
            check(Math.abs(rejected.gaze.x() - x) > .005f, "the rejected native frame never sampled a new look");
            if (interrupted.equals("failed")) {
                check(changed.errors == 1, "actual synthetic EGL swap failure did not retire the scene");
                changed.open(1390, false);
            }
            changed.flush();
            near(changed.engine.gaze.x(), x, interrupted + " native draw became the next horizontal pose");
            near(changed.engine.gaze.y(), y, interrupted + " native draw became the next vertical pose");
        }

        TextureRun held = new TextureRun();
        held.open(1100, true);
        held.latest.point = new TextureRun.LookPoint(80, -40);
        // Inject a diagnostic look before the held draw, independently of user input.
        held.beforePose = () -> {
            held.engine.gaze.update(1050);
            held.engine.gaze.update(1080);
        };
        held.flush();
        check(held.engine.gaze.x() > 0f, "held negative control had no gaze to reject");
        held.open(1148, false);
        held.flush();
        near(held.engine.gaze.x(), 0f, "masked preparation published a visible look");

        TextureRun next = displayedGaze();
        next.target = new ClassicPerformer.Presentation((owner, available) -> {});
        next.gazeHistory = new ClassicGaze.Drawn(); // The actual resume path is tested separately.
        next.open(1272, false);
        next.flush();
        near(next.engine.gaze.x(), 0f, "a new presentation revived another visit's gaze");
        System.out.println("PASS: gaze continuity, velocity, failed and retired swaps, and fresh presentation");
    }

    private static ClassicShake lean(float x) {
        ClassicShake sensor = new ClassicShake();
        sensor.acceleration(x, 0, 0);
        sensor.magnetic(0, 1, 0, 0);
        return sensor;
    }

    private static TextureRun displayedRoll() {
        TextureRun run = new TextureRun();
        orders(run);
        check(run.performer.canDispatch(), "fixture did not show a qualified first viewport");
        run.latest.tilt = lean(-9.80665f).tilt;
        for (long now = 1016; now < 1250; now += 16) run.draw(now);
        check(run.modelRoll > 35f, "no displayed tilt established before resize");
        return run;
    }

    private static final class DonorRoll {
        private long now;
        EXACT_ACCEL_ROLL
        float draw(long at) {
            now = at;
            update();
            return 90f * Yx();
        }
    }

    private static void rollSurvivesNativeResize() {
        TextureRun run = displayedRoll();
        float shown = run.modelRoll;
        ClassicShake.Tilt old = run.latest.tilt;
        run.onSurfaceTextureSizeChanged(run.surface, 140, 200);
        run.flush();
        System.out.println("SAME_ROLE_TILT shown=" + shown + " replacement=" + run.modelRoll);
        near(run.modelRoll, shown, "same active TextureView resize snapped the displayed roll to neutral");
        near(old.degrees(1250), 0f, "the retired subscription still has paint authority");
        check(run.latest.tilt == null, "replacement acquired the old sensor owner");
        ClassicShake replacement = new ClassicShake();
        run.latest.tilt = replacement.tilt;
        DonorRoll donor = new DonorRoll();
        donor.k(1f, 0f, 0f); // The last valid paired sample in the old viewport.
        float expected = 0f;
        for (long now = 1016; now < 1250; now += 16) expected = donor.draw(now);
        near(shown, expected, "donor and pre-resize fixture start at the same roll");
        for (long now = 1264; now <= 1584; now += 16) {
            // setupView changes neither the sensor target nor the filter.
            expected = donor.draw(now);
            run.draw(now);
        }
        System.out.println("RESIZE_WITHOUT_NEW_SENSOR_PAIR donor=" + expected + " shown=" + run.modelRoll);
        near(run.modelRoll, expected, "resize with no new pair changed the last sampled tilt");

        replacement.magnetic(0, 1, 0, 0);
        replacement.acceleration(9.80665f, 0, 0);
        run.draw(1600);
        near(run.modelRoll, donor.draw(1600), "magnetic-first startup cut off the held roll without a real pair");
        replacement.magnetic(0, 1, 0, 0);
        donor.k(-1f, 0f, 0f);
        for (long now = 1616; now <= 2704; now += 16) {
            run.draw(now);
            near(run.modelRoll, donor.draw(now), "fresh opposite pair did not take over the bridged roll");
        }
        check(run.modelRoll < -75f, "fresh opposite tilt never took control");

        TextureRun absent = displayedRoll();
        absent.onSurfaceTextureSizeChanged(absent.surface, 140, 200);
        absent.flush();
        absent.latest.updateTilt(null, true); // The replacement's first current input observation refused.
        for (long now = 1264; now < 2350; now += 16) absent.draw(now);
        check(Math.abs(absent.modelRoll) < .01f, "a denied or missing sensor left a stale pose indefinitely");

        TextureRun raced = displayedRoll();
        float last = raced.modelRoll;
        raced.beforeSwap = () -> raced.onSurfaceTextureSizeChanged(raced.surface, 140, 200);
        raced.draw(1312); // Real old draw computes a different roll before native size callback wins.
        check(Math.abs(raced.modelRoll - last) > 1f, "retired draw did not exercise different paint");
        raced.flush();
        near(raced.modelRoll, last, "retired swap replaced the last accepted roll snapshot");

        TextureRun failed = displayedRoll();
        failed.loseSwap = true;
        failed.draw(1312);
        check(failed.errors == 1, "swap failure control did not exercise the real context error");
        failed.onSurfaceTextureSizeChanged(failed.surface, 140, 200);
        failed.flush();
        near(failed.modelRoll, 0f, "a failed window authorized a resize roll");

        TextureRun covered = displayedRoll();
        covered.playback.focused = false;
        covered.onSurfaceTextureSizeChanged(covered.surface, 140, 200);
        covered.flush();
        near(covered.modelRoll, 0f, "a covered view authorized a resize roll");

        TextureRun preview = new TextureRun();
        preview.open(1000, true);
        preview.latest.tilt = lean(-9.80665f).tilt;
        preview.flush();
        check(preview.modelRoll > 0f, "masked control did not compute any tilt");
        preview.onSurfaceTextureSizeChanged(preview.surface, 140, 200);
        preview.flush();
        near(preview.modelRoll, 0f, "masked preparation authorized a resize roll");

        TextureRun next = displayedRoll();
        next.onSurfaceTextureSizeChanged(new TextureRun.SurfaceTexture(), 140, 200);
        check(next.width == 100 && next.height == 160 && next.target.visible(),
                "a foreign size event affected the live role");
        next.target = new ClassicPerformer.Presentation((owner, available) -> {});
        next.open(1272, false);
        next.flush();
        near(next.modelRoll, 0f, "a fresh presentation borrowed the previous tilt");
        System.out.println("PASS: same resize tilt, fresh/opposite input, neutral fallback and window ownership");
    }

    private static void rollSurvivesCoalescedNativeSizes() {
        int failures = 0;
        for (boolean swapped : new boolean[]{false, true}) {
            TextureRun run = displayedRoll();
            float shown = run.modelRoll;
            ClassicShake.Tilt old = run.latest.tilt;
            run.delayUi = true;
            run.onSurfaceTextureSizeChanged(run.surface, 140, 200);
            if (swapped) {
                run.flush(); // first native frame swaps, proof intentionally not yet delivered
                near(run.modelRoll, shown, "first replacement before UI proof lost the prior paint");
                check(!run.ui.isEmpty(), "receipt control did not isolate UI delivery");
            }
            check(run.loop.inputWindow(run.target) == null && !run.target.visible(),
                    "intermediate replacement had already published its own input proof");
            run.onSurfaceTextureSizeChanged(run.surface, 170, 220);
            run.flush();
            check(run.loop.inputWindow(run.target) == null, "resize itself improperly published input");
            float after = run.modelRoll;
            // One more native size callback before the final queued UI receipt.
            run.onSurfaceTextureSizeChanged(run.surface, 180, 240);
            run.flush();
            check(run.loop.inputWindow(run.target) == null, "repeat resize promoted input admission");
            near(run.modelRoll, shown, "third coalesced resize lost the original paint");
            run.drainUi();
            check(run.loop.inputWindow(run.target) != null && run.target.visible()
                    && run.width == 180 && run.height == 240, "the final viewport never proved itself");
            near(old.degrees(1264), 0, "the original sensor was still active at final qualification");
            check(run.latest.tilt == null, "coalesced resize retained an old subscription");
            System.out.println("COALESCED_ROLE_TILT afterIntermediateSwap=" + swapped
                    + " shown=" + shown + " final=" + after);
            if (Math.abs(after - shown) > .0001f) failures++;
            check(run.latest.tilt == null, "no first sensor check was expected");
            run.draw(1264);
            check(run.modelRoll > shown, "unsampled coalesced viewport abandoned the accepted target");
            run.latest.updateTilt(lean(9.80665f).tilt, true);
            run.draw(1280);
            check(run.modelRoll > 20f, "first fresh pair reset the bridged filter");
            for (long now = 1296; now < 2300; now += 16) run.draw(now);
            check(run.modelRoll < -75f, "fresh opposite pair did not replace coalesced tilt");
        }
        check(failures == 0, "same owner resize lineage reset the displayed roll in " + failures + " cases");
    }

    private static void coalescedSizesDiscardRetiredPaint() {
        for (String boundary : Arrays.asList("cover", "failed", "retired", "non-resize")) {
            TextureRun run = displayedRoll();
            run.delayUi = true;
            run.onSurfaceTextureSizeChanged(run.surface, 140, 200);
            switch (boundary) {
                case "cover":
                    // Scope can expire even before the owner receives its pause callback.
                    run.playback.focused = false;
                    break;
                case "failed":
                    run.loseSwap = true;
                    run.flush();
                    check(!run.loseSwap && !run.ui.isEmpty(), "the intermediate live swap did not fail");
                    break;
                case "retired":
                    run.loop.stop(run.target);
                    break;
                case "non-resize":
                    run.open(1264, false); // Same Presentation, ordinary open, not native resize.
                    break;
                default: throw new AssertionError(boundary);
            }
            check(run.loop.inputWindow(run.target) == null, "negative control retained an input window");
            run.onSurfaceTextureSizeChanged(run.surface, 170, 220);
            run.playback.focused = true;
            run.flush();
            near(run.modelRoll, 0f, boundary + " leaked earlier resize paint");
            run.drainUi();
            check(run.loop.inputWindow(run.target) != null, "neutral replacement failed its independent proof");
        }
        TextureRun neutral = displayedRoll();
        neutral.onSurfaceTextureSizeChanged(neutral.surface, 140, 200);
        neutral.flush();
        ClassicShake.Tilt fresh = lean(9.80665f).tilt;
        neutral.latest.tilt = fresh;
        neutral.draw(1264);
        fresh.retire();
        neutral.draw(1280);
        near(neutral.modelRoll, 0f, "neutral swap control did not supersede the inherited pose");
        neutral.onSurfaceTextureSizeChanged(neutral.surface, 170, 220);
        neutral.flush();
        near(neutral.modelRoll, 0f, "a displayed neutral frame revived an older inherited pose");
        System.out.println("PASS: coalesced size paint clears on cover, failure, retirement, ordinary open and neutral paint");
    }

    private static TextureRun displayedPose() {
        TextureRun run = new TextureRun();
        orders(run, true);
        run.simulatePose = true;
        run.open(1000, false);
        run.flush();
        run.body("pose-base", 1000);
        run.draw(1010);
        run.body("pose-switch", 1020);
        run.draw(1220);
        check(run.target.visible() && run.playback.ownsResize(run.target), "initial original role was not proven");
        near(run.opacities[1], .42f, "did not draw a partial layer handoff");
        near(run.opacities[2], .42f, "the authored linked layer did not follow");
        return run;
    }

    private static void declaredPoseSurvivesNativeResize() {
        TextureRun live = displayedPose(), changed = displayedPose();
        live.draw(1250);
        TextureRun.SystemClock.time = 1250;
        changed.onSurfaceTextureSizeChanged(changed.surface, 140, 200);
        changed.flush();
        System.out.println("DECLARED_RESIZE live=" + Arrays.toString(live.opacities)
                + " replacement=" + Arrays.toString(changed.opacities));
        for (int part = 0; part < 3; part++) {
            near(changed.opacities[part], live.opacities[part],
                    "native viewport resize restarted an authored part transition: " + part);
        }
    }

    private static TextureRun finishedAuthoredParameters() {
        return finishedAuthoredParameters(false,true,true);
    }

    private static TextureRun finishedAuthoredParameters(boolean foreground, boolean l3Activities, boolean sharedOriginal) {
        TextureRun run = wholeOrderTexture();
        if (foreground) {
            run.playback=run.new ClassicHomePlayback(true,l3Activities,sharedOriginal);
            run.useRealLifecycle=true;
            run.drawOrders=l3Activities;
            run.target=null;
            TextureRun.SystemClock.time=1000;
        }
        ClassicSession session = orders(run, true);
        run.orderClock.time = 1130;
        check(session.submit(0, new ClassicSession.Order(3, 100, "speech", "line-short", "tap", 1, 1), false),
                "original body and lip were not admitted");
        run.draw(1130); // Establish the authored MTNs' actual first sample before testing expiry.
        run.draw(1180);
        run.orderClock.through(1320);
        run.draw(1429);
        run.draw(1830);
        run.draw(1940);
        check(!run.simulatePose && run.engine.body.aLY().isEmpty() && run.engine.lip.aLY().isEmpty(),
                "the fixture needs both finished queues without a pose sidecar");
        near(run.engine.model.get("body"), .8f, "settled old body");
        near(run.engine.model.get("mouth"), .6f, "settled old mouth");
        return run;
    }

    private static void finishedAuthoredParametersSurviveOrdinaryPause() {
        TextureRun run=finishedAuthoredParameters();
        run.useRealLifecycle=true;
        ClassicPerformer.Presentation old=run.target;
        run.session.pause(); run.flush();
        check(run.target==null && !old.visible() && run.speech==0,"old presentation survived pause");
        TextureRun.SystemClock.time=2050;
        run.orderClock.time=2050;
        run.session.resume();
        run.flush();
        System.out.println("FINISHED_NATIVE_PAUSE restored="+run.engine.model.get("body")
                +"/"+run.engine.model.get("mouth")+" writes="+run.engine.model.writes+" speech="+run.speech);
        near(run.engine.model.get("body"),.8f,"ordinary retained Home view discarded settled authored body");
        near(run.engine.model.get("mouth"),.6f,"ordinary retained Home view discarded settled authored mouth");
        check(run.target!=old && !old.visible() && run.loop.inputWindow(run.target)!=null
                && run.engine.model.writes==0 && run.speech==0
                && run.engine.body.aLY().isEmpty() && run.engine.lip.aLY().isEmpty(),
                "warm visual recovery reused a motion, input or audio authority");
    }

    private static void ordinaryPausePaintBoundaries() {
        for (String mode : List.of("foreground","active-body","active-lip","undrawn-order",
                "held","failed","retired","native-replaced","native-resized","changed-pack",
                "native-changed-on-revoke","detach-reattach","new-attachment","resumed-failed",
                "unproved","released","duplicate-pause")) {
            TextureRun run=finishedAuthoredParameters();
            run.useRealLifecycle=true;
            if (mode.equals("foreground")) run.playback.foreground=true;
            else if (mode.equals("active-body")) {
                run.body("idle",1950);
                run.draw(2000);
                check(!run.engine.body.aLY().isEmpty(),"body negative did not retain a running native queue");
            } else if (mode.equals("active-lip")) {
                run.lip("line",1950);
                run.draw(2000);
                check(!run.engine.lip.aLY().isEmpty(),"lip negative did not retain a running native queue");
            } else if (mode.equals("undrawn-order")) {
                run.orderClock.time=2000;
                check(run.session.submit(0,new ClassicSession.Order(3,100,"speech","line-short","tap",1,1),false),
                        "undrawn-order case did not admit a pending whole action");
            } else if (mode.equals("held")) {
                run.holdPresentation=true;
                run.draw(1950);
            } else if (mode.equals("failed")) {
                run.loseSwap=true;
                run.draw(1950);
                check(run.errors==1,"failed case did not lose EGL");
            } else if (mode.equals("retired")) {
                run.loop.stop(run.target);
            } else if (mode.equals("native-changed-on-revoke")) {
                run.beforeStopInputs=() -> run.viewportVersion++;
            } else if (mode.equals("unproved")) {
                run.open(2000,false);
                check(run.loop.inputWindow(run.target)==null,"unproved replacement already admitted");
            }
            run.session.pause();
            run.flush();
            if (mode.equals("released")) {
                run.session.release();
                check(run.released && run.target==null && run.pausedPaint==null && run.resumedPaint==null,
                        "release did not retire exact owner and CPU paint");
                continue;
            }
            if (mode.equals("duplicate-pause")) run.pause();
            run.holdPresentation=false;
            if (mode.equals("native-replaced")) { run.surface=new TextureRun.SurfaceTexture(); run.texture=run.surface; run.viewportVersion++; }
            if (mode.equals("native-resized")) { run.viewportVersion++; run.width=140; run.height=210; }
            if (mode.equals("changed-pack")) run.visual=new TextureRun.ClassicVisualPack();
            if (mode.equals("detach-reattach")) { run.attached=false; run.discardPausedPaint(); run.attached=true; }
            if (mode.equals("new-attachment")) run.playback=run.new ClassicHomePlayback();
            if (mode.equals("resumed-failed")) run.loseSwap=true;
            TextureRun.SystemClock.time=2050;
            run.orderClock.time=2050;
            run.session.resume();
            run.flush();
            boolean preserve=mode.equals("duplicate-pause");
            if (mode.equals("resumed-failed")) {
                // An unproved new presentation is not the eligible in-place
                // context recovery case. Its unsuccessful paint cannot cross
                // a subsequent explicit pause/resume even on this texture.
                check(!run.contextRetried && run.errors==1 && run.loop.inputWindow(run.target)==null,
                        "failed first warm swap was admitted or automatically retried");
                run.session.pause(); run.flush();
                TextureRun.SystemClock.time=2150; run.orderClock.time=2150;
                run.session.resume(); run.flush();
            }
            near(run.engine.model.get("body"),preserve?.8f:0f,mode+" carried wrong authored body");
            near(run.engine.model.get("mouth"),preserve?.6f:0f,mode+" carried wrong authored mouth");
            check(run.engine.model.writes==0 && run.engine.body.aLY().isEmpty() && run.engine.lip.aLY().isEmpty()
                    && run.speech==0,mode+" replayed an old queue, write or recording");
        }
        System.out.println("PASS: warm Home settled paint only; 17 boundary cases including native revocation, detach, attachment replacement, failed first resumed swap and duplicate pause");
    }

    private static TextureRun newHeldForeground(TextureRun prior, Object basis, boolean samePack, long at) {
        TextureRun fresh = wholeOrderTexture();
        if (samePack) { fresh.visual = prior.visual; fresh.pack = prior.pack; }
        fresh.playback = fresh.new ClassicHomePlayback(true,true,true);
        fresh.useRealLifecycle=true;
        fresh.target = null;
        fresh.holdPresentation = true;
        fresh.offerCover(basis);
        TextureRun.SystemClock.time = at;
        orders(fresh,true,at);
        fresh.flush();
        check(fresh.session != null && fresh.performer != null && fresh.speech==0,
                "fresh foreground was not a connected held session");
        check(!fresh.playback.usesL3Activities(),"M128 borrowed Home-return policy");
        check(fresh.target.visible() && fresh.loop.inputWindow(fresh.target)==null,
                "new held proof borrowed unmasked input");
        near(fresh.engine.model.get("body"), 0f, "new transparent trial borrowed previous body");
        near(fresh.engine.model.get("mouth"), 0f, "new transparent trial borrowed previous mouth");
        return fresh;
    }

    private static void settledForegroundCoverUsesOnlyItsFreshUnmaskedOwner() {
        for (String mode : List.of("same-pack","active-body","active-lip","undrawn-order",
                "held","failed","retired","hidden","detached","independent","foreign-pack","spent-basis",
                "never-accept","failed-new-frame","native-replaced-after-stop","detach-cycle-after-stop")) {
            TextureRun old = finishedAuthoredParameters(true,true,!mode.equals("independent"));
            check(!old.playback.usesL3Activities(),"original dedicated view acquired Home-return policy");
            BooleanSupplier retired = old.target.lease();
            if (mode.equals("active-body")) {
                old.body("idle",1950); old.draw(2000);
                check(!old.engine.body.aLY().isEmpty(),"active body negative failed to enqueue");
            } else if (mode.equals("active-lip")) {
                old.lip("line",1950); old.draw(2000);
                check(!old.engine.lip.aLY().isEmpty(),"active lip negative failed to enqueue");
            } else if (mode.equals("undrawn-order")) {
                old.orderClock.time=2000;
                check(old.session.submit(0,new ClassicSession.Order(3,100,"speech","line-short","tap",1,1),false),
                        "undrawn negative failed to submit");
            } else if (mode.equals("held")) {
                old.holdPresentation=true; old.draw(1950);
            } else if (mode.equals("failed")) {
                // Real lifecycle uses the real one-shot recovery, unlike the older
                // direct TextureRun.open helper with optional recovery disabled.
                check(!old.contextRetried && old.loop.inputWindow(old.target)!=null && !old.frames.isEmpty(),
                        "old loss test lacked an admitted draw");
                TextureRun.Scene beforeLoss=old.latest;
                old.loseSwap=true; old.draw(1950);
                check(!old.loseSwap && old.contextRetried && old.latest!=beforeLoss
                        && old.errors==0 && old.loop.inputWindow(old.target)==null && !old.work.isEmpty(),
                        "first old failed swap did not queue the existing one-shot recovery");
                old.loseSwap=true; old.flush(); // Fail the queued replacement's actual first swap too.
                check(!old.loseSwap && old.contextRetried && old.errors==1
                        && old.loop.inputWindow(old.target)==null,
                        "failed old recovery swap did not terminate its native proof");
            } else if (mode.equals("retired")) old.loop.stop(old.target);
            else if (mode.equals("hidden")) old.shown=false;
            else if (mode.equals("detached")) old.attached=false;
            BooleanSupplier backdrop = old.retireForPassiveBackdrop();
            BooleanSupplier coverNative = backdrop == null ? null : old.coverNative();
            Object basis = coverNative == null ? null : old.takeCover();
            if (mode.equals("failed")) {
                check(backdrop==null && coverNative==null && basis==null,
                        "terminal old failure retained a passive producer or CPU receipt");
                System.out.println("M128_OLD_NATIVE_TERMINAL recovery=true errors="+old.errors+" receipt=false");
            }
            // The production Activity deliberately hides its old layer before a real Pause.
            old.shown=false;
            if (mode.equals("native-replaced-after-stop")) {
                old.surface=new TextureRun.SurfaceTexture();
                old.texture=old.surface;
                old.viewportVersion++;
            } else if (mode.equals("detach-cycle-after-stop")) {
                old.attached=false; old.detachCycle(); old.attached=true;
            }
            old.session.pause(); old.session.release(); old.flush();
            if (coverNative == null || !coverNative.getAsBoolean()) basis=null;
            check(!retired.getAsBoolean() && old.released && old.target==null && old.speech==0,
                    "cover did not retire original renderer/session/audio");
            if (mode.equals("spent-basis")) {
                TextureRun rejected = newHeldForeground(old,basis,false,2100);
                rejected.acceptPresentation(rejected.target.lease()); rejected.flush();
                near(rejected.engine.model.get("mouth"),0f,"foreign pack acquired prior mouth");
                rejected.session.release(); rejected.flush();
            }
            TextureRun fresh = newHeldForeground(old,basis,!mode.equals("foreign-pack"),2200);
            if (mode.equals("never-accept")) {
                check(fresh.loop.inputWindow(fresh.target)==null,"unaccepted held frame acquired input");
                fresh.session.release(); fresh.flush(); continue;
            }
            if (mode.equals("failed-new-frame")) fresh.loseSwap=true;
            fresh.acceptPresentation(fresh.target.lease()); fresh.flush();
            if (mode.equals("failed-new-frame")) {
                check(fresh.errors==1 && fresh.loop.inputWindow(fresh.target)==null,
                        "failed first new unmasked swap acquired a window");
                fresh.session.release(); fresh.flush();
                fresh = newHeldForeground(old,basis,true,2300);
                fresh.acceptPresentation(fresh.target.lease()); fresh.flush();
            }
            boolean preserve = mode.equals("same-pack");
            System.out.println("M128_COVER_BASIS "+mode+" body="+fresh.engine.model.get("body")
                    +" mouth="+fresh.engine.model.get("mouth")+" writes="+fresh.engine.model.writes);
            near(fresh.engine.model.get("body"),preserve?.8f:0f,mode+" wrong covered body");
            near(fresh.engine.model.get("mouth"),preserve?.6f:0f,mode+" wrong covered mouth");
            check(fresh.engine.model.writes==0 && fresh.engine.body.aLY().isEmpty() && fresh.engine.lip.aLY().isEmpty()
                    && fresh.engine.gaze.centered() && fresh.speech==0 && fresh.loop.inputWindow(fresh.target)!=null,
                    "cover replayed an order, audio, gaze or unproved input");
            fresh.session.release(); fresh.flush();
        }
    }

    private static void finishedAuthoredParametersSurviveNativeResize() {
        for (boolean page : new boolean[]{false, true}) {
            TextureRun run = finishedAuthoredParameters();
            run.playback.foreground = page;
            run.onSurfaceTextureSizeChanged(run.surface, 140, 200);
            run.flush();
            System.out.println("FINISHED_NATIVE_MTN resized=" + run.engine.model.get("body")
                    + "/" + run.engine.model.get("mouth") + " writes=" + run.engine.model.writes);
            near(run.engine.model.get("body"), .8f, "resize discarded the saved finished body parameter");
            near(run.engine.model.get("mouth"), .6f, "resize discarded the saved finished mouth parameter");
            check(run.engine.model.writes == 0 && run.speech == 0, "restoring values replayed an ended queue");
            run.body("idle", 2040);
            run.lip("line", 2040);
            run.draw(2140);
            near(run.engine.model.get("body"), .2f, "saved body overrode the next animation");
            near(run.engine.model.get("mouth"), .25f, "saved mouth overrode the next animation");
        }
    }

    private static TextureRun activeIndependentBody(boolean page) {
        TextureRun run = finishedAuthoredParameters();
        run.playback.foreground = page;
        run.body("idle", 2040);
        run.draw(2140);
        check(!run.engine.body.aLY().isEmpty() && run.engine.lip.aLY().isEmpty(),
                "fixture needs a running independent body queue");
        near(run.engine.model.get("body"), .2f, "new body must already have changed");
        near(run.engine.model.get("mouth"), .6f, "uninterrupted donor-shaped queue keeps prior mouth");
        return run;
    }

    private static void independentlySettledMouthSurvivesActiveBodyResize() {
        for (boolean page : new boolean[]{false, true}) {
            TextureRun control = activeIndependentBody(page), changed = activeIndependentBody(page);
            control.draw(2240);
            TextureRun.SystemClock.time = 2240;
            changed.onSurfaceTextureSizeChanged(changed.surface, 140, 200);
            changed.flush();
            System.out.println("INDEPENDENT_SETTLED_MOUTH page=" + page
                    + " uninterrupted=" + control.engine.model.get("mouth")
                    + " resized=" + changed.engine.model.get("mouth"));
            near(changed.engine.model.get("mouth"), control.engine.model.get("mouth"),
                    "active independent body resize discarded the previously settled mouth");
            near(changed.engine.model.get("body"), control.engine.model.get("body"),
                    "restoring the independent mouth changed live body sampling");
            check(changed.speech == 0, "restoring an untouched value replayed speech");
        }
    }

    private static void partialSettledBasisNeverReplaysActiveOrForeignParameters() {
        for (boolean page : new boolean[]{false, true}) {
            TextureRun run = finishedAuthoredParameters();
            run.playback.foreground = page;
            // Half-weight active body blends from .8 to .5. Do not seed a
            // replacement with that sampled .5 or the old overlapping .8.
            run.loop.command(run.target, run.motion.body("body-blend", 400, 400, 2040, 800));
            run.draw(2240);
            near(run.engine.model.get("body"), .5f, "active curve did not blend from prior settled .8");
            run.onSurfaceTextureSizeChanged(run.surface, 120, 190);
            run.flush();
            near(run.engine.model.get("body"), .1f, "active blend was replayed from its old saved value");
            near(run.engine.model.get("mouth"), .6f, "unrelated settled value was lost beside active blend");
            check(run.speech == 0, "blend resize requested speech");

            TextureRun alternating = activeIndependentBody(page);
            alternating.body("body-return", 2240);
            alternating.draw(2340);
            // Previous active body changed the old .8, then a later curve
            // returned exactly to .8. That cannot requalify the older basis.
            near(alternating.engine.model.get("body"), .8f, "alternating track did not return to the old value");
            alternating.body("unshown", 2440);
            alternating.draw(2540);
            alternating.draw(2850);
            check(!alternating.engine.body.aLY().isEmpty(), "different active queue must still be running");
            alternating.onSurfaceTextureSizeChanged(alternating.surface, 140, 200);
            alternating.flush();
            near(alternating.engine.model.get("body"), 0f, "a changed then matching active value resurrected the old basis");
            near(alternating.engine.model.get("mouth"), .6f, "changing an independent body lost the settled mouth");

            TextureRun overlapping = activeIndependentBody(page);
            overlapping.orderClock.through(2240);
            check(overlapping.session.submit(0, new ClassicSession.Order(3, 800,
                    "speech", "line", null, 1, 1), false), "fresh overlapping mouth was refused");
            overlapping.draw(2240);
            overlapping.draw(2340);
            near(overlapping.engine.model.get("mouth"), .25f, "fresh overlapping mouth was not sampled");
            overlapping.onSurfaceTextureSizeChanged(overlapping.surface, 140, 200);
            overlapping.flush();
            near(overlapping.engine.model.get("mouth"), .25f, "old settled mouth overrode a new active mouth");
            check(overlapping.speech == 0 && alternating.speech == 0, "native restore produced new speech");

            for (String mode : List.of("failed", "masked", "retired", "new-owner", "new-pack")) {
                TextureRun changed = activeIndependentBody(page);
                if (mode.equals("failed") || mode.equals("masked") || mode.equals("retired")) {
                    changed.beforePose = () -> {
                        changed.engine.model.aLe();
                        changed.engine.model.d("mouth", .43f);
                        changed.engine.model.aLf();
                    };
                }
                if (mode.equals("failed")) {
                    changed.allowContextRecovery = true;
                    changed.delayUi = true;
                    changed.loseSwap = true;
                    changed.draw(2240);
                    changed.drainUi();
                    check(changed.contextRetried && changed.errors == 0, "expected bounded EGL recovery");
                } else if (mode.equals("masked")) {
                    changed.holdPresentation = true;
                    changed.draw(2240);
                    changed.holdPresentation = false;
                    changed.onSurfaceTextureSizeChanged(changed.surface, 140, 200);
                } else if (mode.equals("retired")) {
                    changed.beforeSwap = () -> changed.open(2240, false, 140, 200);
                    changed.draw(2240);
                } else if (mode.equals("new-owner")) {
                    changed.stop();
                    changed.target = new ClassicPerformer.Presentation((owner, available) -> {});
                    changed.settledMotionHistory = new TextureRun.Model.MotionHistory();
                    changed.motion.clear();
                    changed.open(2240, false);
                } else {
                    changed.visual = new TextureRun.ClassicVisualPack();
                    changed.open(2240, false, 140, 200);
                }
                changed.flush();
                boolean fresh = mode.equals("new-owner") || mode.equals("new-pack");
                near(changed.engine.model.get("mouth"), fresh ? 0f : .6f,
                        mode + " active frame changed settled value provenance");
                check(changed.speech == 0, mode + " replayed speech");
            }
        }
        System.out.println("PASS: independently settled basis, active overlap/alternation, failed/masked/retired swaps and fresh owner/pack");
    }

    private static void unshownSettledParametersCannotReplaceVisiblePaint() {
        for (String mode : List.of("failed", "masked", "new-owner")) {
            TextureRun run = finishedAuthoredParameters();
            run.beforePose = () -> {
                // Model double: simulate a different saved buffer on this exact attempted draw.
                run.engine.model.aLe();
                run.engine.model.d("body", .93f);
                run.engine.model.d("mouth", .43f);
                run.engine.model.aLf();
            };
            if ("failed".equals(mode)) {
                run.allowContextRecovery = true;
                run.delayUi = true;
                run.loseSwap = true;
            } else {
                run.holdPresentation = true;
            }
            run.draw(1950);
            near(run.engine.model.get("body"), .93f, mode + " did not generate a competing body pose");
            near(run.engine.model.get("mouth"), .43f, mode + " did not generate a competing mouth pose");
            if ("failed".equals(mode)) {
                run.drainUi();
                check(run.contextRetried && run.errors == 0, "the exact failed frame did not start bounded recovery");
            } else {
                run.holdPresentation = false;
                if ("new-owner".equals(mode)) {
                    run.stop();
                    run.target = new ClassicPerformer.Presentation((owner, available) -> {});
                    run.settledMotionHistory = new TextureRun.Model.MotionHistory();
                    run.open(1950, false);
                } else run.onSurfaceTextureSizeChanged(run.surface, 150, 210);
            }
            run.flush();
            boolean fresh = "new-owner".equals(mode);
            near(run.engine.model.get("body"), fresh ? 0f : .8f, mode + " wrong saved body provenance");
            near(run.engine.model.get("mouth"), fresh ? 0f : .6f, mode + " wrong saved mouth provenance");
            check(run.engine.model.writes == 0 && run.speech == 0, mode + " replayed settled output");
        }
    }

    private static void contextRecoveryKeepsOnlySuccessfulPoseAndRoll() {
        for (boolean foreground : new boolean[]{false, true}) {
            TextureRun live = displayedPose(), recovered = displayedPose();
            recovered.playback.foreground = foreground;
            recovered.allowContextRecovery = true;
            ClassicShake sensor = new ClassicShake();
            sensor.acceleration(-9.80665f, 0, 0);
            sensor.magnetic(1, 2, 3, 0);
            recovered.latest.tilt = sensor.tilt;
            recovered.draw(1235);
            float roll = recovered.modelRoll;
            check(roll > 0f, "did not swap an actual tilted frame");
            recovered.delayUi = true;
            recovered.loseSwap = true;
            recovered.draw(1250); // A different advanced pose and roll never swap.
            float failedRoll = recovered.modelRoll;
            check(failedRoll > roll, "failed swap did not sample a different roll");
            check(!recovered.target.lease().getAsBoolean(), "loss kept its old input lease");
            recovered.drainUi();
            check(recovered.contextRetried && recovered.errors == 0, "exact EGL loss did not restart");
            recovered.flush();
            live.draw(1250);
            System.out.println("EGL_PAINT expected=" + Arrays.toString(live.opacities)
                    + " recovered=" + Arrays.toString(recovered.opacities)
                    + " roll=" + roll + "/" + recovered.modelRoll + " failed=" + failedRoll);
            sameDeclaredPose(recovered, live, "context restoration of selected authored parts");
            near(recovered.modelRoll, roll, "context restoration of last swapped roll");
            check(recovered.latest.point == null && recovered.latest.resizedLook == null
                    && recovered.latest.tilt == null, "retry borrowed its predecessor's input");
            check(recovered.loop.inputWindow(recovered.target) == null, "restored paint stood in for a fresh pose");
            recovered.drainUi();
            check(recovered.loop.inputWindow(recovered.target) != null, "fresh context could not take input");
        }
    }

    private static void sameDeclaredPose(TextureRun actual, TextureRun expected, String context) {
        for (int part = 0; part < 3; part++) {
            near(actual.opacities[part], expected.opacities[part], context + ": part " + part);
        }
    }

    private static void coalescedNativeResizePreservesOnlyOwnedDeclaredPose() {
        for (boolean swapped : new boolean[]{false, true}) {
            TextureRun live = displayedPose(), run = displayedPose();
            run.delayUi = true;
            TextureRun.SystemClock.time = 1250;
            run.onSurfaceTextureSizeChanged(run.surface, 140, 200);
            if (swapped) {
                live.draw(1250);
                run.flush();
                sameDeclaredPose(run, live, "intermediate frame");
                check(!run.ui.isEmpty(), "fixture did not defer the intermediate swap receipt");
            }
            TextureRun.SystemClock.time = 1280;
            run.onSurfaceTextureSizeChanged(run.surface, 170, 220);
            run.flush();
            live.draw(1280);
            sameDeclaredPose(run, live, "coalesced size before qualification (intermediate=" + swapped + ")");
            check(run.loop.inputWindow(run.target) == null, "pose continuity admitted input before proof");
            run.drainUi();
            check(run.target.visible() && run.loop.inputWindow(run.target) != null,
                    "own final viewport never admitted");
            live.draw(1900);
            run.onSurfaceTextureSizeChanged(run.surface, 190, 270);
            run.flush();
            sameDeclaredPose(run, live, "saved model visibility after the authored body finished");
            near(run.opacities[1], 1f, "face did not reach its declared alpha");
        }

        // A rendered-but-retired frame cannot overwrite the last successful pose.
        TextureRun live = displayedPose(), retired = displayedPose();
        retired.beforeSwap = () -> retired.onSurfaceTextureSizeChanged(retired.surface, 140, 200);
        retired.draw(1250);
        retired.flush();
        live.draw(1250);
        sameDeclaredPose(retired, live, "retired in-progress draw did not become paint");

        for (String boundary : Arrays.asList("foreign", "cover", "failed", "retired", "ordinary", "masked")) {
            TextureRun run = displayedPose();
            TextureRun.SystemClock.time = 1250;
            switch (boundary) {
                case "foreign":
                    run.onSurfaceTextureSizeChanged(new TextureRun.SurfaceTexture(), 140, 200);
                    near(run.opacities[1], .42f, "a foreign size callback changed current paint");
                    continue;
                case "cover":
                    run.playback.focused = false;
                    break;
                case "failed":
                    run.loseSwap = true;
                    run.draw(1250);
                    check(run.errors == 1, "pose failure control did not fail EGL");
                    break;
                case "retired":
                    run.loop.stop(run.target);
                    break;
                case "ordinary":
                    run.open(1250, false, 140, 200);
                    run.flush();
                    break;
                case "masked":
                    run.open(1250, true);
                    run.flush();
                    check(run.loop.inputWindow(run.target) == null, "held trial proof was visible");
                    break;
                default: throw new AssertionError(boundary);
            }
            run.onSurfaceTextureSizeChanged(run.surface, 170, 220);
            run.flush();
            near(run.opacities[1], 0f, boundary + " leaked live pose from another ownership");
            near(run.opacities[2], 0f, boundary + " leaked linked layer");
        }
        System.out.println("PASS: same native pose and linked fade, coalesced resize at two proof orderings, stale/masked negatives");
    }

    private static TextureRun displayedHair() {
        TextureRun run = new TextureRun();
        run.simulateHair = true;
        run.open(1000, false);
        run.flush();
        run.hairInput = 1.25f;
        for (long now = 1016; now <= 1192; now += 16) run.draw(now);
        run.hairInput = 0f;
        run.draw(1208);
        check(Math.abs(run.engine.model.get("hair_angle")) > .01f
                && Math.abs(run.engine.model.get("hair_velocity")) > .01f,
                "staged physics had no live deformation or velocity");
        return run;
    }

    private static void sameHair(TextureRun actual, TextureRun expected, String state) {
        for (String channel : Arrays.asList("hair_angle", "hair_velocity")) {
            float continued = expected.engine.model.get(channel);
            float rebuilt = actual.engine.model.get(channel);
            if (!state.equals("after resize")) {
                System.out.println("PHYSICS " + state + " " + channel + " continued=" + continued
                        + " rebuilt=" + rebuilt);
            }
            near(rebuilt, continued, state + ": role strand state snapped instead of continuing");
        }
    }

    private static void hairSurvivesNativeSceneReplacement() {
        TextureRun live = displayedHair(), replaced = displayedHair();
        live.draw(1224);
        replaced.open(1224, false, 140, 200);
        replaced.flush();
        sameHair(replaced, live, "same owner resize");
        for (long time = 1240; time <= 1352; time += 16) {
            live.draw(time);
            replaced.draw(time);
            sameHair(replaced, live, "after resize");
        }

        for (boolean swapFails : new boolean[]{true, false}) {
            TextureRun control = displayedHair(), raced = displayedHair();
            raced.hairInput = -1f;
            raced.loseSwap = swapFails;
            if (!swapFails) raced.beforeSwap = () -> raced.open(1240, false, 140, 200);
            raced.draw(1224);
            if (swapFails) {
                check(raced.errors == 1, "failed swap did not retire the scene");
                raced.open(1240, false, 140, 200);
            }
            raced.hairInput = 0f;
            raced.flush();
            control.draw(1240);
            sameHair(raced, control, swapFails ? "failed swap" : "retired before swap");
        }

        TextureRun control = displayedHair(), masked = displayedHair();
        masked.hairInput = -1f;
        masked.open(1224, true, 140, 200);
        masked.flush();
        masked.hairInput = 0f;
        masked.open(1240, false, 140, 200);
        masked.flush();
        control.draw(1240);
        sameHair(masked, control, "masked swap");

        TextureRun newOwner = displayedHair();
        newOwner.target = new ClassicPerformer.Presentation((owner, available) -> {});
        newOwner.hairHistory = new TextureRun.Model.HairHistory(); // Real lifecycle checked separately.
        newOwner.open(1240, false);
        newOwner.flush();
        near(newOwner.engine.model.get("hair_angle"), 0f, "new presentation borrowed the previous deformation");
        near(newOwner.engine.model.get("hair_velocity"), 0f, "new presentation borrowed the previous velocity");
    }

    public static void main(String[] arguments) throws Exception {
        selectedOrdinaryOrdersStartOnTheirNativeFrame();
        ordinaryReceiptBoundaries();
        gazeSurvivesNativeSceneReplacement();
        heldForegroundLookSurvivesNativeResize();
        hairSurvivesNativeSceneReplacement();
        declaredPoseSurvivesNativeResize();
        finishedAuthoredParametersSurviveNativeResize();
        finishedAuthoredParametersSurviveOrdinaryPause();
        settledForegroundCoverUsesOnlyItsFreshUnmaskedOwner();
        ordinaryPausePaintBoundaries();
        independentlySettledMouthSurvivesActiveBodyResize();
        partialSettledBasisNeverReplaysActiveOrForeignParameters();
        unshownSettledParametersCannotReplaceVisiblePaint();
        contextRecoveryKeepsOnlySuccessfulPoseAndRoll();
        coalescedNativeResizePreservesOnlyOwnedDeclaredPose();
        rollSurvivesNativeResize();
        rollSurvivesCoalescedNativeSizes();
        coalescedSizesDiscardRetiredPaint();
        idleCannotEraseTheFirstTapFrame();
        aProvenTapOwnsItsConsumedPriorityWindow();
        onlyTheConsumedVisitOwnsTheNextIdle();
        undrawnVoiceAndLipCannotEnterTheNextOrder();
        sampledVoiceCanContinueThroughASilentSuccessor();
        aLiveMotionOutlastsItsShortCatalogueSlotOnResize();
        selectedTouchStartsOnTheNativeFrame();
        physicalReceiptBoundaries();
        aDelayedReplacementStartsThePriorBodyFadeAtConsumption();
        aSlowTrackReadCannotPreAgeTheOutgoingFade();
        coexistingFadesKeepTheirOwnNativeEntryHistory();
        onlyTheOriginalForcedPackageCanSpeakBeforeItsFrame();
        ordinaryPackageStillRequiresItsOwnAudibleFrame();
        appLaunchBetweenActualSwapAndUiAudio();
        wholeOrderSubmissionKeepsPermissionAndDeadline();
        wholeOrdersRetireFailuresAndWindows();
        restoredSceneDoesNotResurrectAnUnshownBody();
        receiptsRespectFailedRetiredAndAcceptedSwaps();
        voiceOnlyWinsBeforeDraw(true);
        voiceOnlyWinsBeforeDraw(false);
        omittedBodyKeepsExactFrameAndOrderOwnership();
        overdueFrameConsumesTheExactCurrentBody(3, 800);
        overdueFrameConsumesTheExactCurrentBody(2, 25); // Exact deadline allows equal priority.
        overdueFrameConsumesTheExactCurrentBody(2, 26); // One millisecond early leaves B valid.
        overdueAdmissionKeepsTheNewBodyAndRejectsRetiredGeneration();
        oldRunCannotConsumeAfterItsReplacementClaimsTheWindow();
        stagedBodyConsumesOnlyTheLastBeforeFrame();
        timedIdle(false, false);
        timedIdle(true, true);
        timedIdle(true, false);
        System.out.println("PASS: missing or refused idle preserves native body/lip; a real idle replaces them");
        overlappingWindows();
        originalSignedFades();
        originalTextRows("indented", false);
        originalTextRows("indented", true);
        originalTextRows("header-list", false);
        originalTextRows("header-list", true);
        for (String key : new String[]{"invalid-header", "invalid-header-prefix",
                "invalid-signed-header", "invalid-curve"}) {
            Probe invalid = new Probe();
            try {
                invalid.body(key, 0, 0, 2000);
                throw new AssertionError("Malformed MTN text parsed: " + key);
            } catch (IllegalArgumentException expected) {
                check(invalid.model.writes == 0, "Malformed MTN wrote into the model");
            }
        }
        System.out.println("PASS: original MTN indented and final-scalar headers, body/lip samples, invalid rows");

        Probe live = new Probe();
        live.body("idle", 100, 400, 1000);
        check(live.model.writes == 0, "Enqueue sampled the idle pose before a draw");
        live.draw(1200);
        near(live.model.get("body"), .3f, "Idle used order start, not delayed draw time");
        near(live.model.get("VISIBLE:coat"), .4f, "Idle part opacity");
        int written = live.model.writes;
        live.lip("line", 1250);
        live.body("tap", 0, 400, 1250);
        check(live.model.writes == written, "Enqueue sampled tap, lip, or the older fading body");
        live.draw(1450);
        near(live.model.get("body"), .3f, "Tap timeline");
        near(live.model.get("mouth"), .5f, "Lip timeline");
        near(live.model.get("VISIBLE:coat"), .9f, "Tap part opacity");
        check(live.model.writes - written == 5, "Draw must sample each body layer once, then lip once");

        Probe restored = new Probe();
        restored.fadingBody("idle", 100, 400, 1000, 1250);
        restored.body("tap", 0, 400, 1250);
        restored.lip("line", 1250);
        check(restored.model.writes == 0, "Rebuilding tracks sampled historical poses on the new model");
        restored.draw(1450);
        near(restored.model.get("body"), .3f, "Restored tap timeline");
        near(restored.model.get("mouth"), .5f, "Restored lip timeline");
        near(restored.model.get("VISIBLE:coat"), .9f, "Restored part opacity");
        check(restored.model.writes == 5, "Recreated draw lost a body layer");

        restored.lip(null, 1460);
        written = restored.model.writes;
        restored.draw(1500);
        check(restored.model.writes - written == 4, "Cleared lip wrote into the next pose");
        restored.body("idle", 0, 400, 1630); // Same queue used by the next accepted idle order.
        written = restored.model.writes;
        restored.draw(1730);
        check(restored.model.writes > written, "Idle return never evaluated");
        near(restored.model.get("VISIBLE:coat"), .4f, "Idle return part opacity");
        near(restored.model.get("mouth"), .5f, "Cleared queue no longer overwrites mouth state");
        check(bvl.aMp() == bvl.aMt(), "Synthetic clock leaked");
        System.out.println("PASS: delayed first draw, body fade, shared lip timeline, opacity, restoration and lip clear");
    }
}
"""


if __name__ == "__main__":
    unittest.main()
