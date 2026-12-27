"""Replay the L3 and ClassicGles pose writes with controlled awake and media clocks."""
import hashlib
from pathlib import Path
import subprocess
import tempfile

from stage import repair

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PACKAGE = "org.mimikko.launcher.companion"


def probe(out):
    def read(path):
        return (ROOT / path).read_text(encoding="utf-8")

    def put(name, source):
        (out / (name + ".java")).write_text(source, encoding="utf-8")

    # Pin the original oracle before copying method slices to a temporary compile only.
    digest = hashlib.sha256()

    def original(name):
        source = read("reference/source/" + name + ".java")
        digest.update(source.encode())
        return source

    framework = "com/mimikko/live2d/framework/"
    put("l", original(framework + "l"))
    base = original(framework + "c")
    model = original("def/Live2dModel")
    physics = original(framework + "j")
    put("bvk", original("def/bvk"))
    # Substitute the input of nanoTime, not the runtime's motion-clock override.
    clock = repair("def/bvl", original("def/bvl"))
    put("bvl", clock.replace("System.nanoTime()", "clockNanos")
        .replace("public class bvl {", "public class bvl { public static long clockNanos;"))
    hair = "jp/live2d/physics/PhysicsHair"
    put("PhysicsHair", repair(hair, original(hair)))
    if digest.hexdigest() != "eaf8bfd6cbbee771c225b24cd480143e622ce401549810834eac17f1ad143674":
        raise ValueError("Recheck original pose and clock inputs")
    if base.count("bMX") != 1 or model.count("bMX") != 1:
        raise ValueError("Recheck original model epoch")

    def between(source, start, end):
        a = source.index(start)
        return source[a:source.index(end, a)]

    app = "app/src/main/java/" + PACKAGE.replace(".", "/")
    put("ClassicGaze", read(app + "/ClassicGaze.java"))
    put("ClassicPose", read(app + "/ClassicPose.java"))
    gles = (HERE / "android" / PACKAGE.replace(".", "/") / "ClassicGles.java").read_text(encoding="utf-8")
    # Extract the frame up to projection. No Android/GL, real clip or asset claims.
    opened = between(gles, "    private long ", ";")
    field = opened.split()[-1]
    start = between(gles[gles.index("private void loadVisual"):], "            " + field + " = ", ";")
    frame = between(gles[gles.index("public ClassicFrame draw("):], "        long ", "        float[] matrix")
    update = between(model, "        double aMp =", "        if (this.bMQ)")
    strands = between(physics, "    private ArrayList<PhysicsHair>", "    public static j B(")
    put("ALive2DModel", PARAMETER_MODEL)
    put("ClockProbe", PROBE.replace("EPOCH_FIELD", opened).replace("INITIALIZE", start)
        .replace("STRANDS", strands).replace("CANDIDATE", frame).replace("ORIGINAL", update))
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                    "-source", "8", "-target", "8", "-Xlint:-options", "-d", str(out), *map(str, sorted(out.glob("*.java")))], check=True)
    subprocess.run(["java", "-cp", str(out), PACKAGE + ".ClockProbe"], check=True)


PARAMETER_MODEL = """
package jp.live2d;
import java.util.*;
public final class ALive2DModel {
    public final Map<String, Float> values = new TreeMap<>();
    public void aLe() { values.clear(); }
    public void aLf() {}
    public void update() {}
    public float mG(String key) { return values.getOrDefault(key, 0f); }
    public void c(String id, float value, float weight) {
        values.put(id, mG(id) * (1 - weight) + value * weight);
    }
    public void d(String id, float value, float weight) { values.put(id, mG(id) + value * weight); }
}
"""

PROBE = """
package org.mimikko.launcher.companion;
import def.bvl;
import java.util.*;
import jp.live2d.ALive2DModel;
import jp.live2d.physics.PhysicsHair;

final class ClockProbe {
    static final class SystemClock {
        static long elapsed;
        static long elapsedRealtime() { return elapsed; }
    }
    static final class Live2D { static int getError() { return 0; } }
    static final class Track {
        long sampled;
        void b(ALive2DModel m) { sampled = bvl.aMp(); }
    }
    static final class Rig {
        STRANDS
    }
    static PhysicsHair strand() {
        PhysicsHair h = new PhysicsHair();
        h.a(PhysicsHair.Src.SRC_TO_G_ANGLE, "PARAM_ANGLE_Z", 1f, .8f);
        h.a(PhysicsHair.Target.TARGET_FROM_ANGLE, "hair", .02f, 1f);
        return h;
    }
    final Rig bMK = new Rig();
    final List<PhysicsHair> hair = Arrays.asList(strand());
    final Track body = new Track(), lip = new Track(), bMH = new Track(), bMI = new Track();
    final ALive2DModel model = new ALive2DModel(), bME = new ALive2DModel();
    final ClassicGaze gaze = new ClassicGaze(new ClassicGaze.View(1, 1, 0, 0));
    // This source-pinned oracle has no optional pose descriptor.
    final ClassicPose pose = null;
    long bMX;
    float bMS, bMV, bMW, roll;
    EPOCH_FIELD;
    ClockProbe() {
        INITIALIZE;
        bMK.bNu.add(strand());
    }
    void draw() {
        CANDIDATE
    }
    void oracle() {
        ORIGINAL
    }
    public static void main(String[] args) {
        int badPose = 0, badHair = 0, frames = 0;
        for (long t : new long[]{1529, 89823, 2147483650L, 31536000123L}) {
            for (int resume = 0; resume < 3; resume++) {
                bvl.clockNanos = (t + resume * 1024) * 1000000L;
                SystemClock.elapsed = t + resume * 7200000L;
                ClockProbe p = new ClockProbe();
                for (int i = 0; i < 240; i++) {
                    int step = i == 0 ? 2 : (i % 5 == 0 ? 29 : 16);
                    bvl.clockNanos += step * 1000000L;
                    SystemClock.elapsed += step;
                    if (i == 20) p.gaze.point(150, 80, 400, 560);
                    if (i == 80) p.gaze.center();
                    p.bMS = (i % 19 - 9) / 90f;
                    p.roll = p.bMS * 90f;
                    p.draw();
                    if (p.body.sampled != SystemClock.elapsed || p.lip.sampled != SystemClock.elapsed
                            || bvl.aMp() != bvl.aMt()) throw new AssertionError("media epoch");
                    p.bMV = p.gaze.x();
                    p.bMW = p.gaze.y();
                    p.oracle();
                    Map<String, Float> a = p.model.values, b = p.bME.values;
                    Float expectedHair = b.remove("hair");
                    if (i > 0 && (expectedHair == null || !Float.isFinite(expectedHair))) {
                        throw new AssertionError("invalid reference strand");
                    }
                    if (!Objects.equals(a.remove("hair"), expectedHair)) badHair++;
                    if (b.size() != 7 || !a.equals(b)) badPose++;
                    frames++;
                }
            }
        }
        System.out.println("frames=" + frames + " poseMismatches=" + badPose + " hairMismatches=" + badHair);
        if (badPose + badHair != 0) throw new AssertionError("renderer mismatch");
    }
}
"""

if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as temp:
        probe(Path(temp))
