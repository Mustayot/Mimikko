package com.android.launcher3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.TypedValue;
import android.view.View;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;

import java.util.Locale;
import java.util.function.IntConsumer;

/** M202 ThemeCircleView strip. Return to the chosen color on window focus, not on a color tap. */
final class SettingsThemePalette extends HorizontalScrollView {
    private final LinearLayout row;
    private int color = -1;
    private boolean reveal = true;

    SettingsThemePalette(Context context, int selected, boolean enabled, IntConsumer change) {
        super(context);
        setHorizontalScrollBarEnabled(false);
        row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        addView(row);
        int target = Math.round(48 * getResources().getDisplayMetrics().density);
        for (int i = 0; i < SettingsTheme.paletteSize(); i++) {
            final int index = i, hue = SettingsTheme.color(i);
            Button chip = new Chip(context, hue);
            chip.setContentDescription(context.getString(R.string.settings_theme_color_name,
                    String.format(Locale.ROOT, "#%06X", hue & 0xffffff)));
            chip.setEnabled(enabled);
            chip.setOnClickListener(v -> {
                if (chip.isEnabled() && chip.isAttachedToWindow() && chip.hasWindowFocus()) {
                    change.accept(index);
                }
            });
            row.addView(chip, new LinearLayout.LayoutParams(target, target));
        }
        select(selected);
        reveal = true; // Initial restoration may precede the first measured layout.
    }

    void select(int value) {
        reveal = false; // A tap changes the ring; only focus restoration requests a scroll.
        color = value;
        for (int i = 0; i < row.getChildCount(); i++) {
            View chip = row.getChildAt(i);
            chip.setSelected(i == color);
            chip.invalidate();
        }
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) {
            reveal = true;
            revealIfReady();
        }
    }

    @Override protected void onLayout(boolean changed, int l, int t, int r, int b) {
        super.onLayout(changed, l, t, r, b);
        revealIfReady();
    }

    private void revealIfReady() {
        if (!reveal || row == null || !isAttachedToWindow() || !hasWindowFocus()
                || color < 0 || color >= row.getChildCount()) return;
        View selected = row.getChildAt(color);
        if (selected.getWidth() == 0 || getWidth() == 0) return;
        // HorizontalScrollView clamps at the trailing edge, just like the donor.
        reveal = false;
        scrollTo((int) selected.getX(), 0);
    }

    private static final class Chip extends Button {
        private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final float density;

        Chip(Context context, int hue) {
            super(context);
            density = getResources().getDisplayMetrics().density;
            ink.setColor(hue);
            TypedValue selectable = new TypedValue();
            if (context.getTheme().resolveAttribute(android.R.attr.selectableItemBackgroundBorderless,
                    selectable, true)) setBackgroundResource(selectable.resourceId);
            setMinWidth(0);
            setMinHeight(0);
            setPadding(0, 0, 0, 0);
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float x = getWidth() / 2f, y = getHeight() / 2f;
            ink.setStyle(Paint.Style.FILL);
            canvas.drawCircle(x, y, (int) (10 * density), ink);
            if (isSelected()) {
                ink.setStyle(Paint.Style.STROKE);
                ink.setStrokeWidth(0.5f * density);
                canvas.drawCircle(x, y, (int) (12 * density), ink);
            }
        }
    }
}
