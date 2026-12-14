package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.widget.Button;

/** Stores the Home-scoped color separately from position and the snapshot enable bit. */
final class FloatingControlAppearance {
    static final String TINT = "key_float_ball_tint_color";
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
