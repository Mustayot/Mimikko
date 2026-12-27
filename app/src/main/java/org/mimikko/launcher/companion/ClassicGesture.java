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
        private final String frozenAction;

        Hit(ClassicPerformer.Presentation presentation, BooleanSupplier window, int kind,
                float x, float y, String frozenAction) {
            this.presentation = presentation;
            this.window = window;
            this.kind = kind;
            this.x = x;
            this.y = y;
            this.frozenAction = frozenAction;
        }

        boolean live(ClassicPerformer.Presentation current) {
            return presentation == current && window.getAsBoolean();
        }

        String action(ClassicPerformer.Presentation current) {
            if (!live(current)) return null;
            if (kind == ClassicHitAreas.FLICK) return frozenAction;
            String action = current.actionAt(kind, x, y);
            // An explicit accessible face activation cannot turn into another
            // tap type if the renderer moves between sampling and dispatch.
            return frozenAction == null || frozenAction.equals(action) ? action : null;
        }
    }

    private final ClassicPerformer.Presentation source;
    private final BooleanSupplier window;
    private final float downX, downY, slop;
    private final boolean reactions, holdRegion;
    private float lastX, lastY;
    private boolean tapCandidate = true;
    private boolean crossedFlick;
    private String flickAction;
    private boolean ended;

    private ClassicGesture(ClassicPerformer.Presentation source, float x, float y, float slop,
            boolean reactions) {
        this.source = source;
        window = source.lease();
        downX = lastX = x;
        downY = lastY = y;
        this.slop = slop;
        // Only launcher editing keeps the down-hit filter. Animated touch areas are tested later.
        this.reactions = reactions;
        holdRegion = reactions && source.acceptsTap(x, y);
    }

    static ClassicGesture begin(ClassicPerformer.Presentation source, float x, float y, float slop) {
        return begin(source, x, y, slop, true);
    }

    static ClassicGesture begin(ClassicPerformer.Presentation source, float x, float y, float slop,
            boolean reactions) {
        if (source == null || !source.canTrack(x, y) || !Float.isFinite(slop) || slop < 0) return null;
        return new ClassicGesture(source, x, y, slop, reactions);
    }

    void move(float currentX, float currentY) {
        if (ended) return;
        float dx = currentX - downX;
        float dy = currentY - downY;
        float distance = (float) Math.sqrt(dx * dx + dy * dy);
        if (!Float.isFinite(distance) || !window.getAsBoolean()) {
            cancel();
            return;
        }
        lastX = currentX;
        lastY = currentY;
        // Never arm a flick or tap after a tracking-only DOWN, even if enabled before UP.
        if (!reactions) return;
        if (distance > slop) tapCandidate = false;
        if (!crossedFlick && distance > L3_FLICK_PIXELS) {
            // L3 tests the current pose at this single crossing even when the outcome is a miss.
            crossedFlick = true;
            tapCandidate = false;
            flickAction = source.actionAt(ClassicHitAreas.FLICK, downX, downY);
        }
    }

    boolean canTrackPose(ClassicPerformer.Presentation current) {
        return !ended && source == current && window.getAsBoolean();
    }

    // L3 TouchManager.z/A store (x, -y) for Live2dView.aT/aU. Keep the
    // accepted screen point unchanged for tap, flick and hold geometry.
    float gazeX() { return lastX; }
    float gazeY() { return -lastY; }

    boolean mayHold() { return !ended && holdRegion && tapCandidate && window.getAsBoolean(); }

    // A foreground page has no Workspace gesture arbiter. Consume its frozen crossing
    // once without ending pose tracking; Home leaves the ticket untouched until UP.
    Hit takeFlick(ClassicPerformer.Presentation current) {
        if (ended || !crossedFlick || flickAction == null || !canTrackPose(current)) return null;
        Hit hit = new Hit(source, window, ClassicHitAreas.FLICK, downX, downY, flickAction);
        flickAction = null;
        return hit;
    }

    void cancel() { ended = true; }

    Hit up(ClassicPerformer.Presentation current) {
        return up(current, false);
    }

    Hit up(ClassicPerformer.Presentation current, boolean detectorOwnsTapSlop) {
        if (ended) return null;
        ended = true;
        if (!reactions || source != current || !window.getAsBoolean()) return null;
        // Home defers dispatch so the pager can still cancel. A page already took its hit.
        if (crossedFlick) {
            return flickAction == null ? null
                    : new Hit(source, window, ClassicHitAreas.FLICK, downX, downY, flickAction);
        }
        // This is only a pending sample. The direct L3 page trusts GestureDetector's
        // own slop/confirmation; Home retains its separate Workspace tap filter.
        return tapCandidate || detectorOwnsTapSlop
                ? new Hit(source, window, ClassicHitAreas.TAP, lastX, lastY, null) : null;
    }
}
