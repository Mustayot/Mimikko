package org.mimikko.launcher;

import android.graphics.Color;
import android.os.Build;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.Window;
import android.view.WindowManager.LayoutParams;

/** M143 GuideActivity and M144 NewFeaturesActivity configure their own windows, not Home. */
final class FirstRunWindow {
    private FirstRunWindow() {}

    static boolean bind(Window window, boolean guide) {
        int managed = LayoutParams.FLAG_SHOW_WALLPAPER | LayoutParams.FLAG_FULLSCREEN | LayoutParams.FLAG_TRANSLUCENT_STATUS
                | LayoutParams.FLAG_TRANSLUCENT_NAVIGATION | LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS;
        window.setFlags(LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS
                | (guide ? LayoutParams.FLAG_FULLSCREEN : 0), managed);
        boolean wallpaper = false;
        if (!guide) {
            // Never expose an underlying live wallpaper to input from a preparation window.
            window.setFlags(0, LayoutParams.FLAG_SHOW_WALLPAPER | LayoutParams.FLAG_DIM_BEHIND);
            if (Build.VERSION.SDK_INT >= 34) {
                try {
                    LayoutParams attrs = new LayoutParams();
                    attrs.copyFrom(window.getAttributes());
                    attrs.setWallpaperTouchEventsEnabled(false);
                    if (!attrs.areWallpaperTouchEventsEnabled()) {
                        attrs.flags |= LayoutParams.FLAG_SHOW_WALLPAPER;
                        window.setAttributes(attrs);
                        LayoutParams applied = window.getAttributes();
                        wallpaper = (applied.flags & LayoutParams.FLAG_SHOW_WALLPAPER) != 0
                                && !applied.areWallpaperTouchEventsEnabled();
                    }
                } catch (RuntimeException unsupported) {
                    wallpaper = false;
                }
            }
            if (!wallpaper) window.setFlags(0, LayoutParams.FLAG_SHOW_WALLPAPER);
            window.setBackgroundDrawable(new ColorDrawable(wallpaper ? Color.TRANSPARENT : Color.BLACK));
        }
        window.setStatusBarColor(Color.TRANSPARENT);
        window.setNavigationBarColor(Color.TRANSPARENT);
        View decor = window.getDecorView();
        int flags = decor.getSystemUiVisibility() | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE;
        decor.setSystemUiVisibility(flags);
        // The same overlay may have been laid out with Guide's status bar hidden.
        decor.requestApplyInsets();
        return wallpaper;
    }
}
