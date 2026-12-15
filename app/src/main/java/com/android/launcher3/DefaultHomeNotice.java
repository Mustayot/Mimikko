package com.android.launcher3;

import android.app.Activity;
import android.content.SharedPreferences;
import android.os.Build;
import android.view.View;
import android.view.ViewStub;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;

import org.mimikko.launcher.HomeChoice;

/** M150's default-launcher tip. Closing the tip never changes the Home role or row. */
final class DefaultHomeNotice {
    private static final String HIDDEN = "settings_key_never_show_launcher_default";

    private final Activity owner;
    private final Runnable open;
    private final SharedPreferences preferences;
    private View notice;

    DefaultHomeNotice(Activity owner, Runnable open) {
        this.owner = owner;
        this.open = open;
        preferences = owner.getSharedPreferences("launcher_notices", Activity.MODE_PRIVATE);
    }

    private boolean offered() {
        // avq.df / avr.Jp: the Huawei guard starts at API 27, not just API 27.
        return !preferences.getBoolean(HIDDEN, false)
                && !(Build.VERSION.SDK_INT >= 27 && "HUAWEI".equalsIgnoreCase(Build.MANUFACTURER))
                && !HomeChoice.held(owner);
    }

    void refresh() {
        if (!alive()) return;
        boolean show = offered();
        if (show && notice == null) bind();
        if (notice != null) notice.setVisibility(show ? View.VISIBLE : View.GONE);
    }

    private boolean alive() {
        return !owner.isFinishing() && !owner.isDestroyed();
    }

    private void bind() {
        ViewStub stub = owner.findViewById(R.id.launcher_home_notice_stub);
        notice = stub.inflate();
        if (owner.getResources().getBoolean(R.bool.launcher_settings_original_art)) {
            notice.findViewById(R.id.launcher_home_notice_icon).setVisibility(View.VISIBLE);
        }
        View action = notice.findViewById(R.id.launcher_home_notice_open);
        action.setContentDescription(owner.getString(R.string.launcher_home_notice_title)
                + "\n" + owner.getString(R.string.launcher_home_notice_summary));
        action.setAccessibilityDelegate(new View.AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(view, info);
                info.setClassName(Button.class.getName());
            }
        });
        action.setOnClickListener(view -> {
            if (!alive()) return;
            refresh();
            if (notice.getVisibility() == View.VISIBLE) open.run();
        });
        notice.findViewById(R.id.launcher_home_notice_close).setOnClickListener(view -> {
            if (!alive() || notice.getVisibility() != View.VISIBLE) return;
            preferences.edit().putBoolean(HIDDEN, true).apply();
            notice.setVisibility(View.GONE);
        });
    }
}
