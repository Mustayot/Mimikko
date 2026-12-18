package com.android.launcher3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Ordinary M84 foreground controls inside the already secured Hidden Apps window. */
final class HiddenGateChrome {
    // The original used blurred wallpaper. Keep contrast without reading or
    // copying anything behind this window, including user imagery.
    static final int BACKDROP = 0xff292a33;

    private HiddenGateChrome() { }

    static TextView label(Context context, int text) {
        TextView label = new TextView(context);
        label.setText(text);
        label.setTextColor(Color.WHITE);
        label.setTextSize(14);
        label.setGravity(Gravity.CENTER);
        label.setPadding(0, dp(context, 4), 0, dp(context, 4));
        label.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        return label;
    }

    static LinearLayout actionStrip(Context context, boolean pair) {
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER);
        row.setOrientation(pair && context.getResources().getConfiguration().fontScale <= 1.3f
                && context.getResources().getConfiguration().screenWidthDp >= 300
                ? LinearLayout.HORIZONTAL : LinearLayout.VERTICAL);
        return row;
    }

    static Button action(Context context, int text) {
        Button key = new Button(context, null, android.R.attr.borderlessButtonStyle);
        key.setText(text);
        key.setTextSize(14);
        key.setTextColor(Color.WHITE);
        key.setAllCaps(false);
        key.setMinWidth(dp(context, HiddenGateGeometry.ACTION_MIN_DP));
        key.setMinHeight(dp(context, HiddenGateGeometry.MIN_TARGET_DP));
        return key;
    }

    static void addAction(LinearLayout parent, Button button) {
        LinearLayout.LayoutParams slot = parent.getOrientation() == LinearLayout.HORIZONTAL
                ? new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1)
                : new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slot.gravity = Gravity.CENTER_HORIZONTAL;
        parent.addView(button, slot);
    }

    static final class Dots extends View {
        private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
        private int count;

        Dots(Context context) {
            super(context);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
            setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(context, HiddenGateGeometry.DOT_ROW_DP)));
            count(0);
        }

        void count(int value) {
            count = HiddenGateGeometry.dotCount(value);
            setContentDescription(getContext().getString(R.string.hider_mask, count));
            invalidate();
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float stroke = dp(getContext(), HiddenGateGeometry.EDGE_STROKE_DP);
            float radius = dp(getContext(), HiddenGateGeometry.DOT_DIAMETER_DP) / 2f;
            ink.setColor(Color.WHITE);
            ink.setStrokeWidth(stroke);
            for (int i = 0; i < HiddenGateGeometry.PIN_DOTS; i++) {
                boolean filled = i < count;
                ink.setStyle(filled ? Paint.Style.FILL : Paint.Style.STROKE);
                canvas.drawCircle(HiddenGateGeometry.dotCenter(i, getWidth()),
                        getHeight() / 2f, filled ? radius : radius - stroke / 2, ink);
            }
        }
    }

    static final class Keypad extends LinearLayout {
        Keypad(Context context) {
            super(context);
            setOrientation(VERTICAL);
        }

        @Override protected void onMeasure(int width, int height) {
            Context context = getContext();
            int min = dp(context, HiddenGateGeometry.MIN_TARGET_DP);
            int viewport = MeasureSpec.getMode(width) == MeasureSpec.UNSPECIFIED
                    ? dp(context, 280) : MeasureSpec.getSize(width);
            int padWidth = HiddenGateGeometry.keypadWidth(viewport, min, dp(context, 280));
            int rowHeight = HiddenGateGeometry.keypadRow(padWidth, min,
                    Math.round(dp(context, 38) * getResources().getConfiguration().fontScale));
            for (int row = 0; row < getChildCount(); row++) {
                getChildAt(row).getLayoutParams().height = rowHeight;
            }
            super.onMeasure(MeasureSpec.makeMeasureSpec(padWidth, MeasureSpec.EXACTLY), height);
        }
    }

    static final class Key extends Button {
        private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final boolean erase;

        Key(Context context, boolean erase) {
            super(context, null, android.R.attr.borderlessButtonStyle);
            this.erase = erase;
            setGravity(Gravity.CENTER);
            setPadding(0, 0, 0, 0);
            setTextSize(HiddenGateGeometry.KEY_LABEL_SP);
            setTextColor(Color.WHITE);
            setAllCaps(false);
            if (erase) {
                setContentDescription(context.getText(R.string.hider_delete_digit));
                setTooltipText(context.getText(R.string.hider_delete_digit));
            }
        }

        @Override protected void onDraw(Canvas canvas) {
            float x = getWidth() / 2f;
            float y = getHeight() / 2f;
            ink.setColor(Color.WHITE);
            ink.setStyle(Paint.Style.STROKE);
            ink.setStrokeWidth(dp(getContext(), HiddenGateGeometry.EDGE_STROKE_DP));
            ink.setStrokeCap(Paint.Cap.ROUND);
            if (erase) {
                float r = dp(getContext(), 6);
                canvas.drawLine(x - r, y - r, x + r, y + r, ink);
                canvas.drawLine(x + r, y - r, x - r, y + r, ink);
            } else {
                float r = Math.min(dp(getContext(), HiddenGateGeometry.KEY_DIAMETER_DP) / 2f,
                        Math.min(x, y) - 1);
                // A magnified glyph must remain legible, not intersect the ring.
                if (r > 0 && getTextSize() * 0.60f < r) canvas.drawCircle(x, y, r, ink);
            }
            super.onDraw(canvas);
        }
    }

    private static int dp(Context context, int amount) {
        return Math.round(amount * context.getResources().getDisplayMetrics().density);
    }
}
