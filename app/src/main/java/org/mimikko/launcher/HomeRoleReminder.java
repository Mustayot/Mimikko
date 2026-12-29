package org.mimikko.launcher;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Toast;

import com.android.launcher3.LauncherHelpActivity;
import com.android.launcher3.R;

import java.time.LocalDate;
import java.util.function.BooleanSupplier;

/** The original post-guide Home-role offer. It never invokes Android's picker on its own. */
final class HomeRoleReminder {
    private static final String ALLOW = "not_check_def_launcher";
    private static final String DAY = "set_def_launcher_time";

    private final Activity home;
    private final SharedPreferences settings;
    private Dialog dialog;

    HomeRoleReminder(Activity home) {
        this.home = home;
        settings = home.getSharedPreferences("launcher_home_role", Context.MODE_PRIVATE);
    }

    void offer(BooleanSupplier ownsHome) {
        if (dialog != null || !alive() || !home.hasWindowFocus() || !ownsHome.getAsBoolean()
                || !eligible()) return;
        int width = home.getWindow().getDecorView().getWidth() * 3 / 4;
        if (width <= 0) return;

        Dialog window = new Dialog(home) {
            @Override public void cancel() {
                if (dialog != this) return;
                // Native Back cancels the current sheet. Lifecycle dismissal never records a day.
                if (ownsHome.getAsBoolean() && getWindow().getDecorView().hasWindowFocus()
                        && eligible()) remember(false);
                dialog = null;
                super.cancel();
            }
        };
        window.setContentView(R.layout.home_role_reminder);
        window.setCanceledOnTouchOutside(false);
        View panel = window.findViewById(R.id.home_role_panel);
        if (home.getResources().getBoolean(R.bool.launcher_settings_original_art)) {
            panel.setMinimumHeight(width * 3 / 4);
            panel.setBackground(home.getResources().getDrawableForDensity(
                    R.drawable.home_role_card, DisplayMetrics.DENSITY_XXHIGH, home.getTheme()));
        }
        View controls = window.findViewById(R.id.home_role_controls);
        float density = home.getResources().getDisplayMetrics().density;
        controls.getLayoutParams().width = Math.min(width, Math.round(180 * density));
        window.findViewById(R.id.home_role_set).setOnClickListener(view -> {
            if (!current(window, ownsHome, view)) return;
            boolean requested = eligible();
            if (requested) remember(false);
            retire();
            if (requested && !HomeChoice.held(home) && !HomeChoice.open(home, true)) openHelp();
        });
        window.findViewById(R.id.home_role_never).setOnClickListener(view -> {
            if (!current(window, ownsHome, view)) return;
            if (eligible()) remember(true);
            retire();
        });
        window.findViewById(R.id.home_role_help).setOnClickListener(view -> {
            if (!current(window, ownsHome, view)) return;
            if (eligible()) openHelp(); // Not a choice to suppress the reminder.
            else retire();
        });
        window.setOnDismissListener(ignored -> {
            if (dialog == window) dialog = null;
        });
        dialog = window;
        try {
            window.show();
            Window chrome = window.getWindow();
            chrome.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            chrome.setGravity(Gravity.BOTTOM);
            chrome.setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
        } catch (WindowManager.BadTokenException unavailable) {
            retire();
        }
    }

    private boolean eligible() {
        return !HomeChoice.held(home) && settings.getBoolean(ALLOW, true)
                && !LocalDate.now().toString().equals(settings.getString(DAY, ""));
    }

    private boolean alive() {
        return !home.isFinishing() && !home.isDestroyed();
    }

    private boolean current(Dialog owner, BooleanSupplier ownsHome, View source) {
        return dialog == owner && owner.isShowing() && alive() && ownsHome.getAsBoolean()
                && source.isAttachedToWindow() && source.isShown() && source.hasWindowFocus();
    }

    private void remember(boolean never) {
        SharedPreferences.Editor edit = settings.edit().putString(DAY, LocalDate.now().toString());
        if (never) edit.putBoolean(ALLOW, false);
        edit.apply();
    }

    private void openHelp() {
        if (!LauncherHelpActivity.openDefaultHome(home)) {
            Toast.makeText(home, R.string.home_unavailable, Toast.LENGTH_SHORT).show();
        }
    }

    void retire() {
        Dialog window = dialog;
        dialog = null;
        if (window != null) window.dismiss();
    }
}
