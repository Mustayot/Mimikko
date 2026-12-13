package com.android.launcher3;

import android.content.Context;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

import java.util.function.IntConsumer;

/** M163's two visual ranges. The grid row is informative; it is not a resize action. */
final class DesktopSizingSettings {
    private final Context context;
    private DesktopIconSizing saved;
    private int icon;
    private int label;

    DesktopSizingSettings(Context context, LinearLayout body) {
        this.context = context;
        saved = DesktopIconPreferences.read(context);
        icon = saved.iconPercent;
        label = saved.labelPercent;

        InvariantDeviceProfile grid = LauncherAppState.getIDP(context);
        TextView layout = new TextView(context);
        layout.setText(context.getString(R.string.desktop_sizing_grid, grid.numRows, grid.numColumns));
        body.addView(layout);
        addSlider(body, R.string.desktop_sizing_icon, icon, value -> icon = value);
        addSlider(body, R.string.desktop_sizing_labels, label, value -> label = value);
    }

    private void addSlider(LinearLayout body, int labelId, int value, IntConsumer changed) {
        TextView summary = new TextView(context);
        SeekBar slider = new SeekBar(context);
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
        body.addView(summary);
        body.addView(slider);
    }

    private void setSummary(TextView summary, SeekBar slider, int labelRes, int value) {
        String text = context.getString(R.string.desktop_sizing_summary, context.getString(labelRes), value);
        summary.setText(text);
        slider.setContentDescription(text);
    }

    void saveChanges() {
        DesktopIconSizing selected = new DesktopIconSizing(icon, label);
        if (saved.equals(selected)) return;
        DesktopIconPreferences.write(context, selected);
        saved = selected;
    }
}
