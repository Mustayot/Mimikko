#!/bin/sh
# Host-only contract probe. It exercises the production M123 binder, not Android's UI.
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$here/../.." && pwd)
out=$(mktemp -d)
trap 'rm -rf -- "$out"' EXIT HUP INT TERM
cat > "$out/SharedPreferences.java" <<'JAVA'
package android.content;
public interface SharedPreferences {
    boolean getBoolean(String key, boolean fallback);
    float getFloat(String key, float fallback);
    Editor edit();
    void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener);
    void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener);
    interface Editor {
        Editor putBoolean(String key, boolean value);
        Editor putFloat(String key, float value);
        void apply();
    }
    interface OnSharedPreferenceChangeListener {
        void onSharedPreferenceChanged(SharedPreferences settings, String key);
    }
}
JAVA
cat > "$out/CompoundButton.java" <<'JAVA'
package android.widget;
public class CompoundButton {
    public interface Listener { void changed(CompoundButton button, boolean checked); }
    private boolean checked, broadcasting;
    private Listener listener;
    public boolean isChecked() { return checked; }
    public boolean isEnabled() { return true; }
    public void setChecked(boolean value) {
        if (checked == value) return;
        checked = value;
        if (broadcasting || listener == null) return;
        broadcasting = true;
        try { listener.changed(this, checked); }
        finally { broadcasting = false; }
    }
    public void setOnCheckedChangeListener(Listener handler) { listener = handler; }
}
JAVA
cat > "$out/CheckBox.java" <<'JAVA'
package android.widget;
public final class CheckBox extends CompoundButton {
    public void click() { setChecked(!isChecked()); }
}
JAVA
cat > "$out/MotionEvent.java" <<'JAVA'
package android.view;
public final class MotionEvent {
    public static final int ACTION_UP = 1, ACTION_MOVE = 2, ACTION_CANCEL = 3, ACTION_POINTER_DOWN = 5,
            ACTION_POINTER_UP = 6, TOOL_TYPE_FINGER = 1, TOOL_TYPE_STYLUS = 2, FLAG_CANCELED = 32;
    private final int action, index, flags;
    private final boolean reverse;
    private final float x;

    public MotionEvent(int action, int index, int flags, boolean reverse, float x) {
        this.action = action; this.index = index; this.flags = flags; this.reverse = reverse; this.x = x;
    }
    public int getFlags() { return flags; }
    public int getActionMasked() { return action; }
    public int getActionIndex() { return index; }
    private boolean solo;
    private float span = 20;
    public MotionEvent span(float px) { span = px; return this; }
    public MotionEvent solo() { solo = true; return this; }
    public int getPointerCount() { return solo || action == ACTION_UP ? 1 : 2; }
    private int[] ids;
    private float[] samples;
    public MotionEvent slots(int firstId, float firstX, int secondId, float secondX) {
        ids = new int[]{firstId, secondId}; samples = new float[]{firstX, secondX}; return this;
    }
    public int getPointerId(int i) { return ids != null ? ids[i] : (i == 0) != reverse ? 8 : 12; }
    public int getToolType(int i) { return TOOL_TYPE_FINGER; }
    public float getX(int i) { return samples != null ? samples[i] : getPointerId(i) == 8 ? x : x + span; }
    public float getY(int i) { return 35; }
}
JAVA
cat > "$out/Probe.java" <<'JAVA'
package org.mimikko.launcher.companion;
import android.content.SharedPreferences;
import android.widget.CheckBox;
import android.view.MotionEvent;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

public final class Probe {
    private static final class Store implements SharedPreferences {
        final Map<String, String> data = new HashMap<>();
        final List<OnSharedPreferenceChangeListener> listeners = new ArrayList<>();
        private final Path record;
        int writes;

        Store() { record = null; }
        Store(Path record) throws IOException {
            this.record = record;
            if (!Files.exists(record)) return;
            Properties saved = new Properties();
            try (InputStream input = Files.newInputStream(record)) { saved.load(input); }
            for (String key : saved.stringPropertyNames()) data.put(key, saved.getProperty(key));
        }

        private void persist() {
            if (record == null) return;
            Properties saved = new Properties();
            saved.putAll(data);
            try (OutputStream output = Files.newOutputStream(record)) {
                saved.store(output, "host-only SharedPreferences fixture");
            } catch (IOException error) {
                throw new AssertionError(error);
            }
        }

        @Override public boolean getBoolean(String key, boolean fallback) {
            return data.containsKey(key) ? Boolean.parseBoolean(data.get(key)) : fallback;
        }
        @Override public float getFloat(String key, float fallback) {
            return data.containsKey(key) ? Float.parseFloat(data.get(key)) : fallback;
        }
        @Override public Editor edit() {
            return new Editor() {
                private final Map<String, String> pending = new HashMap<>();
                @Override public Editor putBoolean(String name, boolean v) {
                    pending.put(name, Boolean.toString(v)); return this;
                }
                @Override public Editor putFloat(String name, float v) {
                    pending.put(name, Float.toString(v)); return this;
                }
                @Override public void apply() {
                    data.putAll(pending);
                    writes++;
                    persist();
                    pending.keySet().forEach(Store.this::send);
                }
            };
        }
        void send(String key) {
            for (OnSharedPreferenceChangeListener listener : new ArrayList<>(listeners)) {
                listener.onSharedPreferenceChanged(this, key);
            }
        }
        @Override public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
            listeners.add(l);
        }
        @Override public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
            listeners.remove(l);
        }
    }

    private static void check(boolean condition, String explanation) {
        if (!condition) throw new AssertionError(explanation);
    }

    public static void main(String[] arguments) throws IOException {
        if (arguments.length != 0) {
            Path record = Paths.get(arguments[1]);
            if ("cold-reset".equals(arguments[0])) {
                verifyForegroundReset(new Store(record.resolveSibling("foreground.properties")));
            } else if (arguments[0].startsWith("home-reset")) {
                homeReset(new Store(record.resolveSibling("home-reset.properties")),
                        "home-reset-cold".equals(arguments[0]));
            } else {
                coldJourney(arguments[0], record);
            }
            return;
        }
        Store store = new Store();
        CheckBox homeShow = new CheckBox(), homeTouch = new CheckBox();
        CheckBox dialogShow = new CheckBox(), dialogTouch = new CheckBox();
        List<String> changes = new ArrayList<>();
        boolean[] dialogCurrent = {true};
        CompanionDisplayControls home = new CompanionDisplayControls(store, homeShow, homeTouch,
                () -> true, (show, touch, display, input) ->
                        changes.add(show + ":" + touch + ":" + display + ":" + input));
        CompanionDisplayControls dialog = new CompanionDisplayControls(store, dialogShow, dialogTouch,
                () -> dialogCurrent[0]);
        home.attach();
        home.attach();
        dialog.attach();
        check(homeShow.isChecked() && homeTouch.isChecked() && dialogShow.isChecked()
                && dialogTouch.isChecked() && store.writes == 0 && store.listeners.size() == 2,
                "Both supported settings default on, with no redundant attachment or persistence");
        store.edit().putBoolean("muted", true).apply();
        dialogShow.click();
        dialogTouch.click();
        store.send("key_servant_touchable"); // Duplicate platform notification.
        check(!homeShow.isChecked() && !homeTouch.isChecked() && changes.equals(Arrays.asList(
                "false:true:true:false", "false:false:false:true")),
                "Current M123 dialog updates both Home gates exactly once and still works while muted");
        dialogCurrent[0] = false;
        int writes = store.writes;
        dialogShow.click();
        check(store.writes == writes && !CompanionDisplayControls.showsCharacter(store),
                "Retired dialog cannot write before its detach callback");
        dialog.detach();
        home.detach();
        store.edit().putBoolean("key_servant_enable", true).apply();
        check(!homeShow.isChecked() && changes.size() == 2 && store.listeners.isEmpty(),
                "Detached Home neither redraws from nor acts on the preference callback");
        home.attach();
        check(homeShow.isChecked() && !homeTouch.isChecked() && changes.size() == 3
                        && "true:false:true:false".equals(changes.get(2)),
                "Reopening reapplies the committed display choice, without clearing touch choice");
        homeTouch.click();
        check(CompanionDisplayControls.allowsTouch(store) && changes.size() == 4
                        && "true:true:false:true".equals(changes.get(3)),
                "Re-enabled touch remains independent of mute and updates the one Home owner");
        for (int test = 0; test < 9; test++) followThrough(test);
        for (int flags = 0; flags < 16; flags++) immediateRegrip(flags);
        ordinaryPair(false);
        ordinaryPair(true);
        for (boolean foreground : new boolean[]{true, false}) {
            firstPairBounds(foreground, 240, 3.2f, true);
            firstPairBounds(foreground, 240, -3.2f, true);
            firstPairBounds(foreground, 240, 3.2f, false);
            firstPairBounds(foreground, 240, .5f, true);
            firstPairBounds(foreground, 550, 0, false);
        }
        System.out.println("Home/M128 first paired MOVE: original matrix bounds, preview and retained writes passed");
        System.out.println("M123 placement: 9 follow-through + 16 regrip + 2 ordinary original TouchManager streams passed");
        System.out.println("M123 display/input: 6 focused host control groups passed");
    }

    private static void pair(ClassicPositionInput position, float x, float expectedLookX, boolean[] live) {
        check(position.begin(new MotionEvent(MotionEvent.ACTION_POINTER_DOWN, 1, 0, false, 40),
                8, 100, 100, () -> live[0], null), "pair admitted");
        position.sample(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 0, false, 40));
        position.sample(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 0, false, x));
        ClassicPositionInput.Pose pose = position.pose();
        check(pose.point.x == x + 10 && pose.point.y == -35, "signed pair midpoint");
        ClassicGaze gaze = new ClassicGaze(pose.view);
        gaze.point(pose.point.x, pose.point.y, 100, 100);
        for (int n = 0; n < 60; n++) gaze.update(n * 33);
        check(Math.abs(gaze.x() - expectedLookX) < .001f && Math.abs(gaze.y() - .3f) < .001f,
                "gaze uses post-movement transform");
    }

    private static void followThrough(int test) {
        Store store = new Store();
        ClassicGaze.View base = new ClassicGaze.View(1, 1, 0, 0);
        ClassicPositionInput position = ClassicPositionInput.home(store, base, "role_A");
        position.start();
        boolean[] live = {true};
        pair(position, 45, 0, live);
        boolean keepSecond = test == 1;
        position.sample(new MotionEvent(MotionEvent.ACTION_POINTER_UP, keepSecond ? 0 : 1, 0, false, 45));
        check(store.writes == 1, "first adjustment committed");
        if (test != 2) {
            position.sample(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 0, keepSecond, 46).solo());
            ClassicPositionInput.LookPoint point = position.pose().point;
            check(point != null && point.x == (keepSecond ? 66 : 46) && point.y == -35,
                    "remaining pointer follows actual ID");
        }
        if (test == 3) live[0] = false;
        if (test == 4) store.edit().putBoolean(CompanionDisplayControls.LOCK, true).apply();
        int writes = store.writes;
        position.sample(new MotionEvent(MotionEvent.ACTION_POINTER_DOWN, test == 5 ? 0 : 1,
                test == 6 ? MotionEvent.FLAG_CANCELED : 0, keepSecond, 46));
        boolean accepted = test <= 2 || test >= 7;
        check(position.moving() == accepted, "rejoin admission: " + test);
        position.sample(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 0, false, 49));
        float firstX = test == 2 ? .18f : .10f;
        check(Math.abs(position.frame().offsetX - firstX) < .0001f, "retained or reset separation");
        position.sample(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 0, false, 51));
        if (accepted) check(Math.abs(position.frame().offsetX - (firstX + .04f)) < .0001f, "second preview");
        if (test == 7) live[0] = false;
        position.sample(new MotionEvent(MotionEvent.ACTION_POINTER_UP, 0,
                test == 8 ? MotionEvent.FLAG_CANCELED : 0, true, 51));
        position.sample(new MotionEvent(MotionEvent.ACTION_UP, 0, 0, false, 51));
        check(!position.ownsStream() && position.pose().point == null, "tail ended");
        check(store.writes == writes + (test <= 2 ? 1 : 0), "no spurious follow-through save");
        position.stop();
        position.start();
        check(Math.abs(position.frame().offsetX - (test <= 2 ? firstX + .04f : .10f)) < .0001f,
                "restore last accepted view");
        position.stop();
    }

    private static MotionEvent two(int action, int index, int a, float x, int b, float y) {
        return new MotionEvent(action, index, 0, false, 0).slots(a, x, b, y);
    }

    // The candidate and the original TouchManager see the very same coordinates
    // in the very same event slot ordering. The L3 view ignores POINTER_DOWN and
    // only persists on POINTER_UP; neither event updates the donor's samples.
    private static void compareMove(ClassicPositionInput input, def.TouchManager donor,
            MotionEvent event, String where) {
        ClassicGaze.View before = input.frame();
        donor.h(event.getX(0), event.getY(0), event.getX(1), event.getY(1));
        input.sample(event);
        float scale = before.scaleX * donor.getScale();
        // These small scripted regular moves never reach the view constraints.
        float offset = before.offsetX * donor.getScale() + donor.YT() * .02f;
        float offsetY = before.offsetY * donor.getScale() + donor.YU() * .02f;
        check(input.moving() && Math.abs(input.frame().scaleX - scale) < .0001f
                && Math.abs(input.frame().offsetX - offset) < .0001f
                && Math.abs(input.frame().offsetY - offsetY) < .0001f
                && Math.abs(input.pose().point.x - donor.getX()) < .0001f
                && Math.abs(input.pose().point.y - donor.getY()) < .0001f,
                where + ": donor offsetX " + offset + " vs " + input.frame().offsetX);
    }

    private static void beginCompared(ClassicPositionInput input, def.TouchManager donor) {
        donor.z(40, 35);
        check(input.begin(two(MotionEvent.ACTION_POINTER_DOWN, 1, 8, 40, 12, 60),
                8, 100, 100, () -> true, null), "initial pair admitted");
        compareMove(input, donor, two(MotionEvent.ACTION_MOVE, 0, 8, 40, 12, 60), "initial seed");
    }

    private static void finishCompared(ClassicPositionInput input, Store store,
            MotionEvent lift, int survivorId, int expectedWrites) {
        ClassicGaze.View finalView = input.frame();
        input.sample(lift);
        check(input.ownsStream() && !input.moving() && input.pose().point != null, "normal lift keeps gaze");
        check(store.writes == expectedWrites, "unexpected placement commit");
        input.sample(two(MotionEvent.ACTION_UP, 0, survivorId, 0, -1, 0).solo());
        check(!input.ownsStream() && input.pose().point == null && input.frame() == finalView,
                "terminal UP did not clear gesture and retain placement");
        input.sample(lift);
        check(store.writes == expectedWrites, "retired pair saved again");
        input.stop();
        check(store.listeners.isEmpty(), "listener survived retirement");
    }

    private static void immediateRegrip(int flags) {
        boolean solo = (flags & 1) != 0, keepSecond = (flags & 2) != 0, newFirst = (flags & 4) != 0;
        boolean reversedMove = (flags & 8) != 0;
        Store store = new Store();
        ClassicPositionInput input = ClassicPositionInput.home(store,
                new ClassicGaze.View(1, 1, 0, 0), "role_A");
        input.start();
        def.TouchManager donor = new def.TouchManager();
        beginCompared(input, donor);
        compareMove(input, donor, two(MotionEvent.ACTION_MOVE, 0, 8, 45, 12, 65), "pre-lift translation");
        int keep = keepSecond ? 12 : 8;
        float survivorX = keepSecond ? 67 : 47;
        input.sample(two(MotionEvent.ACTION_POINTER_UP, keepSecond ? 0 : 1, 8, 45, 12, 65));
        if (solo) {
            input.sample(two(MotionEvent.ACTION_MOVE, 0, keep, survivorX, -1, 0).solo());
            donor.A(survivorX, 35);
            check(input.pose().point.x == donor.getX() && input.pose().point.y == donor.getY(),
                    "survivor gaze did not match donor");
        }
        int a = newFirst ? 19 : keep, b = newFirst ? keep : 19;
        float x = newFirst ? survivorX + 30 : survivorX, y = newFirst ? survivorX : survivorX + 30;
        input.sample(two(MotionEvent.ACTION_POINTER_DOWN, newFirst ? 0 : 1, a, x, b, y));
        check(input.moving() && store.writes == 1, "ordinary regrip did not preserve ownership");
        MotionEvent move = reversedMove ? two(MotionEvent.ACTION_MOVE, 0, b, y, a, x)
                : two(MotionEvent.ACTION_MOVE, 0, a, x, b, y);
        compareMove(input, donor, move, "first regrip MOVE " + flags);
        // Check one further MOVE in the first MOVE's order. A wrong retained
        // slot history can't accidentally pass just because the first pan was zero.
        compareMove(input, donor, reversedMove ? two(MotionEvent.ACTION_MOVE, 0, b, y + 2, a, x + 2)
                : two(MotionEvent.ACTION_MOVE, 0, a, x + 2, b, y + 2), "continued regrip " + flags);
        finishCompared(input, store, two(MotionEvent.ACTION_POINTER_UP, 1, a, x + 2, b, y + 2), a, 2);
    }

    private static void ordinaryPair(boolean reverse) {
        Store store = new Store();
        ClassicPositionInput input = ClassicPositionInput.home(store,
                new ClassicGaze.View(1, 1, 0, 0), "role_A");
        input.start();
        def.TouchManager donor = new def.TouchManager();
        beginCompared(input, donor);
        MotionEvent move = reverse ? two(MotionEvent.ACTION_MOVE, 0, 12, 66, 8, 44)
                : two(MotionEvent.ACTION_MOVE, 0, 8, 44, 12, 66);
        compareMove(input, donor, move, "ordinary pair " + reverse);
        finishCompared(input, store, two(MotionEvent.ACTION_POINTER_UP, 1, 8, 44, 12, 66), 8, 1);
    }

    private static void firstPairBounds(boolean foreground, int height, float priorY, boolean save) {
        Store store = new Store();
        ClassicGaze.View before = new ClassicGaze.View(.6f, .6f, 0, priorY);
        ClassicPositionInput position = foreground ? ClassicPositionInput.foreground(store, before, "role_A")
                : ClassicPositionInput.home(store, before, "role_A");
        position.start();

        def.TouchManager donor = new def.TouchManager();
        com.mimikko.live2d.framework.n matrix = new com.mimikko.live2d.framework.n();
        matrix.setMinScale(.6f);
        matrix.aR(2.2f);
        float ratio = height / 100f;
        matrix.e(-1, 1, -ratio, ratio);
        matrix.f(-8, 8, -8, 8);
        matrix.scale(before.scaleX, before.scaleY);
        matrix.translate(before.offsetX, before.offsetY);
        donor.z(40, 35);

        check(position.begin(two(MotionEvent.ACTION_POINTER_DOWN, 1, 8, 40, 12, 60),
                8, 100, height, () -> true, null), "pair not admitted");
        check(position.frame() == before && store.writes == 0, "pointer down moved or wrote the role");

        // Live2dView.h always applies adjustScale then adjustTranslate. On the
        // first sampled pair TouchManager supplies exactly 1 and zero deltas.
        donor.h(40, 35, 60, 35);
        check(donor.getScale() == 1 && donor.YT() == 0 && donor.YU() == 0, "not a neutral first sample");
        matrix.j(0, 0, donor.getScale());
        matrix.x(donor.YT() * .02f, donor.YU() * .02f);
        position.sample(two(MotionEvent.ACTION_MOVE, 0, 8, 40, 12, 60));
        ClassicGaze.View shown = position.frame();
        float expected = matrix.getArray()[13];
        System.out.println((foreground ? "M128" : "Home") + " first paired MOVE h=" + height + " y=" + priorY
                + " donor=" + expected + " maintained=" + shown.offsetY);
        check(Math.abs(shown.offsetY - expected) < .00001f && shown.offsetX == matrix.getArray()[12]
                && shown.scaleX == matrix.getScaleX() && store.writes == 0
                && position.pose().point.x == donor.getX() && position.pose().point.y == donor.getY(),
                "first paired MOVE deferred the original edge bound");

        MotionEvent exit = two(save ? MotionEvent.ACTION_POINTER_UP : MotionEvent.ACTION_CANCEL,
                1, 8, 40, 12, 60);
        position.sample(exit);
        check(store.writes == (save && shown != before ? 1 : 0), "preview wrote outside the accepted pointer lift");
        position.stop();
        position.start();
        check(position.frame().offsetY == (save ? shown.offsetY : before.offsetY),
                "saved or canceled position did not reopen correctly");
        position.stop();
    }

    private static void placement(String phase, Store store) {
        ClassicGaze.View start = new ClassicGaze.View(1, 1, 0, 0);
        ClassicPositionInput position = ClassicPositionInput.home(store, start, "role_A");
        position.start();
        boolean[] live = {true};
        if ("toggle-leave".equals(phase)) {
            pair(position, 45, 0, live);
            position.sample(new MotionEvent(MotionEvent.ACTION_POINTER_UP, 0, 1, true, 45));
            check(!position.moving() && position.pose().point != null, "gaze retained on first lift");
            position.sample(new MotionEvent(MotionEvent.ACTION_UP, 0, 0, false, 45));
            check(!position.ownsStream() && position.pose().point == null, "gaze ended on final lift");
            check(store.writes == 1, "one save on an ordinary reordered lift despite unrelated flags");
        } else if ("cold-reopen".equals(phase)) {
            for (int i = 0; i < 6; i++) {
                pair(position, 44, -.1f, live);
                check(Math.abs(position.frame().offsetX - .18f) < .0001f, "preview moved");
                if (i == 5) live[0] = false;
                int flags = i < 4 ? MotionEvent.FLAG_CANCELED | 1 : 0;
                int action = i == 4 ? MotionEvent.ACTION_CANCEL : MotionEvent.ACTION_POINTER_UP;
                position.sample(new MotionEvent(action, i % 2, flags, i >= 2, 44));
                check(store.writes == 0 && !position.ownsStream() && position.pose().point == null
                        && Math.abs(position.frame().offsetX - .10f) < .0001f,
                        "canceled or revoked pair must roll back immediately without saving: " + i);
            }
        }
        check(Math.abs(position.frame().offsetX - .10f) < .0001f, "last intentional position survives");
        // Old builds recorded no role. Preserve the pixels' numbers, never attribute them to B.
        if ("toggle-leave".equals(phase)) store.edit().putBoolean(CompanionDisplayControls.PLACED, true)
                .putFloat("classic_home_scale", 2f).putFloat("classic_home_x", 4f)
                .putFloat("classic_home_y", 1f).apply();
        ClassicPositionInput other = ClassicPositionInput.home(store, start, "role_B");
        other.start();
        if ("toggle-leave".equals(phase)) {
            check(other.frame() == start, "moving role A leaked its Home matrix to role B");
            pair(other, 50, 0, live);
            other.sample(new MotionEvent(MotionEvent.ACTION_POINTER_UP, 1, 0, false, 50));
        }
        check(Math.abs(other.frame().offsetX - .20f) < .0001f, "role B did not restore its own Home pose");
        if ("cold-readback".equals(phase)) {
            CompanionDisplayControls controls = new CompanionDisplayControls(store, new CheckBox(), new CheckBox(), () -> true);
            controls.attach();
            controls.resetPosition("role_A");
            check(position.frame() == start && Math.abs(other.frame().offsetX - .20f) < .0001f,
                    "reset crossed Home role ownership");
            int writes = store.writes;
            controls.resetPosition("role_A");
            check(store.writes == writes, "reset at default persisted twice");
            controls.detach();
        }
        other.stop();
        position.stop();
        check(store.listeners.isEmpty(), "retired position listener");
    }

    private static void zoom(ClassicPositionInput input) {
        check(input.begin(new MotionEvent(MotionEvent.ACTION_POINTER_DOWN, 1, 0, false, 40),
                8, 100, 100, () -> true, null), "expected an eligible foreground pair");
        input.sample(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 0, false, 40));
        input.sample(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 0, false, 45).span(30f));
        // L3 common-delta pan 5 px + width-normalized scale 1.5×(30/20)^.75.
        check(Math.abs(input.frame().scaleX - 2.0331045f) < .001f
                && Math.abs(input.frame().offsetX - .10f) < .001f,
                "expected independent two-finger translation and resize");
    }

    private static void savedForeground(String phase, Store store) {
        ClassicGaze.View fallback = ClassicPagePlacement.firstView();
        ClassicPositionInput a = ClassicPositionInput.foreground(store, fallback, "role_A");
        ClassicPositionInput b = ClassicPositionInput.foreground(store, fallback, "role_B");
        a.start();
        b.start();
        MotionEvent lift = new MotionEvent(MotionEvent.ACTION_POINTER_UP, 1, 0, false, 45).span(30f);
        if ("toggle-leave".equals(phase)) {
            check(a.frame() == fallback && b.frame() == fallback && store.writes == 0, "unowned default");
            store.edit().putBoolean("classic_home:role_A:placed", true)
                    .putFloat("classic_home:role_A:scale", 1.1f).putFloat("classic_home:role_A:x", .25f)
                    .putFloat("classic_home:role_A:y", .15f).apply();
            zoom(a);
            check(store.writes == 1 && b.frame() == fallback, "preview wrote or moved the other role");
            a.sample(lift);
            a.sample(new MotionEvent(MotionEvent.ACTION_UP, 0, 0, false, 45));
            check(store.writes == 2 && b.frame() == fallback, "expected only one role-A placement write");
        } else if ("cold-reopen".equals(phase)) {
            check(Math.abs(a.frame().scaleX - 2.0331045f) < .001f && b.frame() == fallback,
                    "copying into another role or losing committed type-1 pose after cold reopen");
            zoom(b);
            store.edit().putBoolean(CompanionDisplayControls.LOCK, true).apply();
            check(b.frame() == fallback && !b.ownsStream(), "lock did not retire and roll back preview");
            b.sample(lift);
            check(!b.begin(new MotionEvent(MotionEvent.ACTION_POINTER_DOWN, 1, 0, false, 40),
                    8, 100, 100, () -> true, null) && store.writes == 1,
                    "locked gesture incorrectly wrote a placement");
            store.edit().putBoolean(CompanionDisplayControls.LOCK, false).apply();
            zoom(b);
            b.sample(lift);
            check(store.writes == 3 && Math.abs(a.frame().offsetX - .10f) < .001f,
                    "unlocked B write corrupted admitted A");
        } else if ("cold-readback".equals(phase)) {
            check(Math.abs(a.frame().offsetX - .10f) < .001f && Math.abs(b.frame().scaleX - 2.0331045f) < .001f
                    && store.writes == 0, "expected both committed role-specific positions without eager writes");
            Map<String, Object> role = new HashMap<>();
            Map<String, Object> matrix = new HashMap<>();
            List<Number> tr = Arrays.<Number>asList(1.25, 0, 0, 0, 0, 1.25, 0, 0,
                    0, 0, 1, 0, .23, -.34, 0, 1);
            matrix.put("tr", tr);
            role.put("viewMatrix", matrix);
            ClassicGaze.View reset = ClassicPagePlacement.originalResetView(role);
            store.edit().putBoolean(CompanionDisplayControls.LOCK, true).apply();
            a.resetAction(reset).run();
            check(a.frame().scaleX == 1.25f && a.frame().offsetX == .23f && a.frame().offsetY == -.34f
                    && Math.abs(b.frame().scaleX - 2.0331045f) < .001f && store.writes == 2
                    && store.getBoolean(CompanionDisplayControls.LOCK, false),
                    "exact metadata reset failed while locked or changed another setting");
            a.resetAction(reset).run();
            check(store.writes == 2, "identical foreground reset was not idempotent");
            store.edit().putBoolean(CompanionDisplayControls.LOCK, false).apply();
            a.stop();
            ClassicPositionInput reopened = ClassicPositionInput.foreground(store, fallback, "role_A");
            reopened.start();
            check(reopened.frame().offsetX == .23f, "original reset transform did not survive owner replacement");
            reopened.stop();
            tr.set(1, .2);
            check(ClassicPagePlacement.originalResetView(role) == null
                    && a.resetAction(ClassicPagePlacement.originalResetView(role)) == null,
                    "a sheared transform was quietly turned into a default or an eligible store write");
            tr.set(1, 0);
            tr.set(5, 1.4);
            check(ClassicPagePlacement.originalResetView(role) == null, "nonuniform transform was taken");
            check(ClassicPagePlacement.originalResetView(new HashMap<>()).offsetY == fallback.offsetY,
                    "only a missing matrix uses the source fallback");
            ClassicPositionInput c = ClassicPositionInput.foreground(store, fallback, "role_C");
            c.start();
            zoom(c);
            c.sample(new MotionEvent(MotionEvent.ACTION_POINTER_UP, 1, MotionEvent.FLAG_CANCELED, false, 45));
            check(!c.ownsStream() && c.frame() == fallback && store.writes == 3,
                    "Android canceled lift committed a foreground placement");
            zoom(c);
            c.stop();
            c.sample(lift);
            check(c.frame() == fallback && store.writes == 3, "closed visit committed on stale lift");
        }
        ClassicPositionInput home = ClassicPositionInput.home(store, new ClassicGaze.View(1, 1, 0, 0), "role_A");
        home.start();
        check(home.frame().scaleX == 1.1f && home.frame().offsetX == .25f && home.frame().offsetY == .15f,
                "foreground read or modified the existing Home matrix");
        home.stop();
        a.stop();
        b.stop();
        check(store.listeners.isEmpty(), "released type-1 panes retained a preference observer");
        System.out.println("M128 per-role placement " + phase + " passed");
    }

    private static void verifyForegroundReset(Store store) {
        ClassicGaze.View fallback = ClassicPagePlacement.firstView();
        ClassicPositionInput a = ClassicPositionInput.foreground(store, fallback, "role_A");
        ClassicPositionInput b = ClassicPositionInput.foreground(store, fallback, "role_B");
        a.start();
        b.start();
        check(a.frame().scaleX == 1.25f && a.frame().offsetX == .23f && a.frame().offsetY == -.34f
                && Math.abs(b.frame().scaleX - 2.0331045f) < .001f && store.writes == 0,
                "separate process lost the reset or corrupted another role");
        a.stop();
        b.stop();
        System.out.println("M128 original reset cold readback passed");
    }

    private static void homeReset(Store store, boolean cold) {
        ClassicGaze.View first = new ClassicGaze.View(1.5f, 1.5f, 0f, -.75f);
        Map<String, Object> matrix = new HashMap<>();
        matrix.put("tr", Arrays.<Number>asList(1.25f, 0, 0, 0, 0, 1.25f, 0, 0,
                0, 0, 1, 0, .23f, -.34f, 0, 1));
        Map<String, Object> role = new HashMap<>();
        role.put("viewMatrix", matrix);
        ClassicGaze.View original = ClassicPagePlacement.originalResetView(role);
        check(original != null, "fixture did not use a supported authored reset matrix");
        ClassicPositionInput home = ClassicPositionInput.home(store, first, "role_A", original);
        ClassicPositionInput other = ClassicPositionInput.home(store, first, "role_B");
        ClassicPositionInput foreground = ClassicPositionInput.foreground(store, first, "role_A");
        home.start();
        other.start();
        foreground.start();
        if (!cold) {
            check(home.frame() == first && store.writes == 0, "authored reset replaced the untouched first view");
            store.edit().putBoolean(CompanionDisplayControls.LOCK, true)
                    .putBoolean("muted", true)
                    .putBoolean("classic_home:role_B:placed", true)
                    .putFloat("classic_home:role_B:scale", 1.4f)
                    .putFloat("classic_home:role_B:x", .36f)
                    .putFloat("classic_home:role_B:y", .12f).apply();
            foreground.resetAction(new ClassicGaze.View(1.1f, 1.1f, -.21f, .07f)).run();
            boolean[] settingsCurrent = {true};
            CompanionDisplayControls settings = new CompanionDisplayControls(store,
                    new CheckBox(), new CheckBox(), () -> settingsCurrent[0]);
            settings.attach();
            home.stop(); // Settings can cover the canvas and retire its current position listener.
            int before = store.writes;
            settings.resetPosition("role_A"); // No existing user drag is required.
            home.start();
            check(home.frame().scaleX == 1.25f && home.frame().offsetX == .23f && home.frame().offsetY == -.34f,
                    "M123 reset left the launch viewport: scale=" + home.frame().scaleX
                            + ", y=" + home.frame().offsetY);
            check(store.writes == before + 1, "reset did not save in one existing Settings operation");
            settings.resetPosition("role_A");
            check(store.writes == before + 1, "duplicate reset wrote again");
            store.edit().putBoolean("classic_home:role_A:placed", true)
                    .putFloat("classic_home:role_A:scale", 1.75f)
                    .putFloat("classic_home:role_A:x", -.17f)
                    .putFloat("classic_home:role_A:y", .1f).apply();
            check(home.frame().scaleX == 1.75f && home.frame().offsetX == -.17f,
                    "later explicit movement did not override the authored reset");
            before = store.writes;
            settingsCurrent[0] = false;
            settings.resetPosition("role_A");
            check(store.writes == before && home.frame().scaleX == 1.75f,
                    "covered Settings moved the current role");
            settingsCurrent[0] = true;
            settings.resetPosition("role_A");
            check(store.writes == before + 1 && home.frame().offsetX == .23f,
                    "reset of a live moved viewport did not return to the same authored position");
            settings.detach();
        } else {
            check(store.writes == 0 && home.frame().scaleX == 1.25f
                    && home.frame().offsetX == .23f && home.frame().offsetY == -.34f,
                    "fresh process lost its exact Home reset");
            ClassicPositionInput unsupported = ClassicPositionInput.home(store, first, "role_A");
            unsupported.start();
            check(unsupported.frame() == first && store.writes == 0,
                    "a reset preference supplied missing or unsupported role content");
            unsupported.stop();
        }
        check(other.frame().offsetX == .36f && foreground.frame().offsetX == -.21f
                && store.getBoolean(CompanionDisplayControls.LOCK, false) && store.getBoolean("muted", false),
                "Home reset changed another role, the M128 slot, lock or mute");
        home.stop();
        other.stop();
        foreground.stop();
        check(store.listeners.isEmpty(), "Home reset observer outlived the view");
        System.out.println("M123 exact Home reset " + (cold ? "cold readback" : "while locked") + " passed");
    }

    private static void coldJourney(String phase, Path record) throws IOException {
        Store store = new Store(record);
        CheckBox homeShow = new CheckBox(), homeTouch = new CheckBox();
        List<String> changes = new ArrayList<>();
        CompanionDisplayControls home = new CompanionDisplayControls(store, homeShow, homeTouch,
                () -> true, (show, touch, display, input) -> changes.add(show + ":" + touch));
        home.attach();
        if ("toggle-leave".equals(phase)) {
            check(homeShow.isChecked() && homeTouch.isChecked(), "Expected a fresh profile");
            store.edit().putBoolean("muted", true).apply();
            CheckBox dialogShow = new CheckBox(), dialogTouch = new CheckBox();
            boolean[] current = {true};
            CompanionDisplayControls dialog = new CompanionDisplayControls(store, dialogShow,
                    dialogTouch, () -> current[0]);
            dialog.attach();
            dialogShow.click();
            dialogTouch.click();
            current[0] = false; // Owner closed before the queued dismiss cleanup arrives.
            dialog.detach();
            dialogShow.click();
            check(changes.equals(Arrays.asList("false:true", "false:false"))
                            && !homeShow.isChecked() && !homeTouch.isChecked(),
                    "Back returns to the in-place Home settings owner with both choices applied");
            check(store.writes == 3 && store.listeners.size() == 1,
                    "Leaving settings writes nothing and removes only its own listener");
        } else if ("cold-reopen".equals(phase)) {
            check(!homeShow.isChecked() && !homeTouch.isChecked()
                            && store.getBoolean("muted", false) && store.writes == 0
                            && changes.isEmpty(),
                    "New process restores both choices before any click without changing mute");
            homeTouch.click();
            check(!homeShow.isChecked() && homeTouch.isChecked()
                            && store.getBoolean("muted", false) && store.writes == 1,
                    "Re-enable Touch alone while Show is off; do not change mute or restart Home");
        } else if ("cold-readback".equals(phase)) {
            check(!homeShow.isChecked() && homeTouch.isChecked() && store.getBoolean("muted", false)
                            && store.writes == 0 && changes.isEmpty(),
                    "Separate cold process reads the independently persisted Touch value");
        } else {
            throw new AssertionError("Unknown fixture phase");
        }
        home.detach();
        placement(phase, new Store(record.resolveSibling("position.properties")));
        savedForeground(phase, new Store(record.resolveSibling("foreground.properties")));
        check(store.listeners.isEmpty(), "No callback ownership survives the process path");
        System.out.println("M123 persisted-host " + phase + " passed");
    }
}
JAVA
prod="$root/app/src/main/java/org/mimikko/launcher/companion"
java -m jdk.compiler/com.sun.tools.javac.Main -source 8 -target 8 -Xlint:-options -d "$out" \
    "$out/SharedPreferences.java" "$out/CompoundButton.java" "$out/CheckBox.java" "$out/Probe.java" \
    "$prod/CompanionDisplayControls.java" "$out/MotionEvent.java" \
    "$prod/ClassicGaze.java" "$prod/ClassicPosition.java" "$prod/ClassicPositionInput.java" \
    "$prod/ClassicPagePlacement.java" "$prod/ClassicAppearance.java" "$root/reference/source/def/TouchManager.java" \
    "$root/reference/source/com/mimikko/live2d/framework/f.java" \
    "$root/reference/source/com/mimikko/live2d/framework/n.java"
java -cp "$out" org.mimikko.launcher.companion.Probe
for phase in toggle-leave cold-reopen cold-readback cold-reset home-reset home-reset-cold; do
    java -cp "$out" org.mimikko.launcher.companion.Probe "$phase" "$out/display.properties"
done
