package org.mimikko.launcher.companion;

import java.io.IOException;

/** Fixed diagnostic input previously checked on host: 16 ms steps; inspect only after return. */
final class VisualPhysicsPulse {
    interface Step {
        void advance(long elapsed, float headX, float headZ, float bodyX) throws IOException;
    }

    private VisualPhysicsPulse() {}

    static void run(Step step) throws IOException {
        for (int tick = 1; tick <= 31; tick++) {
            boolean pressed = tick >= 10 && tick < 30;
            step.advance(tick * 16L, pressed ? 15f : 0f, pressed ? -10f : 0f, pressed ? 4f : 0f);
        }
    }
}
