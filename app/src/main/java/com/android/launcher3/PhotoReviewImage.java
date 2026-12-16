package com.android.launcher3;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.drawable.Drawable;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.ViewConfiguration;
import android.widget.ImageView;

import java.util.function.IntConsumer;

/** Inspect a single granted preview. Never open neighbours, change the bitmap or commit selection. */
final class PhotoReviewImage extends ImageView {
    private final Matrix matrix = new Matrix();
    private final IntConsumer turn;
    private final int threshold;
    private GestureDetector taps;
    private ScaleGestureDetector pinch;
    private PhotoReviewViewport viewport;
    private ValueAnimator animator;
    private boolean tracking;
    private float lastX, lastY;

    PhotoReviewImage(Context context, IntConsumer turn) {
        super(context);
        this.turn = turn;
        threshold = ViewConfiguration.get(context).getScaledPagingTouchSlop();
        setScaleType(ScaleType.MATRIX);
        setOnClickListener(v -> cycle(getWidth() / 2f, getHeight() / 2f));
    }

    // Retire even the tap history and pointer focus when changing photos.
    private void bindGestures(Context context) {
        taps = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) { return true; }
            @Override public boolean onDoubleTap(MotionEvent event) {
                cycle(event.getX(), event.getY());
                return true;
            }
        });
        taps.setIsLongpressEnabled(false);
        pinch = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override public boolean onScale(ScaleGestureDetector event) {
                viewport.zoom(viewport.zoom() * event.getScaleFactor(), event.getFocusX(), event.getFocusY());
                render();
                return true;
            }
        });
        pinch.setQuickScaleEnabled(false);
    }

    void display(Bitmap image) {
        setImageBitmap(image);
        setEnabled(image != null);
        resetView();
    }

    @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        resetView();
    }

    private void resetView() {
        tracking = false;
        stopZoom();
        viewport = null;
        taps = null;
        pinch = null;
        Drawable image = getDrawable();
        if (image == null || image.getIntrinsicWidth() <= 0 || image.getIntrinsicHeight() <= 0
                || getWidth() <= 0 || getHeight() <= 0) return;
        bindGestures(getContext());
        viewport = new PhotoReviewViewport(getWidth(), getHeight(),
                image.getIntrinsicWidth(), image.getIntrinsicHeight());
        render();
    }

    private void render() {
        matrix.setScale(viewport.scale(), viewport.scale());
        matrix.postTranslate(viewport.left(), viewport.top());
        setImageMatrix(matrix);
    }

    private void stopZoom() {
        if (animator != null) animator.cancel();
        animator = null;
    }

    private void cycle(float x, float y) {
        if (viewport == null) return;
        stopZoom();
        viewport.cancel();
        animator = ValueAnimator.ofFloat(viewport.zoom(), viewport.nextZoom()).setDuration(200);
        animator.addUpdateListener(frame -> {
            if (animator != frame || viewport == null) return;
            viewport.zoom((float) frame.getAnimatedValue(), x, y);
            render();
        });
        animator.start();
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (viewport == null) return false;
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            stopZoom();
            tracking = true;
            viewport.begin();
            lastX = event.getX();
            lastY = event.getY();
            if (viewport.zoom() > 1) getParent().requestDisallowInterceptTouchEvent(true);
        }
        if (!tracking) return false;
        if (event.getPointerCount() > 1) {
            getParent().requestDisallowInterceptTouchEvent(true);
            stopZoom();
            viewport.cancel();
        }
        pinch.onTouchEvent(event);
        taps.onTouchEvent(event);
        if (action == MotionEvent.ACTION_MOVE && event.getPointerCount() == 1) {
            viewport.drag(event.getX() - lastX, event.getY() - lastY);
            lastX = event.getX();
            lastY = event.getY();
            render();
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            tracking = false;
            getParent().requestDisallowInterceptTouchEvent(false);
            if (action == MotionEvent.ACTION_CANCEL) viewport.cancel();
            int delta = viewport.release(Math.max(threshold, getWidth() / 6f));
            if (delta != 0) turn.accept(delta);
        }
        return true;
    }
}
