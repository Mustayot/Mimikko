package org.mimikko.launcher.companion;

import org.mimikko.launcher.companion.ReactionController.Frame;
import org.mimikko.launcher.companion.ReactionController.Hit;

/** The Canvas and hit test share this transform, including offsets during a reaction. */
final class FigurePose {
    static final float HEAD_Y = -34, HEAD_RADIUS = 36;
    static final float BODY_Y = 35, BODY_RADIUS = 40;

    final float x, y, scale;

    FigurePose(int width, int height, Frame frame) {
        scale = Math.min(width, height) / 220f;
        float dx = 0;
        float dy = 0;
        if (frame.command != null) {
            switch (frame.command.motion) {
                case BOB: dy = 14; break;
                case TILT: dx = 18; break;
                case HOP: dy = -32; break;
                case SLEEP: dy = 10; break;
                case WAKE: dy = -20; break;
            }
        }
        x = width / 2f + dx * frame.movement * scale;
        y = height / 2f + dy * frame.movement * scale;
    }

    Hit hit(float screenX, float screenY) {
        if (scale <= 0) return Hit.MISS;
        float localX = (screenX - x) / scale;
        float localY = (screenY - y) / scale;
        if (inside(localX, localY - HEAD_Y, HEAD_RADIUS)) return Hit.HEAD;
        if (inside(localX, localY - BODY_Y, BODY_RADIUS)) return Hit.BODY;
        return Hit.MISS;
    }

    private static boolean inside(float x, float y, float radius) {
        return x * x + y * y <= radius * radius;
    }
}
