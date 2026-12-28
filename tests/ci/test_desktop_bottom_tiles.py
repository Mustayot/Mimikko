"""P6 donor resource and control-owner checks. No Android event simulation beyond view doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
MAIN = ROOT / "app/src/main"
JAVA = MAIN / "java/com/android/launcher3"
A = "{http://schemas.android.com/apk/res/android}"


def block(source, signature, indent=4):
    start = source.index(" " * indent + signature)
    end = source.index("\n" + " " * indent + "}\n", start)
    return source[start:end + indent + 2]


PROBE = r"""
package com.android.launcher3;

import com.android.launcher3.DesktopBottomPageState.Action;
import java.util.*;

class PanelProbe extends PanelDialog {
    final List<DesktopBottomPageState.Action> clicks = new ArrayList<>();
    void exit(Action action, Tile source) { clicks.add(action); }
    final FrameLayout surface = new FrameLayout(new Context());
    final RecyclerView pager = new RecyclerView();
    final Snap snap = new Snap();
    final DesktopBottomPageState state = new DesktopBottomPageState();
    final Closed closed = (owner, action) -> { if (action != null) clicks.add(action); };
    final Runnable completeExit = this::finish;
    List<Tile> visible = new ArrayList<>();
    final class Snap {
        View findSnapView(Object manager) { return pager.page; }
    }
    interface Closed {
        void onClosed(PanelProbe owner, Action action);
    }
    List<Tile> tiles(View page) {
        return page == pager.page && page != null ? visible : Collections.emptyList();
    }
    void finish() { throw new AssertionError("unexpected stub activity finish"); }
    static class ValueAnimator {
        static boolean enabled;
        static boolean areAnimatorsEnabled() { return enabled; }
    }
    static class RecyclerView {
        static final int NO_POSITION = -1, SCROLL_STATE_IDLE = 0;
        View page = new View();
        int scrollState;
        Object getLayoutManager() { return this; }
        int getChildAdapterPosition(View view) { return view == page ? 0 : NO_POSITION; }
        int getScrollState() { return scrollState; }
        void stopScroll() { scrollState = SCROLL_STATE_IDLE; }
    }
    int dp(int value) { return value; }
    int label(DesktopBottomPageState.Action action) { return action.sourceId; }
    int icon(DesktopBottomPageState.Action action) { return label(action); }

    static class R {
        static class layout { static int desktop_bottom_tile = 1; }
        static class bool { static int desktop_drawer_art = 2; }
    }
    static class Context {
        Context getResources() { return this; }
        boolean getBoolean(int resource) { return false; }
        Drawable getDrawable(int resource) { throw new AssertionError("ordinary artwork"); }
    }
    static class Drawable { }
    static class FrameLayout extends View {
        View child;
        float alpha = 1f, y = 0;
        final Animator animator = new Animator(this);
        FrameLayout(Context context) { }
        void addView(View view) { child = view; }
        final List<View> attachedLabels = new ArrayList<>();
        void cancelPendingInputEvents() {
            for (View label : attachedLabels) label.pending.clear();
        }
        void postDelayed(Runnable task, long delay) { pending.add(task); }
        Animator animate() { return animator; }
        void setAlpha(float value) { alpha = value; }
        void setTranslationY(float value) { y = value; }
    }
    static class View {
        static final int VISIBLE = 0, INVISIBLE = 4;
        boolean enabled = true, pressed;
        int visibility;
        boolean attached = true, windowFocused = true;
        final ArrayDeque<Runnable> pending = new ArrayDeque<>();
        boolean isAttachedToWindow() { return attached; }
        boolean hasWindowFocus() { return attached && windowFocused; }
        boolean isShown() { return visibility == VISIBLE; }
        boolean isEnabled() { return enabled; }
        void deliverPending() { while (!pending.isEmpty()) pending.remove().run(); }
        float alpha = 1f;
        void setVisibility(int value) { visibility = value; }
        void setEnabled(boolean value) { enabled = value; }
        // Model Android's native pressed-state selector, not touch dispatch.
        void setPressed(boolean value) { pressed = value; alpha = value ? .5f : 1f; }
    }
    static class TextView extends View {
        java.util.function.Consumer<View> click;
        int text;
        void setText(int value) { text = value; }
        void setCompoundDrawablesRelativeWithIntrinsicBounds(Drawable a, Drawable b, Drawable c, Drawable d) {
            throw new AssertionError("ordinary artwork");
        }
        void setOnClickListener(java.util.function.Consumer<View> callback) { click = callback; }
        void tap() { if (enabled && visibility == VISIBLE && click != null) click.accept(this); }
        void released() {
            require(hasWindowFocus() && enabled && isShown(), "invalid focused UP");
            // Android View.onTouchEvent posts a PerformClick on an eligible UP.
            pending.add(this::performClick);
        }
        void performClick() { click.accept(this); }
    }
    static class LayoutInflater {
        static LayoutInflater from(Context context) { return new LayoutInflater(); }
        View inflate(int resource, FrameLayout parent, boolean attach) {
            require(resource == R.layout.desktop_bottom_tile && !attach, "wrong layout owner");
            return new TextView();
        }
    }
    static class Animator {
        final FrameLayout owner;
        float targetAlpha, targetY;
        long delay, duration;
        Runnable action;
        Animator(FrameLayout owner) { this.owner = owner; }
        Animator alpha(float value) { targetAlpha = value; return this; }
        Animator translationY(float value) { targetY = value; return this; }
        Animator setDuration(long value) { duration = value; return this; }
        Animator setStartDelay(long value) { delay = value; return this; }
        Animator withStartAction(Runnable start) { action = start; return this; }
        void start() { }
        void cancel() {
            begin(); // Android 9 may dispatch a delayed ValueAnimator's start from cancel().
        }
        void begin() {
            Runnable start = action;
            action = null;
            if (start != null) start.run();
        }
        void settle() { owner.alpha = targetAlpha; owner.y = targetY; }
    }

$TILE
$ANIMATE
$STOP

    static void require(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    void run() {
        DesktopBottomPageState.Action[] actions = DesktopBottomPageState.Action.values();
        List<Tile> tiles = new ArrayList<>();
        for (DesktopBottomPageState.Action action : actions) tiles.add(new Tile(new Context(), action));
        animate(tiles, true);
        for (int index = 0; index < tiles.size(); index++) {
            Tile tile = tiles.get(index);
            TextView label = tile.label;
            require(tile.child == label && label.text == actions[index].sourceId, "tile view or label lost");
            require(tile.alpha == 0 && tile.y == 24 && label.visibility == View.INVISIBLE, "tap before reveal");
            require(tile.animator.delay == 30 * index && tile.animator.duration == 150, "entry timing");
            label.tap();
            require(clicks.size() == index, "early tile tap");
            tile.animator.begin();
            tile.animator.settle();
            label.setPressed(true);
            require(label.alpha == .5f && tile.alpha == 1f, "press must not move or dim cell");
            label.setPressed(false); // Gesture canceled or moved away.
            require(label.alpha == 1f && clicks.size() == index, "release routed a click");
            label.tap();
            require(clicks.size() == index + 1 && clicks.get(index) == actions[index], "wrong action");
        }
        tiles.get(0).label.setPressed(true);
        animate(tiles, false);
        for (int index = 0; index < tiles.size(); index++) {
            Tile tile = tiles.get(index);
            require(!tile.label.enabled && !tile.label.pressed, "exit left active press");
            require(tile.animator.delay == (tiles.size() - index) * 15
                    && tile.animator.duration == 60, "exit timing");
            tile.label.tap();
        }
        require(clicks.size() == tiles.size(), "closing tile dispatched twice");

        animate(tiles, true);
        Runnable staleReveal = tiles.get(0).animator.action;
        stop(tiles);
        for (Tile tile : tiles) {
            require(tile.label.visibility == View.INVISIBLE, "detach cancellation revealed a tile");
        }

        animate(tiles, true);
        staleReveal.run();
        require(tiles.get(0).label.visibility == View.INVISIBLE, "old motion revealed a re-entering tile");
        tiles.get(0).animator.begin();
        animate(tiles, false);
        for (int index = 0; index < tiles.size(); index++) {
            Tile tile = tiles.get(index);
            require(tile.label.visibility == (index == 0 ? View.VISIBLE : View.INVISIBLE),
                    "early exit revealed an unreached tile or hid an already shown tile");
        }

        animate(tiles, true);
        for (Tile tile : tiles) {
            tile.showImmediately();
            require(tile.alpha == 1 && tile.y == 0 && tile.label.enabled
                    && tile.label.visibility == View.VISIBLE, "reduced-motion tile not ready");
        }
    }
    public static void main(String[] args) { new PanelProbe().run(); }
}
class PanelDialog {
    boolean showing = true;
    boolean isShowing() { return showing; }
    void dismiss() { showing = false; }
    public void onWindowFocusChanged(boolean focused) {}
}
"""


ROUTE_CONTROLS = r"""
    Tile show(Action action) {
        Tile tile = new Tile(new Context(), action);
        tile.showImmediately();
        surface.attachedLabels.add(tile.label);
        visible.add(tile);
        return tile;
    }

    void cover(Tile tile, boolean focus) {
        tile.label.windowFocused = focus;
        onWindowFocusChanged(focus);
    }

    void stillOpen(String scenario) {
        require(isShowing() && state.isOpen() && clicks.isEmpty(), scenario);
    }

    static void routes() {
        for (Action action : Action.values()) {
            PanelProbe panel = new PanelProbe();
            Tile source = panel.show(action);
            source.label.released();
            source.label.deliverPending();
            require(!panel.isShowing() && panel.clicks.equals(List.of(action)),
                    "owned positive tile lost " + action);
            source.label.performClick();
            require(panel.clicks.size() == 1, "duplicate after exit");
        }

        PanelProbe panel = new PanelProbe();
        Tile source = panel.show(Action.WIDGETS);
        source.label.released();
        Runnable alreadyDelivered = source.label.pending.remove();
        panel.cover(source, false);
        alreadyDelivered.run();
        panel.stillOpen("covered attached tile routed");

        panel.cover(source, true);
        source.label.released();
        panel.cover(source, false);
        panel.cover(source, true);
        source.label.deliverPending();
        panel.stillOpen("focus return consumed old UP");

        source.label.attached = false;
        source.label.performClick();
        panel.stillOpen("detached tile routed");
        source.label.attached = true;
        source.label.enabled = false;
        source.label.performClick();
        panel.stillOpen("disabled tile routed");
        source.label.enabled = true;
        source.label.visibility = View.INVISIBLE;
        source.label.performClick();
        panel.stillOpen("unrevealed tile routed");
        source.label.visibility = View.VISIBLE;
        panel.visible.clear();
        Tile replacement = panel.show(Action.WIDGETS);
        source.label.performClick();
        panel.stillOpen("rebound same-action tile routed");
        panel.pager.scrollState = 1;
        replacement.label.performClick();
        panel.stillOpen("moving pager launched a tile");
        panel.pager.scrollState = RecyclerView.SCROLL_STATE_IDLE;
        panel.pager.page = null;
        replacement.label.performClick();
        panel.stillOpen("unsnapped tile routed");

        PanelProbe back = new PanelProbe();
        back.show(Action.HELP);
        back.exit(null, null);
        require(!back.isShowing() && back.clicks.isEmpty(), "ordinary Back/scrim routed a tile");

        PanelProbe animated = new PanelProbe();
        ValueAnimator.enabled = true;
        Tile accepted = animated.show(Action.DESKTOP_SETTINGS);
        accepted.label.performClick();
        require(animated.isShowing() && animated.clicks.isEmpty() && animated.surface.pending.size() == 1,
                "owned animation lost its only chosen exit");
        accepted.label.performClick();
        animated.surface.deliverPending();
        require(!animated.isShowing() && animated.clicks.equals(List.of(Action.DESKTOP_SETTINGS)),
                "valid animated exit did not dispatch exactly once");
        ValueAnimator.enabled = false;
    }
"""

class DesktopBottomTiles(unittest.TestCase):
    def test_tile_layout_and_press_animator_match_donor(self):
        tile = ET.parse(MAIN / "res/layout/desktop_bottom_tile.xml").getroot()
        for attr, expected in {
            "layout_width": "wrap_content", "layout_height": "wrap_content",
            "layout_gravity": "center", "textSize": "12sp", "fontFamily": "sans-serif-condensed",
            "minHeight": "48dp", "minWidth": "48dp", "drawablePadding": "4dp",
            "focusable": "true", "textAllCaps": "true",
            "stateListAnimator": "@animator/desktop_bottom_tile_press",
        }.items():
            self.assertEqual(tile.get(A + attr), expected, attr)
        press = ET.parse(MAIN / "res/animator/desktop_bottom_tile_press.xml").getroot()
        self.assertEqual(press[0].get(A + "state_pressed"), "true")
        self.assertIsNone(press[1].get(A + "state_pressed"))
        donor = ET.parse(ROOT / "archived/decoded/res/animator/p.xml").getroot()
        for new, original in zip(press.iter("objectAnimator"), donor.iter("objectAnimator")):
            self.assertEqual(new.attrib, original.attrib)
        self.assertEqual(len(list(press.iter("objectAnimator"))), 2)
        focus = ET.parse(MAIN / "res/drawable/desktop_bottom_tile_focus.xml").getroot()
        self.assertEqual(focus[0].get(A + "state_focused"), "true")
        self.assertEqual(focus[1].get(A + "drawable"), "@android:color/transparent")

    def render_probe(self, panel):
        source = PROBE.replace("$TILE", block(panel, "private final class Tile"))
        source = source.replace("$ANIMATE", block(panel, "private void animate("))
        return source.replace("$STOP", block(panel, "private static void stop("))

    def run_probe(self, source):
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "PanelProbe.java"
            probe.write_text(source, encoding="utf-8")
            subprocess.run(compiler + ["-d", temp, str(probe), str(JAVA / "DesktopBottomPageState.java")],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", temp, "com.android.launcher3.PanelProbe"], check=True, timeout=30)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_entry_press_cancellation_exit_and_reduced_motion(self):
        panel = (JAVA / "DesktopBottomPage.java").read_text(encoding="utf-8")
        self.run_probe(self.render_probe(panel))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_dispatch_requires_the_actual_revealed_focused_tile(self):
        panel = (JAVA / "DesktopBottomPage.java").read_text(encoding="utf-8")
        source = self.render_probe(panel)
        source = source.replace("    void exit(Action action, Tile source) { clicks.add(action); }",
                                block(panel, "private void exit(Action action, Tile source)"))
        source = source.replace('    void finish() { throw new AssertionError("unexpected stub activity finish"); }',
                                block(panel, "private void finish()"))
        callback = block(panel, "@Override public void onWindowFocusChanged(")
        source = source.replace("    public static void main(String[] args) { new PanelProbe().run(); }",
                                callback + ROUTE_CONTROLS + "    public static void main(String[] args) { routes(); }")
        self.run_probe(source)
