package org.mimikko.launcher;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;

/** Scale the functional fill and selection rails to actual bounds. No legacy vector payload. */
final class GuideSurface extends Drawable {
    enum Kind { FIELD, CHECKED, SUMMARY }

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Kind kind;
    private int opacity = 255;

    GuideSurface(Kind kind) {
        this.kind = kind;
        paint.setColor(Color.WHITE);
    }

    static Drawable choice() {
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[]{android.R.attr.state_checked}, new GuideSurface(Kind.CHECKED));
        states.addState(new int[0], new GuideSurface(Kind.FIELD));
        return states;
    }

    @Override public void draw(Canvas canvas) {
        Rect box = getBounds();
        boolean panel = kind == Kind.SUMMARY;
        float x = box.width() / (panel ? 534f : 392f);
        float y = box.height() / (panel ? 364f : 88f);
        float inset = (panel ? 2 : 3) * x;
        float end = (kind == Kind.FIELD ? 2 : panel ? 2 : 3) * x;
        paint.setAlpha(Math.round(opacity * .24f));
        canvas.drawRoundRect(box.left + inset, box.top, box.right - end, box.bottom,
                8 * x, 8 * y, paint);
        if (kind == Kind.FIELD) return;
        float rail = (panel ? 4 : 6) * x;
        float gap = (panel ? 10 : 8) * y;
        paint.setAlpha(opacity);
        canvas.drawRect(box.left, box.top + gap, box.left + rail, box.bottom - gap, paint);
        canvas.drawRect(box.right - rail, box.top + gap, box.right, box.bottom - gap, paint);
    }

    @Override public void setAlpha(int alpha) {
        opacity = alpha;
        invalidateSelf();
    }

    @Override public void setColorFilter(ColorFilter filter) {
        paint.setColorFilter(filter);
        invalidateSelf();
    }

    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
}
