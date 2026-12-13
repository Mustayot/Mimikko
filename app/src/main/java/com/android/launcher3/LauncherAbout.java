package com.android.launcher3;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.SystemClock;
import android.view.View;

/** The local M151 screen and its one explicit, data-free handoff. */
final class LauncherAbout {
    private static final long TAP_WINDOW_MS = 500;
    private static final String WEBSITE = "https://www.mimikko.cn";

    private LauncherAbout() {}

    static void bind(Activity activity) {
        activity.setContentView(R.layout.launcher_about);
        LauncherSettingsMenu.markHeading(activity.findViewById(R.id.launcher_about_title));
        activity.findViewById(R.id.launcher_about_back).setOnClickListener(v -> activity.finish());
        View unavailable = activity.findViewById(R.id.launcher_about_unavailable);
        WebsiteTap throttle = new WebsiteTap();
        activity.findViewById(R.id.launcher_about_website).setOnClickListener(v -> {
            if (activity.isFinishing() || activity.isDestroyed()
                    || !throttle.accept(SystemClock.elapsedRealtime())) return;
            try {
                activity.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(WEBSITE))
                        .addCategory(Intent.CATEGORY_BROWSABLE));
                unavailable.setVisibility(View.GONE);
            } catch (ActivityNotFoundException | SecurityException noHandler) {
                unavailable.setVisibility(View.VISIBLE);
            }
        });
    }

    /** An instance-local throttleFirst window, matching the legacy click binding. */
    static final class WebsiteTap {
        private long last = -TAP_WINDOW_MS;

        boolean accept(long now) {
            if (now - last < TAP_WINDOW_MS) return false;
            last = now;
            return true;
        }
    }
}
