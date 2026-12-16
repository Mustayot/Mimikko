package com.android.launcher3;

import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.widget.ImageView;

/** M211: only outside taps and one-finger flings at minimum scale dismiss the viewer. */
final class FeedbackInspection extends GestureDetector.SimpleOnGestureListener {
    private final ImageView image;
    private final Runnable close;
    private final RectF bounds = new RectF();
    private boolean multiple;

    private FeedbackInspection(ImageView image, Runnable close) {
        this.image = image;
        this.close = close;
    }

    static void bind(ImageView image, Runnable close) {
        FeedbackInspection listener = new FeedbackInspection(image, close);
        GestureDetector detector = new GestureDetector(image.getContext(), listener);
        detector.setIsLongpressEnabled(false);
        image.setOnTouchListener((view, event) -> {
            if (event.getActionMasked() == MotionEvent.ACTION_DOWN) listener.multiple = false;
            if (event.getPointerCount() > 1) listener.multiple = true;
            detector.onTouchEvent(event);
            return false; // PhotoReviewImage still handles pan, pinch, double-tap and click.
        });
    }

    private boolean locate() {
        Drawable drawable = image.getDrawable();
        if (!image.isAttachedToWindow() || drawable == null
                || drawable.getIntrinsicWidth() <= 0 || drawable.getIntrinsicHeight() <= 0) return false;
        bounds.set(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
        image.getImageMatrix().mapRect(bounds);
        return !bounds.isEmpty();
    }

    @Override public boolean onDown(MotionEvent event) {
        return true;
    }

    @Override public boolean onSingleTapConfirmed(MotionEvent tap) {
        if (multiple || !locate() || bounds.contains(tap.getX(), tap.getY())) return false;
        return image.post(close);
    }

    @Override public boolean onFling(MotionEvent start, MotionEvent end, float speedX, float speedY) {
        if (multiple || start == null || start.getPointerCount() != 1 || end.getPointerCount() != 1
                || !locate()) return false;
        // The fitted bitmap occupies at most the viewport on both axes. Ignore subpixel roundoff.
        if (bounds.width() > image.getWidth() + .001f || bounds.height() > image.getHeight() + .001f) {
            return false;
        }
        return image.post(close);
    }
}
