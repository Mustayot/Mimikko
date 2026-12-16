package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

/** The two recovered M166 wallpaper switches. No gallery, image decoding or system write. */
final class WallpaperBehaviorSettings {
    static final String SCROLL = "settings_key_enable_scroll_wallpaper";
    static final String ADAPT = "settings_key_enable_adaptation_light_wallpaper";

    private WallpaperBehaviorSettings() {}

    static boolean scroll(Context context) {
        return read(Utilities.getPrefs(context), SCROLL);
    }

    static boolean adapt(Context context) {
        return read(Utilities.getPrefs(context), ADAPT);
    }

    private static boolean read(SharedPreferences preferences, String key) {
        try {
            return preferences.getBoolean(key, false);
        } catch (ClassCastException invalid) {
            return false;
        }
    }

    static boolean useDarkMarks(boolean enabled, boolean platformSupportsHints, boolean lightHint) {
        return enabled && platformSupportsHints && lightHint;
    }

    static void bind(Context context, LinearLayout body) {
        SharedPreferences preferences = Utilities.getPrefs(context);
        addSwitch(context, body, preferences, R.id.desktop_wallpaper_scroll,
                R.string.desktop_wallpaper_scroll, SCROLL, true);
        addSwitch(context, body, preferences, R.id.desktop_wallpaper_adapt,
                R.string.desktop_wallpaper_adapt, ADAPT, Build.VERSION.SDK_INT >= 31);
        TextView note = new TextView(context);
        note.setText(R.string.desktop_wallpaper_adapt_limit);
        body.addView(note, new LinearLayout.LayoutParams(-1, -2));
    }

    private static void addSwitch(Context context, LinearLayout body, SharedPreferences preferences,
            int id, int label, String key, boolean supported) {
        Switch choice = new Switch(context);
        choice.setId(id);
        // These are private persisted switches; a restored View must not become a writer.
        choice.setSaveEnabled(false);
        choice.setText(label);
        choice.setChecked(read(preferences, key));
        choice.setEnabled(supported);
        choice.setMinHeight(Math.round(48 * context.getResources().getDisplayMetrics().density));
        choice.setOnCheckedChangeListener((button, enabled) -> {
            if (supported && button.isAttachedToWindow() && button.hasWindowFocus()
                    && enabled != read(preferences, key)) {
                preferences.edit().putBoolean(key, enabled).apply();
            }
        });
        body.addView(choice, new LinearLayout.LayoutParams(-1, -2));
    }
}
