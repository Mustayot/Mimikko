package org.mimikko.launcher.companion;

import def.bvl;
import jp.live2d.ALive2DModel;
import jp.live2d.motion.ClassicMotionStart;
import jp.live2d.motion.d;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Synthetic curve values, real recovered motion queue and fade weights. No art or native window. */
public final class BodyBlendHost implements ClassicRenderLoop.Scene {
    private final d bodies = new d();
    private final List<String> weights = new ArrayList<>();
    private Consumer<BooleanSupplier> receipt;

    private final class Curve extends jp.live2d.motion.a {
        private final String key;

        Curve(String key, int in, int out) {
            this.key = key;
            rh(in);
            ri(out);
        }

        @Override public int aLU() { return 2000; }

        @Override public void a(ALive2DModel unused, long now, float weight, d.a entry) {
            if (!Float.isFinite(weight) || weight < 0 || weight > 1) throw new AssertionError();
            // At the exact fade deadline the original queue can visit one zero-weight sample.
            if (weight > 0) weights.add(key + ":" + Float.floatToIntBits(weight));
        }
    }

    @Override public void open() {}
    @Override public void close() {}
    @Override public void idle() { throw new AssertionError(); }
    @Override public void lip(String key, long at) { throw new AssertionError(); }
    @Override public ClassicFrame draw() { throw new AssertionError(); }

    @Override public void body(String key, int in, int out, long start) {
        ClassicMotionStart.enqueue(bodies, new Curve(key, in, out), start);
    }

    @Override public void stageBody(String key, int in, int out, long start, BooleanSupplier canConsume,
            Consumer<BooleanSupplier> sampled) {
        if (!canConsume.getAsBoolean()) return;
        receipt = sampled;
    }

    @Override public void fadingBody(String key, int in, int out, long start, long interrupted) {
        body(key, in, out, start);
        ClassicGles.fadeAt(bodies, interrupted);
    }

    private List<String> sample(long time) {
        weights.clear();
        bvl.di(time);
        try {
            bodies.b(null);
            return weights;
        } finally {
            bvl.aMr();
        }
    }

    private void donorDraw(String key, int in, int out, long now) {
        bvl.di(now);
        try {
            // Uninterrupted donor: enqueue, then draw at the actual first sample.
            bodies.a(new Curve(key, in, out), false);
            bodies.b(null);
            receipt.accept(() -> true);
            receipt = null;
        } finally {
            bvl.aMr();
        }
    }

    public static void main(String[] args) {
        ClassicMotionState motion = new ClassicMotionState();
        BodyBlendHost live = new BodyBlendHost();
        motion.body("idle", 50, 800, 100, 2000).accept(live);
        live.donorDraw("idle", 50, 800, 100);
        motion.body("tap_face", 100, 50, 300, 2000).accept(live);
        live.donorDraw("tap_face", 100, 50, 300);
        motion.body("shake", 250, 200, 350, 2000).accept(live);
        live.donorDraw("shake", 250, 200, 350);
        int mismatches = 0;
        int[] counts = new int[4];
        for (long now = 350; now <= 1200; now++) {
            long tick = now;
            BodyBlendHost restored = new BodyBlendHost();
            motion.restore(() -> tick).accept(restored);
            List<String> expected = live.sample(now);
            counts[expected.size()]++;
            if (!expected.equals(restored.sample(now))) mismatches++;
        }
        if (mismatches != 0 || !Arrays.equals(counts, new int[]{0, 101, 701, 49})) {
            throw new AssertionError(mismatches + " mismatches; active layers " + Arrays.toString(counts));
        }
        System.out.println("PASS: 851 uninterrupted vs restored body queue samples");
    }
}
