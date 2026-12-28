package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Toast;

import com.android.launcher3.DockIcons.Icon;

/** M150 two-column chooser. A draft belongs to one dialog; only OK publishes it. */
final class DockChooser {
    private final Activity owner;
    private final SharedPreferences prefs;
    private AlertDialog visible;

    DockChooser(Activity owner) {
        this.owner = owner;
        prefs = DockButton.preferences(owner);
    }

    void open(Runnable pickLocalSample) {
        if (!ready()) return;
        show(DockButton.artwork(owner, prefs), false, pickLocalSample);
    }

    private void chooseLocalArtwork(Runnable pickLocalSample) {
        AlertDialog dialog = new AlertDialog.Builder(owner)
                .setTitle(R.string.dock_icon_title)
                .setMessage(R.string.dock_icon_input)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null)
                .setOnDismissListener(this::retire).create();
        visible = dialog;
        dialog.show();
        bindAction(dialog, AlertDialog.BUTTON_NEGATIVE, null, null);
        bindAction(dialog, AlertDialog.BUTTON_POSITIVE, null, pickLocalSample);
    }

    // Only a new document import needs to store the artwork. Opening Settings never does.
    void show(DockIcons images) {
        show(images, true, null);
    }

    private void show(DockIcons images, boolean importing, Runnable pickLocalSample) {
        if (!ready()) return;
        LinearLayout grid = new LinearLayout(owner);
        grid.setOrientation(LinearLayout.VERTICAL);
        grid.setPadding(dp(8), dp(12), dp(8), dp(12));
        Icon[] choices = Icon.values();
        CheckBox[] cells = new CheckBox[choices.length];
        DockSelection draft = new DockSelection(DockButton.selected(prefs));
        for (int i = 0; i < choices.length; i += 2) {
            LinearLayout row = new LinearLayout(owner);
            row.setGravity(Gravity.CENTER);
            grid.addView(row);
            for (int j = i; j < i + 2; j++) {
                Icon icon = choices[j];
                Drawable mark = DockButton.mark(owner, images, icon);
                if (mark == null) {
                    Toast.makeText(owner, R.string.dock_icon_invalid, Toast.LENGTH_LONG).show();
                    return;
                }
                cells[j] = addOption(row, mark, j);
                cells[j].setChecked(draft.current() == icon);
            }
        }
        ScrollView scroll = new ScrollView(owner);
        scroll.addView(grid);
        AlertDialog.Builder chooser = new AlertDialog.Builder(owner)
                .setTitle(R.string.dock_icon_title)
                .setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null)
                .setOnDismissListener(dialog -> {
                    draft.cancel();
                    retire(dialog);
                });
        boolean canImport = images == null && pickLocalSample != null;
        if (canImport) chooser.setNeutralButton(R.string.dock_icon_import, null);
        AlertDialog dialog = chooser.create();
        visible = dialog;
        dialog.show();
        for (int i = 0; i < choices.length; i++) {
            Icon icon = choices[i];
            cells[i].setOnClickListener(v -> {
                if (owns(dialog, v)) draft.select(icon);
                for (int k = 0; k < choices.length; k++) {
                    cells[k].setChecked(choices[k] == draft.current());
                }
            });
        }
        bindAction(dialog, AlertDialog.BUTTON_NEGATIVE, draft::cancel, null);
        bindAction(dialog, AlertDialog.BUTTON_POSITIVE,
                () -> draft.confirm(icon -> DockButton.save(prefs, importing ? images : null, icon)), null);
        if (canImport) bindAction(dialog, AlertDialog.BUTTON_NEUTRAL, draft::cancel,
                () -> chooseLocalArtwork(pickLocalSample));
    }

    private boolean owns(AlertDialog dialog, View button) {
        Window window = dialog.getWindow();
        return visible == dialog && alive() && dialog.isShowing() && window != null
                && button.isEnabled() && button.isAttachedToWindow() && button.isShown()
                && button.hasWindowFocus() && button.getRootView() == window.getDecorView();
    }

    private void bindAction(AlertDialog dialog, int which, Runnable beforeDismiss, Runnable afterDismiss) {
        // Keep confirmation and Cancel out of AlertController's separate queued messages.
        dialog.getButton(which).setOnClickListener(v -> {
            if (!owns(dialog, v)) return;
            visible = null;
            try {
                if (beforeDismiss != null) beforeDismiss.run();
            } finally {
                dialog.dismiss();
            }
            if (afterDismiss != null && ready()) afterDismiss.run();
        });
    }

    private void retire(DialogInterface dialog) {
        if (dialog == visible) visible = null;
    }

    private CheckBox addOption(LinearLayout row, Drawable icon, int index) {
        boolean original = owner.getResources().getBoolean(R.bool.launcher_settings_original_art);
        FrameLayout cell = original ? new FrameLayout(owner) : null;
        View visuals = owner.getLayoutInflater().inflate(
                R.layout.launcher_dock_choice, original ? cell : row, false);
        ImageView art = visuals.findViewById(R.id.launcher_dock_art);
        CheckBox indicator = visuals.findViewById(R.id.launcher_dock_indicator);
        art.setImageDrawable(icon);

        final CheckBox mark;
        if (original) {
            row.addView(cell, new LinearLayout.LayoutParams(0, -2, 1));
            visuals.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            indicator.setButtonTintList(null);
            cell.addView(visuals);
            // Keep ft's noninteractive 67 dp image and 13 dp checked selector. Overlay a single
            // native checkbox so the whole cell remains one accessible touch and keyboard target.
            mark = new CheckBox(owner);
            mark.setButtonDrawable(null);
            mark.setOnCheckedChangeListener((button, checked) -> indicator.setChecked(checked));
            cell.addView(mark, -1, -1);
        } else {
            row.addView(visuals);
            mark = indicator;
            visuals.setOnClickListener(v -> mark.performClick());
            visuals.setFocusable(false);
        }
        mark.setContentDescription(owner.getString(R.string.dock_icon_option, index + 1));
        mark.setFocusable(true);
        return mark;
    }

    void close() {
        AlertDialog retired = visible;
        visible = null;
        if (retired != null) retired.dismiss();
    }

    private int dp(int value) {
        return Math.round(value * owner.getResources().getDisplayMetrics().density);
    }

    private boolean ready() {
        return alive() && (visible == null || !visible.isShowing());
    }

    private boolean alive() {
        return !owner.isFinishing() && !owner.isDestroyed();
    }
}
