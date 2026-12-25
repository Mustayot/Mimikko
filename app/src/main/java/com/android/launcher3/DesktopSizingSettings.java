package com.android.launcher3;

import android.app.Activity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

import java.util.function.IntConsumer;

/** M163 workspace shape and independent size and label ranges. */
final class DesktopSizingSettings {
    private final Activity context;
    private final LauncherAppState app;
    private final View layout;
    private final TextView gridValue;
    private final DesktopGridPrompt grids;
    private DesktopIconSizing saved;
    private int icon;
    private int label;

    DesktopSizingSettings(Activity context, LinearLayout body) {
        this.context = context;
        app = LauncherAppState.getInstance(context);
        saved = DesktopIconPreferences.read(context);
        icon = saved.iconPercent;
        label = saved.labelPercent;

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
        addSlider(body, R.string.desktop_sizing_icon, icon, value -> icon = value);
        addSlider(body, R.string.desktop_sizing_labels, label, value -> label = value);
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

    private void addSlider(LinearLayout body, int labelId, int value, IntConsumer changed) {
        View row = context.getLayoutInflater().inflate(R.layout.desktop_sizing_slider, body, false);
        TextView title = row.findViewById(R.id.desktop_sizing_label);
        title.setText(labelId);
        TextView summary = row.findViewById(R.id.desktop_sizing_value);
        SeekBar slider = row.findViewById(R.id.desktop_sizing_seekbar);
        // Both rows inflate the same SeekBar ID. Restore each value from its own preference.
        slider.setSaveEnabled(false);
        slider.setMin(DesktopIconSizing.MIN);
        slider.setMax(DesktopIconSizing.MAX);
        slider.setProgress(value);
        setSummary(summary, slider, labelId, value);
        slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                changed.accept(progress);
                setSummary(summary, slider, labelId, progress);
            }

            @Override public void onStartTrackingTouch(SeekBar bar) {}
            @Override public void onStopTrackingTouch(SeekBar bar) {}
        });
        body.addView(row);
    }

    private void setSummary(TextView summary, SeekBar slider, int labelRes, int value) {
        String text = context.getString(R.string.desktop_sizing_summary, context.getString(labelRes), value);
        summary.setText(context.getString(R.string.desktop_sizing_percent, value));
        slider.setContentDescription(text);
    }

    void saveChanges() {
        grids.close(); // DesktopTools.onPause retires any grid prompt, even with no slider edits.
        DesktopIconSizing selected = new DesktopIconSizing(icon, label);
        if (saved.equals(selected)) return;
        DesktopIconPreferences.write(context, saved, selected);
        saved = selected;
    }
}
