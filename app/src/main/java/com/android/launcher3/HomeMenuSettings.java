package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ArrayAdapter;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.Switch;
import android.widget.TextView;

import com.android.launcher3.HomeMenuPreferences.Pick;
import com.android.launcher3.HomeMenuPreferences.Result;

import java.util.function.Function;

/** M167 controls shared by the runtime menu and Desktop tools. */
final class HomeMenuSettings {
    private static final int DEFAULT_PREVIEW_BACKGROUND = 0xff919191;
    private final Context context;
    private final Runnable changed;
    private final HomeMenuPreferences prefs;
    private View version;
    private View speed;
    private final Switch labels;
    private final String[] versionNames;
    private final String[] speedNames;
    private HomeMenuPreview preview;
    private FrameLayout pagePreview;
    private View controls;
    private AlertDialog picker;
    private boolean stopped;
    private boolean binding;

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
        labels = new Switch(context);
        labels.setText(R.string.home_menu_app_labels);
        versionNames = new String[] {context.getString(HomeMenuVersion.QUICK.label),
                context.getString(HomeMenuVersion.SHORTCUT.label)};
        speedNames = new String[] {context.getString(R.string.home_menu_speed_default),
                context.getString(R.string.home_menu_speed_middle),
                context.getString(R.string.home_menu_speed_high)};
    }

    LinearLayout controls(boolean page) {
        LinearLayout body = new LinearLayout(context);
        controls = body;
        body.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(16 * context.getResources().getDisplayMetrics().density);
        if (!page) body.setPadding(pad, pad, pad, pad);
        android.util.DisplayMetrics display = context.getResources().getDisplayMetrics();
        int previewHeight = Math.round(400 * display.density);
        if (page) {
            pagePreview = new FrameLayout(context);
            pagePreview.setBackgroundColor(DEFAULT_PREVIEW_BACKGROUND);
            pagePreview.setVisibility(View.GONE);
            body.addView(pagePreview, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, previewHeight));
        } else if (preview != null) {
            body.addView(preview, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    Math.min(previewHeight, display.heightPixels / 3)));
        }
        version = addRow(body, R.string.home_menu_version);
        speed = addRow(body, R.string.home_menu_speed);
        labels.setMinHeight(Math.round(48 * context.getResources().getDisplayMetrics().density));
        labels.setPaddingRelative(pad, 0, pad, 0);
        body.addView(labels);
        version.setOnClickListener(v -> openPicker(v, Pick.VERSION,
                R.string.home_menu_version, versionNames));
        speed.setOnClickListener(v -> openPicker(v, Pick.SPEED,
                R.string.home_menu_speed, speedNames));
        body.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {
                if (!stopped) bind();
            }

            @Override public void onViewDetachedFromWindow(View view) {
                if (controls == view) closePicker();
            }
        });
        labels.setOnCheckedChangeListener((button, checked) -> {
            if (binding) return;
            if (!ownsRow(button) || !button.hasWindowFocus() || picker != null
                    || !prefs.hasShortcutOptions()) {
                if (!stopped) bind();
                return;
            }
            if (prefs.showsLabels() != checked) {
                prefs.setLabels(checked);
                refresh();
            }
        });
        bind();
        return body;
    }

    void setPageBackground(boolean custom) {
        if (!stopped && pagePreview != null) {
            pagePreview.setBackgroundColor(custom ? 0 : DEFAULT_PREVIEW_BACKGROUND);
        }
    }

    void replacePagePreview(Function<HomeMenuVersion, BaseAdapter> source) {
        if (stopped || pagePreview == null) return;
        // A borrowed catalog can change without replacing any native preference or its picker.
        preview = null;
        pagePreview.removeAllViews();
        if (source == null) {
            pagePreview.setVisibility(View.GONE);
            return;
        }
        preview = new HomeMenuPreview(context, source);
        preview.bind(prefs.version(), prefs.showsLabels());
        pagePreview.addView(preview, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        pagePreview.setVisibility(View.VISIBLE);
    }

    private View addRow(LinearLayout body, int title) {
        View row = LayoutInflater.from(context).inflate(R.layout.launcher_setting_row, body, false);
        row.<TextView>findViewById(R.id.launcher_setting_title).setText(title);
        LayoutPreference.markAction(row);
        body.addView(row);
        return row;
    }

    private boolean ownsRow(View row) {
        if (context instanceof Activity) {
            Activity activity = (Activity) context;
            if (activity.isFinishing() || activity.isDestroyed()) return false;
        }
        return !stopped && controls != null && controls.isAttachedToWindow()
                && row.isAttachedToWindow() && row.isShown()
                && (row == version || row == speed || row == labels);
    }

    private void openPicker(View row, Pick pick, int title, String[] names) {
        if (!ownsRow(row) || !row.hasWindowFocus() || picker != null
                || (pick == Pick.SPEED && !prefs.hasShortcutOptions())) return;
        int before = prefs.selected(pick);
        View panel = LayoutInflater.from(context).inflate(R.layout.launcher_choice_panel, null);
        TextView heading = panel.findViewById(R.id.launcher_choice_title);
        heading.setText(title);
        ListView list = panel.findViewById(R.id.launcher_choice_items);
        list.setChoiceMode(ListView.CHOICE_MODE_SINGLE);
        list.setAdapter(new ArrayAdapter<>(context, R.layout.launcher_choice_item, names));
        list.setItemChecked(before, true);
        list.setSelection(before);

        AlertDialog dialog = new AlertDialog.Builder(context).setView(panel).create();
        picker = dialog;
        list.setOnItemClickListener((parent, item, index, id) -> {
            if (!ownsPicker(row, dialog)) return;
            Result result = prefs.choose(pick, before, index);
            if (result == Result.KEEP) return;
            closePicker();
            if (result == Result.CHANGED) refresh();
            else if (!stopped) bind();
        });
        panel.findViewById(R.id.launcher_choice_cancel).setOnClickListener(button -> {
            if (ownsPicker(row, dialog)) closePicker();
        });
        dialog.setCanceledOnTouchOutside(false);
        dialog.setOnDismissListener(dismissed -> {
            if (picker == dialog) picker = null;
        });
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
            android.util.DisplayMetrics display = context.getResources().getDisplayMetrics();
            int available = Math.max(1, display.widthPixels - Math.round(32 * display.density));
            window.setLayout(Math.min(Math.round(293 * display.density), available),
                    ViewGroup.LayoutParams.WRAP_CONTENT);
        }
    }

    private boolean ownsPicker(View row, AlertDialog dialog) {
        if (picker != dialog || !dialog.isShowing() || !ownsRow(row)) return false;
        Window window = dialog.getWindow();
        return window != null && window.getDecorView().hasWindowFocus();
    }

    private void closePicker() {
        AlertDialog prior = picker;
        picker = null;
        if (prior != null) prior.dismiss();
    }

    void stop() {
        stopped = true;
        closePicker();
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
        setSummary(version, R.string.home_menu_version, versionNames[prefs.selected(Pick.VERSION)]);
        setSummary(speed, R.string.home_menu_speed, speedNames[prefs.selected(Pick.SPEED)]);
        int visibility = prefs.hasShortcutOptions() ? View.VISIBLE : View.GONE;
        speed.setVisibility(visibility);
        labels.setVisibility(visibility);
        boolean showLabels = prefs.showsLabels();
        binding = true;
        try {
            labels.setChecked(showLabels);
        } finally {
            binding = false;
        }
        if (preview != null) preview.bind(prefs.version(), showLabels);
    }

    private void setSummary(View row, int title, String value) {
        row.<TextView>findViewById(R.id.launcher_setting_summary).setText(value);
        LayoutPreference.describe(row, context.getString(title), value);
    }
}
