package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Locale;

/** The reachable local adaptation of M164; no global overlay capability is requested. */
final class FloatingControlSettings {
    private final Context context;
    private final SharedPreferences prefs;
    private final Button preview;
    private final Swatch[] swatches = new Swatch[FloatingControlColors.count()];
    private boolean rebinding;
    private int color;

    static void bind(Context context, LinearLayout parent) {
        parent.addView(new FloatingControlSettings(context).controls());
    }

    private FloatingControlSettings(Context context) {
        this.context = context;
        prefs = FloatingControlAppearance.prefs(context);
        preview = new Button(context);
        preview.setText(R.string.floating_tools_short);
        preview.setAllCaps(false);
        preview.setAutoSizeTextTypeUniformWithConfiguration(10, 14, 1, TypedValue.COMPLEX_UNIT_SP);
        preview.setClickable(false);
        preview.setFocusable(false);
        preview.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    private View controls() {
        LinearLayout body = new LinearLayout(context);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(12), dp(8), dp(12), dp(8));

        Switch enabled = new Switch(context);
        enabled.setText(R.string.floating_settings_enable);
        enabled.setMinimumHeight(dp(48));
        enabled.setChecked((DesktopStore.flags(context) & DesktopSnapshot.FLOAT) != 0);
        enabled.setOnCheckedChangeListener((button, checked) -> {
            if (rebinding) return;
            try {
                new DesktopStore(context).setFloatingControl(checked);
            } catch (RuntimeException unavailable) {
                rebinding = true;
                try {
                    enabled.setChecked(!checked);
                } finally {
                    rebinding = false;
                }
                Toast.makeText(context, R.string.tool_failed, Toast.LENGTH_LONG).show();
            }
        });
        body.addView(enabled);

        TextView scope = new TextView(context);
        scope.setText(R.string.floating_settings_scope);
        body.addView(scope);

        Switch assistant = new Switch(context);
        assistant.setText(R.string.floating_assistant_actions);
        assistant.setMinimumHeight(dp(48));
        assistant.setChecked(FloatingControlAppearance.assistantActions(prefs));
        assistant.setOnCheckedChangeListener((button, checked) -> {
            FloatingControlAppearance.selectActions(prefs, checked);
            refreshPreviewLabel();
        });
        body.addView(assistant);
        TextView assistantHint = new TextView(context);
        assistantHint.setText(R.string.floating_assistant_actions_hint);
        body.addView(assistantHint);
        refreshPreviewLabel();

        LinearLayout.LayoutParams sample = new LinearLayout.LayoutParams(dp(56), dp(56));
        sample.gravity = Gravity.CENTER_HORIZONTAL;
        sample.topMargin = dp(20);
        sample.bottomMargin = dp(20);
        body.addView(preview, sample);

        TextView colors = new TextView(context);
        colors.setText(R.string.floating_settings_color);
        LauncherSettingsMenu.markHeading(colors);
        body.addView(colors);

        LinearLayout row = new LinearLayout(context);
        for (int i = 0; i < swatches.length; i++) {
            int tint = FloatingControlColors.at(i);
            Swatch swatch = new Swatch(context, tint);
            swatch.setContentDescription(context.getString(R.string.floating_settings_swatch,
                    i + 1, swatches.length, String.format(Locale.ROOT, "#%06X", tint & 0xffffff)));
            swatch.setOnClickListener(view -> {
                FloatingControlAppearance.select(prefs, tint);
                refresh();
            });
            swatches[i] = swatch;
            row.addView(swatch, dp(48), dp(48));
        }
        HorizontalScrollView rail = new HorizontalScrollView(context);
        rail.setHorizontalScrollBarEnabled(false);
        rail.addView(row);
        body.addView(rail);
        refresh();

        return body;
    }

    private void refreshPreviewLabel() {
        preview.setText(FloatingControlAppearance.assistantActions(prefs)
                ? R.string.floating_proxy_assistant : R.string.floating_tools_short);
    }

    private void refresh() {
        int selected = FloatingControlAppearance.read(prefs);
        if (color == selected) return;
        color = selected;
        FloatingControlAppearance.paint(preview, color);
        for (int i = 0; i < swatches.length; i++) {
            swatches[i].setChecked(FloatingControlColors.at(i) == color);
            swatches[i].invalidate();
        }
    }

    private int dp(int dip) {
        return Math.round(dip * context.getResources().getDisplayMetrics().density);
    }

    private static final class Swatch extends RadioButton {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final float density;

        Swatch(Context context, int color) {
            super(context);
            setButtonDrawable((Drawable) null);
            setFocusable(true);
            density = getResources().getDisplayMetrics().density;
            paint.setColor(color);
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float x = getWidth() * .5f;
            float y = getHeight() * .5f;
            paint.setStyle(Paint.Style.FILL);
            canvas.drawCircle(x, y, 10 * density, paint);
            if (isChecked()) {
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(.5f * density);
                canvas.drawCircle(x, y, 12 * density, paint);
            }
        }
    }
}
