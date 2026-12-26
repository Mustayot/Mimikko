package org.mimikko.launcher;

import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.Window;
import android.view.WindowManager.LayoutParams;

/** M143 GuideActivity and M144 NewFeaturesActivity configure their own windows, not Home. */
final class FirstRunWindow {
    private FirstRunWindow() {}

    static void bind(Window window, boolean guide) {
        int managed = LayoutParams.FLAG_FULLSCREEN | LayoutParams.FLAG_TRANSLUCENT_STATUS
                | LayoutParams.FLAG_TRANSLUCENT_NAVIGATION | LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS;
        window.setFlags(LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS
                | (guide ? LayoutParams.FLAG_FULLSCREEN : 0), managed);
        if (!guide) {
            // M144 g5 shows the system wallpaper. The az panel supplies its own dim layer.
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            window.setFlags(LayoutParams.FLAG_SHOW_WALLPAPER,
                    LayoutParams.FLAG_SHOW_WALLPAPER | LayoutParams.FLAG_DIM_BEHIND);
        }
        window.setStatusBarColor(Color.TRANSPARENT);
        window.setNavigationBarColor(Color.TRANSPARENT);
        View decor = window.getDecorView();
        int flags = decor.getSystemUiVisibility() | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE;
        decor.setSystemUiVisibility(flags);
        // The same overlay may have been laid out with Guide's status bar hidden.
        decor.requestApplyInsets();
    }
}
