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

class PanelProbe {
    final List<DesktopBottomPageState.Action> clicks = new ArrayList<>();
    void exit(DesktopBottomPageState.Action action) { clicks.add(action); }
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
    static class FrameLayout {
        View child;
        float alpha = 1f, y = 0;
        final Animator animator = new Animator(this);
        FrameLayout(Context context) { }
        void addView(View view) { child = view; }
        Animator animate() { return animator; }
        void setAlpha(float value) { alpha = value; }
        void setTranslationY(float value) { y = value; }
    }
    static class View {
        static final int VISIBLE = 0, INVISIBLE = 4;
        boolean enabled = true, pressed;
        int visibility;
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

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_entry_press_cancellation_exit_and_reduced_motion(self):
        panel = (JAVA / "DesktopBottomPage.java").read_text(encoding="utf-8")
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        source = PROBE.replace("$TILE", block(panel, "private final class Tile"))
        source = source.replace("$ANIMATE", block(panel, "private void animate("))
        source = source.replace("$STOP", block(panel, "private static void stop("))
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "PanelProbe.java"
            probe.write_text(source, encoding="utf-8")
            subprocess.run(compiler + ["-d", temp, str(probe), str(JAVA / "DesktopBottomPageState.java")],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", temp, "com.android.launcher3.PanelProbe"], check=True, timeout=30)
