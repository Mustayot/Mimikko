package org.mimikko.launcher.assistant;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.function.IntConsumer;

/** L3 M309 SideLetterBar positions. A scrub moves only the browse list, never selects a city. */
final class WeatherCityRail extends View {
    private static final int COUNT = 28; // Location, popular and every letter (including gaps).
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final String[] labels = new String[COUNT];
    private final IntConsumer jump;
    private final TextView overlay;
    private int pointer = -1;
    private int selected = -1;

    WeatherCityRail(Context context, TextView overlay, IntConsumer jump) {
        super(context);
        this.overlay = overlay;
        this.jump = jump;
        labels[0] = context.getString(R.string.weather_city_rail_location);
        labels[1] = context.getString(R.string.weather_city_rail_hot);
        for (int i = 2; i < COUNT; i++) labels[i] = String.valueOf((char) ('A' + i - 2));
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, 12,
                getResources().getDisplayMetrics()));
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        overlay.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        overlay.setGravity(Gravity.CENTER);
        overlay.setTextColor(0xffffffff);
        overlay.setTypeface(Typeface.DEFAULT_BOLD);
        overlay.setTextSize(48);
        overlay.setVisibility(GONE);
        GradientDrawable background = new GradientDrawable();
        background.setColor(0xcc646464);
        background.setCornerRadius(8 * getResources().getDisplayMetrics().density);
        overlay.setBackground(background);
    }

    boolean fits(int height, int width) {
        AccessibilityManager accessibility = getContext().getSystemService(AccessibilityManager.class);
        return height / COUNT >= Math.ceil(paint.getTextSize())
                && Math.max(paint.measureText(labels[0]), paint.measureText(labels[1])) <= width
                && (accessibility == null || !accessibility.isEnabled());
    }

    @Override protected void onDraw(Canvas canvas) {
        int step = getHeight() / COUNT;
        for (int i = 0; i < COUNT; i++) {
            paint.setColor(i == selected ? 0xff5c5c5c : 0xff8c8c8c);
            canvas.drawText(labels[i], getWidth() / 2f, (i + 1) * step, paint);
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            cancel();
            pointer = event.getPointerId(0);
        }
        if (pointer < 0) return false;
        if ((action != MotionEvent.ACTION_DOWN && action != MotionEvent.ACTION_MOVE)
                || event.getPointerCount() != 1 || event.getPointerId(0) != pointer
                || !isShown() || !hasWindowFocus()) {
            cancel();
            return true;
        }
        float y = event.getY();
        int height = getHeight();
        if (y >= 0 && y < height) {
            int slot = (int) (y / height * COUNT);
            if (slot < COUNT && slot != selected) {
                selected = slot;
                overlay.setText(labels[slot]);
                overlay.setVisibility(VISIBLE);
                invalidate();
                jump.accept(slot);
            }
        }
        return true;
    }

    void cancel() {
        pointer = -1;
        if (selected < 0) return;
        selected = -1;
        overlay.setVisibility(GONE);
        invalidate();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (!focused) cancel();
    }

    @Override protected void onDetachedFromWindow() {
        cancel();
        super.onDetachedFromWindow();
    }
}
