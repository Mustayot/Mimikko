package org.mimikko.launcher.planner;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.widget.TextClock;

/** Preserve platform time, locale, accessibility and time zone updates behind M222's dial. */
public final class AlarmClockView extends TextClock {
    private final AlarmDial dial = new AlarmDial();
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final int accent;
    private boolean visible;
    private long epoch;

    public AlarmClockView(Context context, AttributeSet attrs) {
        super(context, attrs);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeWidth(2);
        TypedArray theme = context.obtainStyledAttributes(new int[]{android.R.attr.colorAccent});
        try {
            accent = theme.getColor(0, getCurrentTextColor());
        } finally {
            theme.recycle();
        }
    }

    @Override public void onVisibilityAggregated(boolean shown) {
        super.onVisibilityAggregated(shown);
        if (shown && !visible) epoch = SystemClock.uptimeMillis();
        visible = shown;
        if (shown) invalidate();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        float scale = Math.min(getWidth(), getHeight()) / 260f;
        // Narrow layouts and large fonts keep the accessible clock without drawing over it.
        if (getLayout() != null && getLayout().getLineCount() == 1
                && AlarmDial.fits(getLayout().getLineWidth(0), getLayout().getHeight(), scale)) {
            boolean moving = visible && hasWindowFocus() && ValueAnimator.areAnimatorsEnabled();
            dial.frame(moving ? SystemClock.uptimeMillis() - epoch : 0);
            int saved = canvas.save();
            canvas.translate(getWidth() * .5f, getHeight() * .5f);
            canvas.scale(scale, scale);
            paint.setColor(getCurrentTextColor());
            canvas.drawLines(dial.lines, paint);
            paint.setColor(accent);
            canvas.drawCircle(dial.dotX, dial.dotY, AlarmDial.DOT, paint);
            canvas.restoreToCount(saved);
            if (moving) postInvalidateOnAnimation();
        }
        super.onDraw(canvas);
    }
}
