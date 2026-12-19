package com.android.launcher3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.widget.CheckBox;

/** Ordinary mode-8 icon marker, proportioned from j8/RadioContainer. Not historical art. */
final class HiddenAppPickerCell extends CheckBox {
    private static final int INK = 0xffac3557;
    private final Paint mark = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path tick = new Path();

    HiddenAppPickerCell(Context context) {
        super(context);
    }

    @Override protected void drawableStateChanged() {
        super.drawableStateChanged();
        invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int icon = dp(40);
        int badge = Math.min(dp(16), Math.min(getWidth(), getHeight() - getPaddingTop()));
        if (badge <= 0) return;
        // The mark follows the icon edge, not the far edge of a wide picker column.
        int left = HiddenAppPresentation.pickerMarkerLeft(getWidth(), icon, badge,
                getLayoutDirection() == LAYOUT_DIRECTION_RTL);
        float x = left + badge / 2f;
        float y = getPaddingTop() + badge / 2f;
        float stroke = Math.max(1, dp(1));
        float radius = Math.max(0, (badge - stroke) / 2f);
        boolean selected = isChecked();
        mark.setStyle(Paint.Style.FILL);
        mark.setColor(selected ? INK : Color.WHITE);
        canvas.drawCircle(x, y, radius, mark);
        if (!selected) {
            mark.setColor(INK);
            mark.setStrokeWidth(stroke);
            mark.setStyle(Paint.Style.STROKE);
            canvas.drawCircle(x, y, radius, mark);
            return;
        }
        mark.setStyle(Paint.Style.STROKE);
        mark.setStrokeWidth(Math.max(1, badge * .12f));
        mark.setStrokeCap(Paint.Cap.ROUND);
        mark.setStrokeJoin(Paint.Join.ROUND);
        mark.setColor(Color.WHITE);
        tick.reset();
        tick.moveTo(x - badge * .22f, y);
        tick.lineTo(x - badge * .06f, y + badge * .16f);
        tick.lineTo(x + badge * .24f, y - badge * .17f);
        canvas.drawPath(tick, mark);
    }

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }
}
