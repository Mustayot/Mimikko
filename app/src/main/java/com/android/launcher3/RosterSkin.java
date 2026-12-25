package com.android.launcher3;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.widget.CompoundButton;
import android.widget.Switch;
import android.widget.TextView;

import java.util.function.Consumer;

/** Private, visible-window M217/M219/M220/M221 skin. Never observes non-roster Planner pages. */
public final class RosterSkin {
    public static final int CUSTOM_TOOLBAR_COLOR = 0x66ffffff;
    private RosterSkin() { }

    public static void bind(Activity host, Window window, View paper, View toolbar,
            View fab, TextView[] readable, CompoundButton... controls) {
        bindWithAccent(host, window, paper, toolbar, fab, readable, null, controls);
    }

    /** The calendar projects this same secure-window palette onto its separately recycled weeks. */
    public static void bindWithAccent(Activity host, Window window, View paper, View toolbar,
            View fab, TextView[] readable, Consumer<Integer> customAccent, CompoundButton... controls) {
        if ((window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) return;
        ColorStateList baseFab = fab == null ? null : fab.getBackgroundTintList();
        ColorStateList[] ink = new ColorStateList[readable.length];
        for (int i = 0; i < readable.length; i++) ink[i] = readable[i].getTextColors();
        ColorStateList[] base = new ColorStateList[controls.length];
        for (int i = 0; i < controls.length; i++) {
            CompoundButton b = controls[i];
            base[i] = b instanceof Switch ? ((Switch) b).getThumbTintList() : b.getButtonTintList();
        }
        SettingsThemeSurface surface = new SettingsThemeSurface(host, window, paper, toolbar,
                new SettingsThemeSurface.Chrome() {
                    @Override public int heading(int accent) {
                        // M219/M220 use ld (#66ffffff). M217 keeps its white caption
                        // on a darker accent adaptation over the private backdrop.
                        return fab == null ? CUSTOM_TOOLBAR_COLOR : 0xff000000 | ((accent & 0xfefefe) >> 1);
                    }
                    @Override public void color(int accent) {
                        if (customAccent != null) customAccent.accept(accent);
                        for (TextView label : readable) label.setTextColor(0xff38202b);
                        if (fab != null) fab.setBackgroundTintList(ColorStateList.valueOf(accent));
                        for (int i = 0; i < controls.length; i++) {
                            int[] checked = {android.R.attr.state_checked};
                            ColorStateList normal = base[i];
                            if (normal == null) normal = new ColorStateList(
                                    new int[][]{new int[0]}, new int[]{0xff777777});
                            set(controls[i], new ColorStateList(new int[][]{checked, new int[0]},
                                    new int[]{accent, normal.getColorForState(new int[0], normal.getDefaultColor())}));
                        }
                    }
                    @Override public void reset() {
                        if (customAccent != null) customAccent.accept(null);
                        for (int i = 0; i < readable.length; i++) readable[i].setTextColor(ink[i]);
                        if (fab != null) fab.setBackgroundTintList(baseFab);
                        for (int i = 0; i < controls.length; i++) set(controls[i], base[i]);
                    }
                });
        class Visible implements View.OnAttachStateChangeListener, ViewTreeObserver.OnWindowFocusChangeListener {
            ViewTreeObserver tree;
            @Override public void onViewAttachedToWindow(View view) {
                tree = view.getViewTreeObserver();
                tree.addOnWindowFocusChangeListener(this);
                onWindowFocusChanged(view.hasWindowFocus());
            }
            @Override public void onWindowFocusChanged(boolean focused) {
                if (focused && (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) != 0)
                    surface.resume();
                else surface.invalidate();
            }
            @Override public void onViewDetachedFromWindow(View view) {
                if (tree != null && tree.isAlive()) tree.removeOnWindowFocusChangeListener(this);
                tree = null;
                surface.invalidate();
            }
        }
        Visible visible = new Visible();
        paper.addOnAttachStateChangeListener(visible);
        if (paper.isAttachedToWindow()) visible.onViewAttachedToWindow(paper);
    }

    private static void set(CompoundButton button, ColorStateList tint) {
        if (button instanceof Switch) ((Switch) button).setThumbTintList(tint);
        else button.setButtonTintList(tint);
    }
}
