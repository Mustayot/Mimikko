package org.mimikko.launcher.companion;

import java.io.IOException;

/** Deterministic stimulus and raw comparator controls only; Android is not involved. */
public final class VisualPhysicsHost {
    private static int cases;

    private interface Operation { void run() throws IOException; }

    private static void yes(boolean value) {
        if (!value) throw new AssertionError("Visual physics control");
        cases++;
    }

    private static void reject(Operation operation) throws IOException {
        try {
            operation.run();
        } catch (IOException expected) {
            cases++;
            return;
        }
        throw new AssertionError("Expected a rejected physics comparison");
    }

    public static void main(String[] args) throws IOException {
        int[] ticks = {0}, pulses = {0};
        VisualPhysicsPulse.run((elapsed, x, z, body) -> {
            int step = ++ticks[0];
            if (elapsed != step * 16L) throw new AssertionError("Non-monotonic tick");
            boolean drive = step >= 10 && step <= 29;
            if (drive) pulses[0]++;
            if (x != (drive ? 15 : 0) || z != (drive ? -10 : 0) || body != (drive ? 4 : 0)) {
                throw new AssertionError("Different diagnostic stimulus");
            }
        });
        yes(ticks[0] == 31 && pulses[0] == 20);
        yes(!VisualProbePhase.physicsMode(false, null));
        yes(VisualProbePhase.physicsMode(true, "physics"));
        reject(() -> VisualProbePhase.physicsMode(true, null));
        reject(() -> VisualProbePhase.physicsMode(true, "other"));
        yes(!VisualProbePhase.PHYSICS_REFERENCE.simulate && VisualProbePhase.PHYSICS_PULSE.simulate
                && VisualProbePhase.PHYSICS_CLEAR.simulate && VisualProbePhase.PHYSICS_CLEAR.clear);
        int[] base = {0, 0x01010101, 0x50403020};
        int[] active = {0, 0x01010101, 0x50403002};
        int[] clear = {0, 0, 0};
        yes(VisualProbePhase.changed(base, active, clear) == 1);
        reject(() -> VisualProbePhase.changed(base, base, clear));
        reject(() -> VisualProbePhase.changed(base, active, new int[] {0, 0, 1}));
        reject(() -> VisualProbePhase.changed(base, active, new int[] {0, 0}));
        reject(() -> VisualProbePhase.changed(base, null, clear));
        System.out.println("PASS: " + cases + " fixed physics pulse and matched pixel controls (JVM only)");
    }
}
