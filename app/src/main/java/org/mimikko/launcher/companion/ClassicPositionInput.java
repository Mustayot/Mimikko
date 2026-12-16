package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.view.MotionEvent;

import java.util.function.BooleanSupplier;

/** The qualified Home viewport only. No model, media or apparel selection is changed. */
final class ClassicPositionInput implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static final String SCALE = "classic_home_scale";
    private static final String X = "classic_home_x";
    private static final String Y = "classic_home_y";
    private final SharedPreferences prefs;
    private final ClassicGaze.View original;
    private ClassicGaze.View saved;

    // Publish the midpoint and its adjusted view in one GL read. Never apply a
    // point from this MOVE to a view from a different MOVE.
    static final class LookPoint {
        final float x, y;

        LookPoint(float x, float y) { this.x = x; this.y = y; }
    }

    static final class Pose {
        final ClassicGaze.View view;
        final LookPoint point;

        Pose(ClassicGaze.View view, LookPoint point) { this.view = view; this.point = point; }
    }

    private volatile Pose pose;
    private ClassicPosition drag;
    private int a, b;
    private int width, height;
    private boolean survivorMoved;
    private BooleanSupplier window;
    private boolean active;

    ClassicPositionInput(SharedPreferences prefs, ClassicGaze.View original) {
        this.prefs = prefs;
        this.original = original;
        saved = original;
        pose = new Pose(saved, null);
    }

    void start() {
        if (active) return;
        active = true;
        prefs.registerOnSharedPreferenceChangeListener(this);
        restore();
    }

    void stop() {
        active = false;
        cancel();
        prefs.unregisterOnSharedPreferenceChangeListener(this);
    }

    void cancel() {
        window = null;
        drag = null;
        survivorMoved = false;
        pose = new Pose(saved, null);
    }

    Pose pose() { return pose; }
    ClassicGaze.View frame() { return pose.view; }
    boolean ownsStream() { return window != null; }
    boolean moving() { return drag != null; }

    @Override public void onSharedPreferenceChanged(SharedPreferences source, String key) {
        if (!active || prefs != source) return;
        if (key == null || CompanionDisplayControls.PLACED.equals(key)
                || SCALE.equals(key) || X.equals(key) || Y.equals(key)) restore();
        else if (CompanionDisplayControls.LOCK.equals(key)) cancel();
    }

    private void restore() {
        ClassicGaze.View restored = original;
        try {
            if (prefs.getBoolean(CompanionDisplayControls.PLACED, false)) {
                float scale = prefs.getFloat(SCALE, Float.NaN);
                ClassicGaze.View candidate = new ClassicGaze.View(scale, scale,
                        prefs.getFloat(X, Float.NaN), prefs.getFloat(Y, Float.NaN));
                if (ClassicPosition.movable(candidate)) restored = candidate;
            }
        } catch (ClassCastException | IllegalArgumentException invalid) {
            // A partial or malformed local adjustment is not a replacement for a reviewed view.
        }
        // Our own apply can notify inline. A matching readback must not center
        // the gaze while the other finger is still down.
        if (ownsStream() && !moving() && restored != original && restored.scaleX == saved.scaleX
                && restored.offsetX == saved.offsetX && restored.offsetY == saved.offsetY) return;
        saved = restored;
        cancel();
    }

    boolean begin(MotionEvent event, int first, int width, int height, BooleanSupplier lease,
            LookPoint previous) {
        cancel();
        if (!active || !lease.getAsBoolean() || prefs.getBoolean(CompanionDisplayControls.LOCK, false)
                || (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0
                || width <= 0 || height <= 0) return false;
        this.width = width;
        this.height = height;
        a = first;
        if (!startPair(event)) return false;
        window = lease;
        pose = new Pose(saved, previous);
        return true;
    }

    private boolean startPair(MotionEvent event) {
        if (event.getActionMasked() != MotionEvent.ACTION_POINTER_DOWN || !pair(event)) return false;
        int index = event.getActionIndex();
        if (index > 1 || index < 0 || event.getPointerId(1 - index) != a) return false;
        b = event.getPointerId(index);
        survivorMoved = false;
        drag = new ClassicPosition(saved, width, height);
        return true;
    }

    private static boolean pair(MotionEvent event) {
        return event.getPointerCount() == 2 && event.getPointerId(0) != event.getPointerId(1)
                && event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER
                && event.getToolType(1) == MotionEvent.TOOL_TYPE_FINGER;
    }

    void sample(MotionEvent event) {
        if (window == null) return;
        int action = event.getActionMasked();
        if (!window.getAsBoolean() || prefs.getBoolean(CompanionDisplayControls.LOCK, false)
                || (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0) {
            // Palm rejection can arrive as a canceled POINTER_UP, not ACTION_CANCEL.
            cancel();
            return;
        }
        if (drag == null) {
            // L3 TouchManager.A resets distance on a one-finger MOVE. Only after
            // that sample may a fresh pair seed a new separation without jumping.
            // The original window, remaining ID and gesture epoch never change.
            if (action == MotionEvent.ACTION_MOVE && event.getPointerCount() == 1
                    && event.getPointerId(0) == a && event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER
                    && Float.isFinite(event.getX(0)) && Float.isFinite(event.getY(0))) {
                pose = new Pose(saved, new LookPoint(event.getX(0), -event.getY(0)));
                survivorMoved = true;
            } else if (!survivorMoved || !startPair(event)) {
                cancel();
            }
            return;
        }
        if (!pair(event)) {
            cancel();
            return;
        }
        int i = event.getPointerId(0) == a ? 0 : 1;
        int j = 1 - i;
        if (event.getPointerId(i) != a || event.getPointerId(j) != b) {
            cancel();
            return;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            float x = event.getX(i), y = event.getY(i), x2 = event.getX(j), y2 = event.getY(j);
            ClassicGaze.View next = drag.move(x, y, x2, y2);
            if (next == null) cancel();
            else pose = new Pose(next, new LookPoint(x * .5f + x2 * .5f, -y * .5f - y2 * .5f));
            return;
        }
        int lifted = event.getActionIndex();
        if (action != MotionEvent.ACTION_POINTER_UP || lifted < 0 || lifted > 1) {
            cancel();
            return;
        }
        // L3 saves placement here, but only the final UP or a revoke ends the look.
        drag = null;
        a = event.getPointerId(1 - lifted);
        if (pose.view != saved) {
            saved = pose.view;
            prefs.edit().putFloat(SCALE, saved.scaleX).putFloat(X, saved.offsetX)
                    .putFloat(Y, saved.offsetY).putBoolean(CompanionDisplayControls.PLACED, true).apply();
        }
    }
}
