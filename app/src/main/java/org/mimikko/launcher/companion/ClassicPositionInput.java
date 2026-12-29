package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.view.MotionEvent;

import java.util.function.BooleanSupplier;

/** Qualified viewport placement only. No model, media or apparel selection is changed. */
final class ClassicPositionInput implements SharedPreferences.OnSharedPreferenceChangeListener {
    private final String scaleKey, xKey, yKey, placedKey;
    private final SharedPreferences prefs;
    private final boolean foreground;
    private final ClassicGaze.View original, originalReset;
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
    private boolean paired, trackingOnly;
    private int a, b, aTool, bTool;
    private int spareStylus = -1;
    private int width, height;
    // The donor's touch manager retains both last two-finger samples until a solo MOVE.
    private ClassicPosition liftedPair;
    private BooleanSupplier window;
    private boolean active;

    static ClassicPositionInput home(SharedPreferences prefs, ClassicGaze.View original, String role) {
        return home(prefs, original, role, null);
    }

    static ClassicPositionInput home(SharedPreferences prefs, ClassicGaze.View original,
            String role, ClassicGaze.View originalReset) {
        String prefix = ClassicAppearance.homePositionPrefix(role);
        return new ClassicPositionInput(prefs, original, prefix, originalReset, false);
    }

    static ClassicPositionInput foreground(SharedPreferences prefs, ClassicGaze.View original, String role) {
        // ServantProvider stores ViewMatrix1 on the selected ServantEntity, not on a skin
        // or on the Home view. This separate local prefix preserves that ownership.
        String prefix = "classic_foreground:" + ClassicAppearance.checkedId(role) + ":";
        return new ClassicPositionInput(prefs, original, prefix, null, true);
    }

    private ClassicPositionInput(SharedPreferences prefs, ClassicGaze.View original,
            String prefix, ClassicGaze.View originalReset, boolean foreground) {
        this.prefs = prefs;
        this.foreground = foreground;
        this.original = original;
        this.originalReset = ClassicPosition.movable(originalReset) ? originalReset : null;
        placedKey = prefix + "placed";
        scaleKey = prefix + "scale";
        xKey = prefix + "x";
        yKey = prefix + "y";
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
        paired = false;
        trackingOnly = false;
        spareStylus = -1;
        liftedPair = null;
        pose = new Pose(saved, null);
    }

    Pose pose() { return pose; }
    ClassicGaze.View frame() { return pose.view; }
    boolean ownsStream() { return window != null; }
    boolean moving() { return drag != null; }
    boolean available() { return active && !prefs.getBoolean(CompanionDisplayControls.LOCK, false); }

    @Override public void onSharedPreferenceChanged(SharedPreferences source, String key) {
        if (!active || prefs != source) return;
        if (key == null || placedKey.equals(key)
                || scaleKey.equals(key) || xKey.equals(key) || yKey.equals(key)) restore();
        else if (CompanionDisplayControls.LOCK.equals(key)) cancel();
    }

    private void restore() {
        ClassicGaze.View restored = original;
        try {
            if (prefs.getBoolean(placedKey, false)) {
                float scale = prefs.getFloat(scaleKey, Float.NaN);
                ClassicGaze.View candidate = new ClassicGaze.View(scale, scale,
                        prefs.getFloat(xKey, Float.NaN), prefs.getFloat(yKey, Float.NaN));
                if (ClassicPosition.movable(candidate)) restored = candidate;
            } else if (originalReset != null && !prefs.getBoolean(placedKey, true)) {
                // A saved false means explicit Reset, not an unset slot. Only
                // qualified Home placement interprets that choice as the authored pose.
                restored = originalReset;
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

    Runnable resetAction(ClassicGaze.View resetView) {
        if (!ClassicPosition.movable(resetView)) return null;
        SharedPreferences settings = prefs;
        String marker = placedKey, scale = scaleKey, x = xKey, y = yKey;
        // Capture only the exact role's preferences, not a retired gesture or GL surface.
        return () -> {
            try {
                if (settings.getBoolean(marker, false) && settings.getFloat(scale, Float.NaN) == resetView.scaleX
                        && settings.getFloat(x, Float.NaN) == resetView.offsetX
                        && settings.getFloat(y, Float.NaN) == resetView.offsetY) return;
            } catch (ClassCastException invalid) {
                // An explicit reset can replace a broken record in this exact role slot.
            }
            settings.edit().putFloat(scale, resetView.scaleX).putFloat(x, resetView.offsetX)
                    .putFloat(y, resetView.offsetY).putBoolean(marker, true).apply();
        };
    }

    boolean begin(MotionEvent event, int first, int width, int height, BooleanSupplier lease,
            LookPoint previous) {
        return begin(event, first, width, height, lease, previous, false, MotionEvent.TOOL_TYPE_FINGER);
    }

    boolean begin(MotionEvent event, int first, int width, int height, BooleanSupplier lease,
            LookPoint previous, boolean keepLockedTracking, int firstTool) {
        cancel();
        if (!active || !lease.getAsBoolean() || (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0
                || width <= 0 || height <= 0) return false;
        boolean locked = prefs.getBoolean(CompanionDisplayControls.LOCK, false);
        if (locked && !keepLockedTracking) return false;
        // The direct view's position lock prevents placement, not the next solo gaze/flick.
        trackingOnly = locked;
        this.width = width;
        this.height = height;
        a = first;
        aTool = foreground ? firstTool : MotionEvent.TOOL_TYPE_FINGER;
        if (!startPair(event)) {
            cancel();
            return false;
        }
        window = lease;
        pose = new Pose(saved, previous);
        return true;
    }

    private boolean startPair(MotionEvent event) {
        if (event.getActionMasked() != MotionEvent.ACTION_POINTER_DOWN
                || event.getPointerCount() != 2) return false;
        int index = event.getActionIndex();
        if (index > 1 || index < 0 || !ownsContact(event, 1 - index, a, aTool)
                || event.getPointerId(index) == a) return false;
        int tool = event.getToolType(index);
        if (!placementTools(aTool, tool)) return false;
        b = event.getPointerId(index);
        bTool = tool;
        paired = true;
        if (!trackingOnly) {
            drag = liftedPair != null ? liftedPair : new ClassicPosition(saved, width, height);
        }
        liftedPair = null;
        return true;
    }

    private boolean placementTools(int first, int second) {
        int finger = MotionEvent.TOOL_TYPE_FINGER, stylus = MotionEvent.TOOL_TYPE_STYLUS;
        // Direct Live2dView accepts a stylus with a finger; Home still uses its Workspace pair.
        return (first == finger && second == finger)
                || (foreground && ((first == stylus && second == finger)
                        || (first == finger && second == stylus)));
    }

    private static boolean ownsContact(MotionEvent event, int index, int id, int tool) {
        return event.getPointerId(index) == id && event.getToolType(index) == tool;
    }

    // L3 ignores placement MOVE and save while more than two contacts are down.
    // Keep the last valid pose only while neither of our two contacts is replaced.
    private boolean keepsPairWithExtraContacts(MotionEvent event, int action) {
        int count = event.getPointerCount();
        if (count <= 2) return false;
        int changed = -1;
        if (action == MotionEvent.ACTION_POINTER_DOWN || action == MotionEvent.ACTION_POINTER_UP) {
            changed = event.getActionIndex();
            if (changed < 0 || changed >= count) return false;
        } else if (action != MotionEvent.ACTION_MOVE) {
            return false;
        }
        int finger = MotionEvent.TOOL_TYPE_FINGER, stylus = MotionEvent.TOOL_TYPE_STYLUS;
        int pen = spareStylus;
        boolean first = false, second = false, sawPen = false, penLifted = false;
        for (int i = 0; i < count; i++) {
            int id = event.getPointerId(i), tool = event.getToolType(i);
            if (id == a) {
                if (first || i == changed || tool != aTool) return false;
                first = true;
            } else if (id == b) {
                if (second || i == changed || tool != bTool) return false;
                second = true;
            } else if (id == pen && pen >= 0) {
                if (sawPen || tool != stylus || (i == changed && action != MotionEvent.ACTION_POINTER_UP)) {
                    return false;
                }
                sawPen = true;
                penLifted = i == changed;
            } else if (tool != finger) {
                // A pen explicitly placed beside two owned fingers is ignored. It cannot
                // enter the pair or take over an existing extra finger on a MOVE.
                if (pen >= 0 || tool != stylus || aTool != finger || bTool != finger
                        || action != MotionEvent.ACTION_POINTER_DOWN || i != changed || id < 0) {
                    return false;
                }
                pen = id;
                sawPen = true;
            }
        }
        if (!first || !second || (pen >= 0 && !sawPen)) return false;
        spareStylus = penLifted ? -1 : pen;
        return true;
    }

    void sample(MotionEvent event) {
        if (window == null) return;
        int action = event.getActionMasked();
        if (!window.getAsBoolean() || prefs.getBoolean(CompanionDisplayControls.LOCK, false) != trackingOnly
                || (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0) {
            // Palm rejection can arrive as a canceled POINTER_UP, not ACTION_CANCEL.
            cancel();
            return;
        }
        if (!paired) {
            // L3 TouchManager.A resets separation on a one-finger MOVE, not on lift.
            // A regrip without that MOVE continues the previous two-finger samples.
            if (action == MotionEvent.ACTION_MOVE && event.getPointerCount() == 1
                    && ownsContact(event, 0, a, aTool)
                    && Float.isFinite(event.getX(0)) && Float.isFinite(event.getY(0))) {
                pose = new Pose(saved, new LookPoint(event.getX(0), -event.getY(0)));
                liftedPair = null;
            } else if (!startPair(event)) {
                cancel();
            }
            return;
        }
        if (event.getPointerCount() != 2) {
            if (!foreground || !keepsPairWithExtraContacts(event, action)) cancel();
            return;
        }
        if (spareStylus >= 0) {
            cancel(); // The explicitly tracked spare did not produce its own lift.
            return;
        }
        int i = event.getPointerId(0) == a ? 0 : 1;
        int j = 1 - i;
        if (!ownsContact(event, i, a, aTool) || !ownsContact(event, j, b, bTool)) {
            cancel();
            return;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            if (trackingOnly) return; // Keep the last solo gaze; no paired pose or matrix changes.
            // IDs establish ownership. L3 Live2dView.h feeds the current event's
            // indexed coordinates to TouchManager, which compares by slot.
            float x = event.getX(0), y = event.getY(0), x2 = event.getX(1), y2 = event.getY(1);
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
        liftedPair = drag;
        drag = null;
        paired = false;
        a = event.getPointerId(1 - lifted);
        aTool = event.getToolType(1 - lifted);
        if (!trackingOnly && pose.view != saved) {
            saved = pose.view;
            prefs.edit().putFloat(scaleKey, saved.scaleX).putFloat(xKey, saved.offsetX)
                    .putFloat(yKey, saved.offsetY).putBoolean(placedKey, true).apply();
        }
    }
}
