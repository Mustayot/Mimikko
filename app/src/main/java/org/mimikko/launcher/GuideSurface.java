package org.mimikko.launcher;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;

/** Native equivalent of the guide control frames; no archived artwork is loaded. */
final class GuideSurface extends Drawable {
    enum Kind {
        FIELD(GuideSurfaceGeometry.FIELD),
        CHECKED(GuideSurfaceGeometry.CHECKED),
        SUMMARY(GuideSurfaceGeometry.SUMMARY);

        final GuideSurfaceGeometry shape;
        Kind(GuideSurfaceGeometry shape) { this.shape = shape; }
    }

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path fill = new Path();
    private final GuideSurfaceGeometry shape;
    private int opacity = 255;

    GuideSurface(Kind kind) {
        shape = kind.shape;
        paint.setColor(Color.WHITE);
        float left = shape.left;
        float right = shape.right;
        float radius = GuideSurfaceGeometry.ROUND;
        float bottom = shape.height;
        fill.moveTo(left + radius, 0);
        fill.lineTo(right - radius, 0);
        fill.quadTo(right, 0, right, radius);
        fill.lineTo(right, bottom - radius);
        fill.quadTo(right, bottom, right - radius, bottom);
        fill.lineTo(left + radius, bottom);
        fill.quadTo(left, bottom, left, bottom - radius);
        fill.lineTo(left, radius);
        fill.quadTo(left, 0, left + radius, 0);
        fill.close();
    }

    static Drawable choice() {
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[]{android.R.attr.state_checked}, new GuideSurface(Kind.CHECKED));
        states.addState(new int[0], new GuideSurface(Kind.FIELD));
        return states;
    }

    @Override public void draw(Canvas canvas) {
        Rect box = getBounds();
        if (box.isEmpty() || opacity == 0) return;
        // k_ and f1 composite the rails first. If this drawable is dimmed, apply alpha
        // to the completed frame, rather than independently dimming the overlapping paths.
        int checkpoint = opacity == 255 ? canvas.save()
                : canvas.saveLayerAlpha(box.left, box.top, box.right, box.bottom, opacity);
        canvas.translate(box.left, box.top);
        canvas.scale(box.width() / (float) shape.width, box.height() / (float) shape.height);
        if (shape.rail != 0) {
            paint.setAlpha(255);
            canvas.drawRect(0, shape.cap, shape.rail, shape.height - shape.cap, paint);
            canvas.drawRect(shape.width - shape.rail, shape.cap, shape.width, shape.height - shape.cap, paint);
        }
        paint.setAlpha(GuideSurfaceGeometry.FILL_ALPHA);
        canvas.drawPath(fill, paint);
        canvas.restoreToCount(checkpoint);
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
