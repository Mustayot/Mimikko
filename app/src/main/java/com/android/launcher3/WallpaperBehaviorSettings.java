package com.android.launcher3;

import android.content.Context;
import android.os.Build;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

import com.android.launcher3.DesktopSnapshot.Options;

/** The two recovered M166 wallpaper switches. No gallery, image decoding or system write. */
final class WallpaperBehaviorSettings {
    private WallpaperBehaviorSettings() {}

    static boolean scroll(Context context) {
        return read(context, Options.WALLPAPER_SCROLL);
    }

    static boolean adapt(Context context) {
        return read(context, Options.LIGHT_WALLPAPER);
    }

    private static boolean read(Context context, int option) {
        return DesktopStore.option(context, option, 0) == 1;
    }

    static boolean useDarkMarks(boolean enabled, boolean platformSupportsHints, boolean lightHint) {
        return enabled && platformSupportsHints && lightHint;
    }

    static void bind(Context context, LinearLayout body, LayoutPreference.PanelVisit visit) {
        addSwitch(context, body, R.id.desktop_wallpaper_scroll, R.string.desktop_wallpaper_scroll,
                Options.WALLPAPER_SCROLL, true, visit);
        addSwitch(context, body, R.id.desktop_wallpaper_adapt, R.string.desktop_wallpaper_adapt,
                Options.LIGHT_WALLPAPER, Build.VERSION.SDK_INT >= 31, visit);
        TextView note = new TextView(context);
        note.setText(R.string.desktop_wallpaper_adapt_limit);
        body.addView(note, new LinearLayout.LayoutParams(-1, -2));
    }

    private static void addSwitch(Context context, LinearLayout body,
            int id, int label, int option, boolean supported, LayoutPreference.PanelVisit visit) {
        Switch choice = new Switch(context);
        choice.setId(id);
        // These are private persisted switches; a restored View must not become a writer.
        choice.setSaveEnabled(false);
        choice.setText(label);
        choice.setChecked(read(context, option));
        choice.setEnabled(supported);
        choice.setMinHeight(Math.round(48 * context.getResources().getDisplayMetrics().density));
        boolean[] binding = {false};
        Runnable refresh = () -> {
            binding[0] = true;
            try {
                choice.setChecked(read(context, option));
            } finally {
                binding[0] = false;
            }
        };
        visit.onReturn(refresh);
        choice.setOnCheckedChangeListener((button, enabled) -> {
            if (binding[0]) return;
            if (supported && visit.isResumed() && button.isAttachedToWindow() && button.hasWindowFocus()
                    && enabled != read(context, option)) {
                try {
                    DesktopStore.setOptions(context, Options.EMPTY.with(option, enabled ? 1 : 0));
                    return;
                } catch (RuntimeException unavailable) {
                    // A private store failure cannot leave a speculative checked value.
                }
            }
            refresh.run();
        });
        body.addView(choice, new LinearLayout.LayoutParams(-1, -2));
    }
}
