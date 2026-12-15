package org.mimikko.launcher.companion;

import java.util.function.BooleanSupplier;

/** One single-pointer Home stream, with its exact down-time presentation/window. UI only. */
final class ClassicGesture {
    // Live2dView.A / TouchManager.Zb: strict radial displacement in physical pixels, not speed.
    static final float L3_FLICK_PIXELS = 100f;

    static final class Hit {
        final ClassicPerformer.Presentation presentation;
        private final BooleanSupplier window;
        final int kind;
        final float x, y;

        Hit(ClassicPerformer.Presentation presentation, BooleanSupplier window, int kind, float x, float y) {
            this.presentation = presentation;
            this.window = window;
            this.kind = kind;
            this.x = x;
            this.y = y;
        }

        boolean live(ClassicPerformer.Presentation current) {
            return presentation == current && window.getAsBoolean();
        }
    }

    private final ClassicPerformer.Presentation source;
    private final BooleanSupplier window;
    private final float x, y, slop;
    private final boolean tapRegion, flickRegion;
    private boolean tapCandidate = true;
    private boolean crossedFlick;
    private boolean ended;

    private ClassicGesture(ClassicPerformer.Presentation source, float x, float y, float slop,
            boolean tapRegion, boolean flickRegion) {
        this.source = source;
        window = source.lease();
        this.x = x;
        this.y = y;
        this.slop = slop;
        this.tapRegion = tapRegion;
        this.flickRegion = flickRegion;
    }

    static ClassicGesture begin(ClassicPerformer.Presentation source, float x, float y, float slop) {
        if (source == null || !Float.isFinite(x) || !Float.isFinite(y) || !Float.isFinite(slop) || slop < 0) return null;
        boolean tap = source.accepts(ClassicHitAreas.TAP, x, y);
        boolean flick = source.accepts(ClassicHitAreas.FLICK, x, y);
        return tap || flick ? new ClassicGesture(source, x, y, slop, tap, flick) : null;
    }

    void move(float currentX, float currentY) {
        if (ended) return;
        float distance = distance(currentX, currentY);
        if (!Float.isFinite(distance)) {
            cancel();
            return;
        }
        if (distance > slop) tapCandidate = false;
        if (distance > L3_FLICK_PIXELS) crossedFlick = true;
    }

    boolean mayHold() { return !ended && tapRegion && tapCandidate && window.getAsBoolean(); }

    void cancel() { ended = true; }

    Hit up(ClassicPerformer.Presentation current, float upX, float upY) {
        if (ended) return null;
        ended = true;
        if (source != current || !window.getAsBoolean()) return null;
        double distance = distance(upX, upY);
        if (!Float.isFinite(distance)) return null;
        // L3 decides flick at MOVE from the down point. Emit at uncancelled UP so Launcher3
        // can still intercept a page swipe or drag without a companion action.
        if (flickRegion && crossedFlick) {
            return new Hit(source, window, ClassicHitAreas.FLICK, x, y);
        }
        return tapRegion && tapCandidate && distance <= slop
                ? new Hit(source, window, ClassicHitAreas.TAP, upX, upY) : null;
    }

    private float distance(float otherX, float otherY) {
        float dx = otherX - x;
        float dy = otherY - y;
        return (float) Math.sqrt(dx * dx + dy * dy);
    }
}
