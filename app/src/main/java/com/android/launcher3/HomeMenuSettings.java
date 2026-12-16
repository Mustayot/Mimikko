package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.view.View;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.Switch;

import java.util.function.Function;

/** M167 controls shared by the runtime menu and Desktop tools. */
final class HomeMenuSettings {
    private final Context context;
    private final Runnable changed;
    private final HomeMenuPreferences prefs;
    private final Button version;
    private final Button speed;
    private final Switch labels;
    private final String[] speedNames;
    private final HomeMenuPreview preview;
    private AlertDialog picker;

    static AlertDialog open(Context context, Runnable changed,
            Function<HomeMenuVersion, BaseAdapter> previewSource) {
        return open(context, changed, previewSource, () -> {});
    }

    static AlertDialog open(Context context, Runnable changed,
            Function<HomeMenuVersion, BaseAdapter> previewSource, Runnable dismissed) {
        return new HomeMenuSettings(context, changed, previewSource).show(dismissed);
    }

    HomeMenuSettings(Context context, Runnable changed,
            Function<HomeMenuVersion, BaseAdapter> previewSource) {
        this.context = context;
        this.changed = changed;
        prefs = new HomeMenuPreferences(Utilities.getPrefs(context));
        preview = previewSource == null ? null : new HomeMenuPreview(context, previewSource);
        version = new Button(context);
        speed = new Button(context);
        labels = new Switch(context);
        labels.setText(R.string.home_menu_app_labels);
        speedNames = new String[] {context.getString(R.string.home_menu_speed_default),
                context.getString(R.string.home_menu_speed_middle),
                context.getString(R.string.home_menu_speed_high)};
    }

    LinearLayout controls(boolean page) {
        LinearLayout controls = new LinearLayout(context);
        controls.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(16 * context.getResources().getDisplayMetrics().density);
        if (!page) controls.setPadding(pad, pad, pad, pad);
        if (preview != null) {
            android.util.DisplayMetrics display = context.getResources().getDisplayMetrics();
            int height = Math.round(400 * display.density);
            if (page) preview.setBackgroundColor(0xff919191);
            else height = Math.min(height, display.heightPixels / 3);
            controls.addView(preview, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, height));
        }
        controls.addView(version);
        controls.addView(speed);
        controls.addView(labels);
        version.setOnClickListener(v -> picker = HomeMenuVersion.choose(context, this::refresh));
        speed.setOnClickListener(v -> {
            if (!prefs.hasShortcutOptions()) return;
            picker = new AlertDialog.Builder(context).setTitle(R.string.home_menu_speed)
                    .setSingleChoiceItems(speedNames, prefs.speed(), (dialog, index) -> {
                        prefs.setSpeed(index);
                        dialog.dismiss();
                        refresh();
                    })
                    .setNegativeButton(android.R.string.cancel, null).show();
        });
        bind();
        labels.setOnCheckedChangeListener((button, checked) -> {
            if (!prefs.hasShortcutOptions() || prefs.showsLabels() == checked) return;
            prefs.setLabels(checked);
            refresh();
        });
        return controls;
    }

    void stop() {
        if (picker != null) picker.dismiss();
        picker = null;
    }

    private AlertDialog show(Runnable dismissed) {
        AlertDialog panel = new AlertDialog.Builder(context).setTitle(R.string.home_menu_settings_title)
                .setView(controls(false)).setPositiveButton(android.R.string.ok, null).create();
        panel.setOnDismissListener(d -> {
            stop();
            dismissed.run();
        });
        panel.show();
        return panel;
    }

    private void refresh() {
        bind();
        changed.run();
    }

    private void bind() {
        version.setText(context.getString(R.string.home_menu_setting_summary,
                context.getString(R.string.home_menu_version), context.getString(prefs.version().label)));
        speed.setText(context.getString(R.string.home_menu_setting_summary,
                context.getString(R.string.home_menu_speed), speedNames[prefs.speed()]));
        int visibility = prefs.hasShortcutOptions() ? View.VISIBLE : View.GONE;
        speed.setVisibility(visibility);
        labels.setVisibility(visibility);
        boolean showLabels = prefs.showsLabels();
        labels.setChecked(showLabels);
        if (preview != null) preview.bind(prefs.version(), showLabels);
    }
}
