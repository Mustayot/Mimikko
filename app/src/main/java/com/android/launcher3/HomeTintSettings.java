package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Map;

/** M268 controls, scoped to the existing Home WARM bit. No cross-app overlay. */
final class HomeTintSettings {
    private static final String MODE = "mode";
    private static final String STRENGTH = "strength";
    private static final String DIM = "dim";
    private static final int[] LABELS = {R.string.tint_amber, R.string.tint_green,
            R.string.tint_slate, R.string.tint_sky};
    private static final int[] CARDS = {R.drawable.tint_card_u2, R.drawable.tint_card_u3,
            R.drawable.tint_card_u4, R.drawable.tint_card_u5};

    private final Activity owner;
    private final SharedPreferences prefs;
    private final LinearLayout body;
    private final View sample;
    private final Switch enabled;
    private final boolean original;
    private final RadioButton[] choices = new RadioButton[LABELS.length];
    private final FrameLayout[] frames = new FrameLayout[LABELS.length];
    private final Slider strength, dim;
    private AlertDialog help;
    private boolean closed;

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

    HomeTintSettings(Activity owner, LinearLayout body) {
        this.owner = owner;
        this.body = body;
        prefs = prefs(owner);
        original = owner.getResources().getBoolean(R.bool.launcher_settings_original_art);
        View info = owner.findViewById(R.id.launcher_tint_help);
        info.setVisibility(View.VISIBLE);
        info.setOnClickListener(v -> showHelp());

        body.setBackgroundColor(0xffffffff);
        body.setPadding(dp(16), 0, dp(16), dp(8));
        enabled = new Switch(owner);
        enabled.setText(R.string.tint_title);
        enabled.setTextColor(0xff333333);
        enabled.setTextSize(13);
        enabled.setMinimumHeight(dp(48));
        enabled.setOnClickListener(view -> {
            if (!alive()) return;
            try {
                new DesktopStore(owner).setHomeTint(enabled.isChecked());
            } catch (RuntimeException unavailable) {
                enabled.setChecked(!enabled.isChecked());
                Toast.makeText(owner, R.string.tool_failed, Toast.LENGTH_LONG).show();
            }
        });
        body.addView(enabled);
        label(R.string.tint_scope, true);
        label(R.string.tint_temperature, false);
        label(R.string.tint_temperature_summary, true);

        for (int i = 0; i < choices.length; i += 2) {
            LinearLayout row = new LinearLayout(owner);
            row.setPadding(0, dp(4), 0, 0);
            addChoice(row, i);
            addChoice(row, i + 1);
            body.addView(row);
        }
        strength = new Slider(STRENGTH, R.string.tint_strength);
        dim = new Slider(DIM, R.string.tint_dim);
        // Keep the existing local preview below the original controls, even while off.
        label(R.string.tint_preview, true);
        sample = new View(owner);
        sample.setBackgroundColor(0xffffffff);
        sample.setMinimumHeight(dp(48));
        body.addView(sample);
    }

    void resume() {
        if (!alive()) return;
        enabled.setChecked((DesktopStore.flags(owner) & DesktopSnapshot.WARM) != 0);
        HomeTint tint = read(prefs);
        select(tint.mode);
        strength.display(HomeTint.progress(tint.strength));
        dim.display(HomeTint.progress(tint.dim));
        sample.setForeground(layer(owner));
    }

    private boolean alive() {
        return !closed && !owner.isFinishing() && !owner.isDestroyed();
    }

    private void showHelp() {
        if (!alive() || (help != null && help.isShowing())) return;
        help = new AlertDialog.Builder(owner).setTitle(R.string.tint_help_title)
                .setMessage(R.string.tint_help_body)
                .setPositiveButton(R.string.tint_help_ok, null).show();
    }

    void close() {
        closed = true;
        if (help != null) help.dismiss();
    }

    private TextView label(int text, boolean summary) {
        TextView view = new TextView(owner);
        view.setText(text);
        view.setTextSize(summary ? 11 : 13);
        view.setTextColor(summary ? 0xff666666 : 0xff333333);
        if (!summary) view.setPadding(0, dp(10), 0, 0);
        body.addView(view);
        return view;
    }

    private void addChoice(LinearLayout row, int mode) {
        FrameLayout frame = new FrameLayout(owner);
        frames[mode] = frame;
        RadioButton option = new RadioButton(owner);
        choices[mode] = option;
        option.setText(LABELS[mode]);
        option.setTextSize(14);
        option.setMinimumHeight(dp(48));
        if (original) {
            // fu + TempModeAdapter: selection tints the outer al stroke, not the artwork.
            frame.setBackgroundResource(R.drawable.tint_frame);
            int inset = Math.round(3.3f * owner.getResources().getDisplayMetrics().density);
            frame.setPadding(inset, inset, inset, inset);
            option.setButtonDrawable((Drawable) null);
            option.setBackgroundResource(CARDS[mode]);
            option.setTextColor(0xffffffff);
            option.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            option.setPaddingRelative(dp(13), 0, dp(4), 0);
            option.addOnLayoutChangeListener((v, l, t, r, b, oldL, oldT, oldR, oldB) -> {
                if (r - l != oldR - oldL) {
                    int height = (int) ((r - l + 2 * inset) * 0.3233533f);
                    option.setMinimumHeight(Math.max(dp(48), height - 2 * inset));
                }
            });
        }
        option.setOnClickListener(view -> {
            if (!alive()) return;
            prefs.edit().putInt(MODE, mode).apply();
            select(mode);
            sample.setForeground(layer(owner));
        });
        frame.addView(option, new FrameLayout.LayoutParams(-1, -2));
        LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(0, -2, 1f);
        if (mode % 2 != 0) size.setMarginStart(dp(4));
        row.addView(frame, size);
    }

    private void select(int mode) {
        for (int i = 0; i < choices.length; i++) {
            boolean checked = i == mode;
            choices[i].setChecked(checked);
            if (original) {
                frames[i].setSelected(checked);
                frames[i].getBackground().mutate().setTint(checked ? HomeTint.accent(i) : 0);
            } else {
                choices[i].setBackgroundColor(checked ? HomeTint.accent(i) : 0xfff2f2f2);
                choices[i].setTextColor(checked && i == 2 ? 0xffffffff : 0xff181818);
            }
        }
    }

    private final class Slider implements SeekBar.OnSeekBarChangeListener {
        final String key;
        final String name;
        final TextView title;
        final SeekBar bar;

        Slider(String key, int text) {
            this.key = key;
            name = owner.getString(text);
            title = label(text, false);
            bar = new SeekBar(owner);
            bar.setMax(100);
            bar.setMinimumHeight(dp(48));
            bar.setContentDescription(name);
            bar.setOnSeekBarChangeListener(this);
            body.addView(bar);
        }

        void display(int progress) {
            bar.setProgress(progress);
            title.setText(owner.getString(R.string.tint_percent, name, progress));
        }

        @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
            if (!fromUser || !alive()) return;
            title.setText(owner.getString(R.string.tint_percent, name, progress));
            prefs.edit().putFloat(key, HomeTint.fraction(progress)).apply();
            sample.setForeground(layer(owner));
        }
        @Override public void onStartTrackingTouch(SeekBar bar) {}
        @Override public void onStopTrackingTouch(SeekBar bar) {}
    }

    private int dp(int value) {
        return Math.round(value * owner.getResources().getDisplayMetrics().density);
    }
}
