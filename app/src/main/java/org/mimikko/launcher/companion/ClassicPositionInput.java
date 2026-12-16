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
    private volatile ClassicGaze.View frame;
    private ClassicPosition drag;
    private int a, b;
    private BooleanSupplier window;
    private boolean active;

    ClassicPositionInput(SharedPreferences prefs, ClassicGaze.View original) {
        this.prefs = prefs;
        this.original = original;
        saved = frame = original;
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
        frame = saved;
    }

    ClassicGaze.View frame() { return frame; }
    boolean moving() { return drag != null; }

    @Override public void onSharedPreferenceChanged(SharedPreferences source, String key) {
        if (!active || prefs != source) return;
        if (key == null || CompanionDisplayControls.PLACED.equals(key)
                || SCALE.equals(key) || X.equals(key) || Y.equals(key)) restore();
        else if (CompanionDisplayControls.LOCK.equals(key)) cancel();
    }

    private void restore() {
        saved = original;
        try {
            if (prefs.getBoolean(CompanionDisplayControls.PLACED, false)) {
                float scale = prefs.getFloat(SCALE, Float.NaN);
                ClassicGaze.View candidate = new ClassicGaze.View(scale, scale,
                        prefs.getFloat(X, Float.NaN), prefs.getFloat(Y, Float.NaN));
                if (ClassicPosition.movable(candidate)) saved = candidate;
            }
        } catch (ClassCastException | IllegalArgumentException invalid) {
            // A partial or malformed local adjustment is not a replacement for a reviewed view.
        }
        cancel();
    }

    boolean begin(MotionEvent event, int first, int width, int height, BooleanSupplier lease) {
        cancel();
        if (!active || !lease.getAsBoolean() || prefs.getBoolean(CompanionDisplayControls.LOCK, false)
                || event.getActionMasked() != MotionEvent.ACTION_POINTER_DOWN
                || !pair(event) || width <= 0 || height <= 0) return false;
        int index = event.getActionIndex();
        if (index > 1 || index < 0 || event.getPointerId(1 - index) != first) return false;
        a = first;
        b = event.getPointerId(index);
        window = lease;
        drag = new ClassicPosition(saved, width, height);
        return true;
    }

    private static boolean pair(MotionEvent event) {
        return event.getPointerCount() == 2 && event.getPointerId(0) != event.getPointerId(1)
                && event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER
                && event.getToolType(1) == MotionEvent.TOOL_TYPE_FINGER;
    }

    void sample(MotionEvent event) {
        if (drag == null) return;
        if (!window.getAsBoolean() || !pair(event) || prefs.getBoolean(CompanionDisplayControls.LOCK, false)) {
            cancel();
            return;
        }
        int i = event.getPointerId(0) == a ? 0 : 1;
        int j = 1 - i;
        if (event.getPointerId(i) != a || event.getPointerId(j) != b) {
            cancel();
            return;
        }
        if (event.getActionMasked() == MotionEvent.ACTION_MOVE) {
            ClassicGaze.View next = drag.move(event.getX(i), event.getY(i), event.getX(j), event.getY(j));
            if (next == null) cancel();
            else frame = next;
            return;
        }
        if (event.getActionMasked() == MotionEvent.ACTION_POINTER_UP && frame != saved) {
            saved = frame;
            prefs.edit().putFloat(SCALE, saved.scaleX).putFloat(X, saved.offsetX)
                    .putFloat(Y, saved.offsetY).putBoolean(CompanionDisplayControls.PLACED, true).apply();
        }
        cancel();
    }
}
