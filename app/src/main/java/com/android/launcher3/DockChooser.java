package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.view.Gravity;
import android.view.View;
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
        DockIcons images = DockButton.artwork(owner, prefs);
        if (images != null) {
            show(images, false);
            return;
        }
        visible = new AlertDialog.Builder(owner)
                .setTitle(R.string.dock_icon_title)
                .setMessage(R.string.dock_icon_input)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    if (dialog == visible && alive()) pickLocalSample.run();
                }).show();
    }

    // Only a new document import needs to store the artwork. Opening Settings never does.
    void show(DockIcons images) {
        show(images, true);
    }

    private void show(DockIcons images, boolean importing) {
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
                Bitmap bitmap = DockButton.decode(images, icon);
                if (bitmap == null) {
                    Toast.makeText(owner, R.string.dock_icon_invalid, Toast.LENGTH_LONG).show();
                    return;
                }
                cells[j] = addOption(row, bitmap, j);
                cells[j].setChecked(draft.current() == icon);
                cells[j].setOnClickListener(v -> {
                    draft.select(icon);
                    for (int k = 0; k < choices.length; k++) {
                        cells[k].setChecked(choices[k] == draft.current());
                    }
                });
            }
        }
        ScrollView scroll = new ScrollView(owner);
        scroll.addView(grid);
        visible = new AlertDialog.Builder(owner)
                .setTitle(R.string.dock_icon_title)
                .setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    if (dialog == visible && alive()) {
                        draft.confirm(icon -> DockButton.save(prefs, importing ? images : null, icon));
                    }
                }).setOnDismissListener(dialog -> draft.cancel()).show();
    }

    private CheckBox addOption(LinearLayout row, Bitmap bitmap, int index) {
        CheckBox mark = new CheckBox(owner);
        mark.setContentDescription(owner.getString(R.string.dock_icon_option, index + 1));
        mark.setFocusable(true);
        if (owner.getResources().getBoolean(R.bool.launcher_settings_original_art)) {
            FrameLayout cell = new FrameLayout(owner);
            row.addView(cell, new LinearLayout.LayoutParams(0, -2, 1));
            View visuals = owner.getLayoutInflater().inflate(R.layout.launcher_dock_choice, cell, false);
            visuals.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            ImageView art = visuals.findViewById(R.id.launcher_dock_art);
            CheckBox indicator = visuals.findViewById(R.id.launcher_dock_indicator);
            art.setImageBitmap(bitmap);
            indicator.setButtonTintList(null);
            cell.addView(visuals);
            // Keep ft's noninteractive 67 dp image and 13 dp checked selector. Overlay a single
            // native checkbox so the whole cell remains one accessible touch and keyboard target.
            mark.setButtonDrawable(null);
            mark.setOnCheckedChangeListener((button, checked) -> indicator.setChecked(checked));
            cell.addView(mark, -1, -1);
            return mark;
        }

        LinearLayout option = new LinearLayout(owner);
        option.setGravity(Gravity.CENTER_HORIZONTAL);
        option.setPaddingRelative(dp(8), dp(4), 0, dp(4));
        row.addView(option, new LinearLayout.LayoutParams(0, -2, 1));
        ImageView image = new ImageView(owner);
        image.setImageBitmap(bitmap);
        image.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        option.addView(image, dp(67), dp(67));

        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(dp(30), dp(48));
        params.setMarginStart(dp(10));
        option.addView(mark, params);
        option.setOnClickListener(v -> mark.performClick());
        option.setFocusable(false);
        option.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        return mark;
    }

    void close() {
        if (visible != null) visible.dismiss();
        visible = null;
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
