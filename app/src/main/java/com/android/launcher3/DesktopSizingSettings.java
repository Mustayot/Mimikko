package com.android.launcher3;

import android.app.Activity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.util.function.IntConsumer;

/** M163 workspace shape and independent size and label ranges. */
final class DesktopSizingSettings {
    private final Activity context;
    private final LauncherAppState app;
    private final View layout;
    private final TextView gridValue;
    private final DesktopGridPrompt grids;
    private final Slider iconSlider;
    private final Slider labelSlider;
    private DesktopIconSizing saved;
    private int icon;
    private int label;
    private boolean resumed;

    DesktopSizingSettings(Activity context, LinearLayout body) {
        this.context = context;
        app = LauncherAppState.getInstance(context);
        layout = context.getLayoutInflater().inflate(R.layout.desktop_grid_row, body, false);
        gridValue = layout.findViewById(R.id.desktop_grid_value);
        LayoutPreference.markAction(layout);
        grids = new DesktopGridPrompt(context, layout, app, this::updateGridRow);
        layout.setOnClickListener(view -> grids.open());
        Runnable gridStatus = this::updateGridRow;
        layout.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {
                app.desktopGridChange().observe(gridStatus);
                gridStatus.run();
            }

            @Override public void onViewDetachedFromWindow(View view) {
                app.desktopGridChange().unobserve(gridStatus);
                grids.close();
            }
        });
        updateGridRow();
        body.addView(layout);
        iconSlider = new Slider(body, R.string.desktop_sizing_icon, value -> icon = value);
        labelSlider = new Slider(body, R.string.desktop_sizing_labels, value -> label = value);
    }

    private void updateGridRow() {
        InvariantDeviceProfile grid = app.getInvariantDeviceProfile();
        String value = context.getString(R.string.desktop_grid_dimensions, grid.numRows, grid.numColumns);
        gridValue.setText(value);
        LayoutPreference.describe(layout, context.getString(R.string.desktop_grid_title),
                context.getString(R.string.desktop_grid_description), value);
        layout.setEnabled(app.desktopGridChange().canChoose());
        grids.invalidateIfChanged();
    }

    private final class Slider implements SeekBar.OnSeekBarChangeListener {
        final int caption;
        final IntConsumer changed;
        final SeekBar seek;
        final TextView summary;

        Slider(LinearLayout body, int caption, IntConsumer changed) {
            this.caption = caption;
            this.changed = changed;
            View row = context.getLayoutInflater().inflate(R.layout.desktop_sizing_slider, body, false);
            TextView title = row.findViewById(R.id.desktop_sizing_label);
            title.setText(caption);
            summary = row.findViewById(R.id.desktop_sizing_value);
            seek = row.findViewById(R.id.desktop_sizing_seekbar);
            // The two native rows share the same view ID. The visit supplies their separate values.
            seek.setSaveEnabled(false);
            seek.setMin(DesktopIconSizing.MIN);
            seek.setMax(DesktopIconSizing.MAX);
            seek.setOnSeekBarChangeListener(this);
            body.addView(row);
        }

        void display(int value) {
            seek.setProgress(value);
            updateSummary(value);
        }

        private void updateSummary(int value) {
            summary.setText(context.getString(R.string.desktop_sizing_percent, value));
            seek.setContentDescription(context.getString(R.string.desktop_sizing_summary,
                    context.getString(caption), value));
        }

        @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
            if (bar != seek || !fromUser || !resumed || !bar.isAttachedToWindow()
                    || !bar.hasWindowFocus() || !bar.isShown() || !bar.isEnabled()
                    || context.isFinishing() || context.isDestroyed()
                    || progress < DesktopIconSizing.MIN || progress > DesktopIconSizing.MAX) return;
            changed.accept(progress);
            updateSummary(progress);
        }

        @Override public void onStartTrackingTouch(SeekBar bar) {}
        @Override public void onStopTrackingTouch(SeekBar bar) {}
    }

    void resume() {
        if (resumed) return;
        saved = DesktopIconPreferences.read(context);
        icon = saved.iconPercent;
        label = saved.labelPercent;
        iconSlider.display(icon);
        labelSlider.display(label);
        resumed = true;
    }

    void saveChanges() {
        boolean wasResumed = resumed;
        resumed = false;
        grids.close(); // DesktopTools.onPause retires any grid prompt, even with no slider edits.
        if (!wasResumed) return;
        DesktopIconSizing selected = new DesktopIconSizing(icon, label);
        if (saved.equals(selected)) return;
        try {
            DesktopIconPreferences.write(context, saved, selected);
        } catch (RuntimeException unavailable) {
            // Keep normal Back/Home return. Do not retry an old draft or report a commit.
            Toast.makeText(context, R.string.desktop_sizing_save_failed, Toast.LENGTH_LONG).show();
        }
    }
}
