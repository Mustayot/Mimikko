package com.android.launcher3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.MotionEvent;
import android.view.View;

import java.util.Arrays;
import java.util.function.Consumer;

/** Nine local targets; sample movement history and never retain a drawn secret after release. */
final class HiddenPatternView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final char[] trace = new char[9];
    private final Consumer<char[]> finish;
    private int count, used, pointer = -1;

    HiddenPatternView(Context context, Consumer<char[]> finish) {
        super(context);
        this.finish = finish;
    }

    private float cell() {
        return Math.min(getWidth(), getHeight()) / 3f;
    }

    private float centerX(int index) {
        return (getWidth() - 3 * cell()) / 2f + (index % 3 + .5f) * cell();
    }

    private float centerY(int index) {
        return (getHeight() - 3 * cell()) / 2f + (index / 3 + .5f) * cell();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float step = cell();
        paint.setColor(Color.WHITE);
        float density = getResources().getDisplayMetrics().density;
        paint.setStrokeWidth(density);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeCap(Paint.Cap.ROUND);
        for (int i = 1; i < count; i++) {
            int a = trace[i - 1] - '1';
            int b = trace[i] - '1';
            canvas.drawLine(centerX(a), centerY(a), centerX(b), centerY(b), paint);
        }
        for (int i = 0; i < 9; i++) {
            paint.setStyle(Paint.Style.STROKE);
            canvas.drawCircle(centerX(i), centerY(i), Math.min(20 * density, step * .30f), paint);
            if ((used & (1 << i)) != 0) {
                paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(centerX(i), centerY(i), Math.min(3 * density, step * .10f), paint);
            }
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (!isEnabled()) return false;
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                reset();
                pointer = event.getPointerId(0);
                getParent().requestDisallowInterceptTouchEvent(true);
                capture(event.getX(0), event.getY(0));
                return true;
            case MotionEvent.ACTION_MOVE:
                int index = event.findPointerIndex(pointer);
                if (index >= 0) {
                    for (int i = 0; i < event.getHistorySize(); i++) {
                        capture(event.getHistoricalX(index, i), event.getHistoricalY(index, i));
                    }
                    capture(event.getX(index), event.getY(index));
                }
                return true;
            case MotionEvent.ACTION_UP:
                char[] code = count == 0 ? null : Arrays.copyOf(trace, count);
                reset();
                if (code != null) {
                    performClick();
                    finish.accept(code);
                }
                return true;
            case MotionEvent.ACTION_POINTER_DOWN:
            case MotionEvent.ACTION_CANCEL:
                reset();
                return true;
            default:
                return true;
        }
    }

    @Override protected void onDetachedFromWindow() {
        reset();
        super.onDetachedFromWindow();
    }

    @Override public boolean performClick() {
        return super.performClick();
    }

    private void capture(float x, float y) {
        float radius = cell() * .31f;
        for (int i = 0; i < 9; i++) {
            int bit = 1 << i;
            if ((used & bit) != 0 || Math.abs(x - centerX(i)) >= radius
                    || Math.abs(y - centerY(i)) >= radius) continue;
            int previous = count;
            count = HiddenPatternPath.append(trace, count, (char) ('1' + i));
            for (int added = previous; added < count; added++) {
                used |= 1 << (trace[added] - '1');
            }
            invalidate();
            break;
        }
    }

    private void reset() {
        pointer = -1;
        used = count = 0;
        Arrays.fill(trace, '\0');
        invalidate();
    }
}
