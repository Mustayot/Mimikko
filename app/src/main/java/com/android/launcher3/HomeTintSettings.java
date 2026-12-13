package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Map;

/** The existing Home-only WARM switch gates rendering. No overlay window or device brightness. */
final class HomeTintSettings {
    private static final String MODE = "mode";
    private static final String STRENGTH = "strength";
    private static final String DIM = "dim";
    private static final int[] LABELS = {R.string.tint_amber, R.string.tint_green,
            R.string.tint_slate, R.string.tint_sky};

    private final Context context;
    private final SharedPreferences prefs;
    private final LinearLayout body;
    private final View sample;
    private final RadioButton[] choices = new RadioButton[LABELS.length];

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("home_tint", Context.MODE_PRIVATE);
    }

    private static HomeTint read(SharedPreferences prefs) {
        Map<String, ?> values = prefs.getAll();
        return HomeTint.from(values.get(MODE), values.get(STRENGTH), values.get(DIM));
    }

    static Drawable layer(Context context) {
        HomeTint tint = read(prefs(context));
        return new LayerDrawable(new Drawable[] {
                new ColorDrawable(tint.color()), new ColorDrawable(tint.mask())});
    }

    static void open(Context context) {
        new HomeTintSettings(context).show();
    }

    private HomeTintSettings(Context context) {
        this.context = context;
        prefs = prefs(context);
        body = new LinearLayout(context);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(16), dp(8), dp(16), dp(8));
        sample = new View(context);
        sample.setBackgroundColor(0xffffffff);
        sample.setMinimumHeight(dp(48));
        sample.setForeground(layer(context));
    }

    private void show() {
        Switch enabled = new Switch(context);
        enabled.setText(R.string.style_warm);
        enabled.setMinimumHeight(dp(48));
        enabled.setChecked((DesktopStore.flags(context) & DesktopSnapshot.WARM) != 0);
        enabled.setOnClickListener(view -> {
            try {
                new DesktopStore(context).setHomeTint(enabled.isChecked());
            } catch (RuntimeException unavailable) {
                enabled.setChecked(!enabled.isChecked());
                Toast.makeText(context, R.string.tool_failed, Toast.LENGTH_LONG).show();
            }
        });
        body.addView(enabled);
        TextView description = new TextView(context);
        description.setText(R.string.tint_preview);
        body.addView(description);
        body.addView(sample);

        HomeTint tint = read(prefs);
        for (int i = 0; i < choices.length; i += 2) {
            LinearLayout row = new LinearLayout(context);
            row.setPadding(0, dp(4), 0, 0);
            addChoice(row, i);
            addChoice(row, i + 1);
            body.addView(row);
        }
        select(tint.mode);
        slider(STRENGTH, R.string.tint_strength, tint.strength);
        slider(DIM, R.string.tint_dim, tint.dim);
        ScrollView scroll = new ScrollView(context);
        scroll.addView(body);
        new AlertDialog.Builder(context).setTitle(R.string.tint_title).setView(scroll)
                .setPositiveButton(android.R.string.ok, null).show();
    }

    private void addChoice(LinearLayout row, int mode) {
        RadioButton option = new RadioButton(context);
        option.setText(LABELS[mode]);
        option.setMinimumHeight(dp(48));
        option.setOnClickListener(view -> {
            prefs.edit().putInt(MODE, mode).apply();
            select(mode);
            sample.setForeground(layer(context));
        });
        choices[mode] = option;
        LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(0, -2, 1f);
        if (mode % 2 != 0) size.setMarginStart(dp(4));
        row.addView(option, size);
    }

    private void select(int mode) {
        for (int i = 0; i < choices.length; i++) {
            choices[i].setChecked(i == mode);
            choices[i].setBackgroundColor(i == mode ? HomeTint.accent(i) : 0xfff2f2f2);
            choices[i].setTextColor(i == mode && i == 2 ? 0xffffffff : 0xff181818);
        }
    }

    private void slider(String key, int label, float value) {
        TextView title = new TextView(context);
        SeekBar bar = new SeekBar(context);
        bar.setMax(100);
        bar.setProgress(HomeTint.progress(value));
        bar.setMinimumHeight(dp(48));
        bar.setContentDescription(context.getString(label));
        title.setText(context.getString(R.string.tint_percent, context.getString(label), bar.getProgress()));
        bar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                if (!fromUser) return;
                title.setText(context.getString(R.string.tint_percent, context.getString(label), progress));
                prefs.edit().putFloat(key, HomeTint.fraction(progress)).apply();
                sample.setForeground(layer(context));
            }
            @Override public void onStartTrackingTouch(SeekBar bar) {}
            @Override public void onStopTrackingTouch(SeekBar bar) {}
        });
        body.addView(title);
        body.addView(bar);
    }

    private int dp(int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }
}
