package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.widget.Button;

/** Stores Home floating-control presentation separately from its position and enable bit. */
final class FloatingControlAppearance {
    static final String TINT = "key_float_ball_tint_color";
    static final String ASSISTANT_ACTIONS = "assistant_actions";
    private static final String FILE = "floating_control_appearance.v1";

    private FloatingControlAppearance() {}

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences(FILE, Context.MODE_PRIVATE);
    }

    static int read(SharedPreferences prefs) {
        try {
            return FloatingControlColors.normalize(prefs.getInt(TINT, FloatingControlColors.DEFAULT));
        } catch (ClassCastException malformed) {
            return FloatingControlColors.DEFAULT;
        }
    }

    static void select(SharedPreferences prefs, int tint) {
        if (FloatingControlColors.indexOf(tint) >= 0 && tint != read(prefs)) {
            prefs.edit().putInt(TINT, tint).apply();
        }
    }

    static boolean assistantActions(SharedPreferences prefs) {
        try {
            return prefs.getBoolean(ASSISTANT_ACTIONS, false);
        } catch (ClassCastException malformed) {
            return false;
        }
    }

    static void selectActions(SharedPreferences prefs, boolean enabled) {
        if (enabled != assistantActions(prefs)) {
            prefs.edit().putBoolean(ASSISTANT_ACTIONS, enabled).apply();
        }
    }

    static void paint(Button label, int tint) {
        float density = label.getResources().getDisplayMetrics().density;
        GradientDrawable frame = new GradientDrawable();
        frame.setCornerRadius(7 * density);
        frame.setColor(FloatingControlColors.frame(tint));
        GradientDrawable center = new GradientDrawable();
        center.setShape(GradientDrawable.OVAL);
        center.setColor(FloatingControlColors.center(tint));
        LayerDrawable layers = new LayerDrawable(new GradientDrawable[]{frame, center});
        int inset = Math.round(6 * density);
        layers.setLayerInset(1, inset, inset, inset, inset);
        label.setBackground(layers);
        label.setPadding(0, 0, 0, 0);
        label.setTextColor(FloatingControlColors.text(tint));
    }
}
