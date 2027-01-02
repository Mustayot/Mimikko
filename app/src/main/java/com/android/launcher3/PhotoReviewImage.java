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
import android.widget.OverScroller;

import java.util.function.IntConsumer;

/** Inspect a single granted preview. Never open neighbours, change the bitmap or commit selection. */
final class PhotoReviewImage extends ImageView {
    private final Matrix matrix = new Matrix();
    private final IntConsumer turn;
    private final boolean nativePager;
    private final int threshold;
    private final float minimum;
    private GestureDetector taps;
    private ScaleGestureDetector pinch;
    private PhotoReviewViewport viewport;
    private ValueAnimator animator;
    private OverScroller glide;
    private boolean tracking, singleDrag, edgeReleased;
    private int velocityX, velocityY;
    private float lastX, lastY;

    PhotoReviewImage(Context context, IntConsumer turn) {
        this(context, turn, 1f);
    }

    PhotoReviewImage(Context context) {
        this(context, null, 1f);
    }

    PhotoReviewImage(Context context, IntConsumer turn, float minimum) {
        super(context);
        nativePager = turn == null;
        this.minimum = minimum;
        this.turn = turn;
        threshold = ViewConfiguration.get(context).getScaledPagingTouchSlop();
        setScaleType(ScaleType.MATRIX);
        setOnClickListener(v -> cycle(getWidth() / 2f, getHeight() / 2f));
    }

    // Retire even the tap history and pointer focus when changing photos.
    private void bindGestures(Context context) {
        taps = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) { return true; }
            @Override public boolean onFling(MotionEvent down, MotionEvent up, float vx, float vy) {
                // First let the same UP decide whether the user dragged beyond a page edge.
                if (!tracking || !singleDrag) return false;
                velocityX = Math.round(-vx);
                velocityY = Math.round(-vy);
                return true;
            }
            @Override public boolean onDoubleTap(MotionEvent event) {
                cycle(event.getX(), event.getY());
                return true;
            }
        });
        taps.setIsLongpressEnabled(false);
        pinch = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override public boolean onScale(ScaleGestureDetector event) {
                viewport.pinch(event.getScaleFactor(), event.getFocusX(), event.getFocusY());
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
        stopGlide();
        stopZoom();
        viewport = null;
        taps = null;
        pinch = null;
        Drawable image = getDrawable();
        if (image == null || image.getIntrinsicWidth() <= 0 || image.getIntrinsicHeight() <= 0
                || getWidth() <= 0 || getHeight() <= 0) return;
        bindGestures(getContext());
        viewport = new PhotoReviewViewport(getWidth(), getHeight(),
                image.getIntrinsicWidth(), image.getIntrinsicHeight(), minimum);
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

    private void stopGlide() {
        if (glide != null) glide.forceFinished(true);
        glide = null;
        velocityX = velocityY = 0;
    }

    private static boolean canGlide(int position, int extent, int velocity) {
        return (velocity < 0 && position > 0) || (velocity > 0 && position < extent);
    }

    private void glideAfterRelease() {
        if (viewport.zoom() <= 1 || (velocityX == 0 && velocityY == 0)) return;
        int x = Math.max(0, Math.round(-viewport.left()));
        int y = Math.max(0, Math.round(-viewport.top()));
        int right = viewport.horizontalRange(), bottom = viewport.verticalRange();
        // The original attacher skips a fling when both scroll positions are at their maxima.
        if (x == right && y == bottom) return;
        // Motion into a clamped edge cannot turn the page after the finger was lifted.
        if (!canGlide(x, right, velocityX) && !canGlide(y, bottom, velocityY)) return;
        glide = new OverScroller(getContext());
        glide.fling(x, y, velocityX, velocityY, 0, right, 0, bottom);
        postInvalidateOnAnimation();
    }

    @Override public void computeScroll() {
        if (glide == null || viewport == null) return;
        if (glide.computeScrollOffset()) {
            viewport.setPan(glide.getCurrX(), glide.getCurrY());
            render();
            postInvalidateOnAnimation();
        } else {
            glide = null;
        }
    }

    @Override protected void onDetachedFromWindow() {
        tracking = false;
        stopGlide();
        stopZoom();
        fitImmediately();
        super.onDetachedFromWindow();
    }

    private void fitImmediately() {
        if (viewport == null || !viewport.belowFit()) return;
        viewport.rebound(viewport.fitZoom());
        render();
    }

    private void reboundToFit() {
        stopZoom();
        PhotoReviewViewport owner = viewport;
        animator = ValueAnimator.ofFloat(owner.zoom(), owner.fitZoom()).setDuration(200);
        animator.addUpdateListener(frame -> {
            if (animator != frame || viewport != owner) return;
            owner.rebound((float) frame.getAnimatedValue());
            render();
        });
        animator.start();
    }

    private void cycle(float x, float y) {
        if (viewport == null) return;
        singleDrag = false;
        stopGlide();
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
            stopGlide();
            stopZoom();
            fitImmediately();
            singleDrag = true;
            edgeReleased = false;
            tracking = true;
            viewport.begin();
            lastX = event.getX();
            lastY = event.getY();
            if (nativePager || viewport.zoom() > 1) getParent().requestDisallowInterceptTouchEvent(true);
        }
        if (!tracking) return false;
        if (event.getPointerCount() > 1) {
            singleDrag = false;
            getParent().requestDisallowInterceptTouchEvent(true);
            stopZoom();
            viewport.cancel();
        }
        pinch.onTouchEvent(event);
        taps.onTouchEvent(event);
        if (action == MotionEvent.ACTION_POINTER_UP && event.getPointerCount() == 2) {
            // The UP sample still contains both pointers. Rebase at the one that
            // stays down, not the departing finger or the previous pinch focus.
            int remaining = event.getActionIndex() == 0 ? 1 : 0;
            lastX = event.getX(remaining);
            lastY = event.getY(remaining);
            if (viewport.zoom() > 1) viewport.begin();
        } else if (action == MotionEvent.ACTION_MOVE && event.getPointerCount() == 1) {
            float dx = event.getX() - lastX;
            viewport.drag(dx, event.getY() - lastY);
            if (nativePager && singleDrag) {
                boolean edge = viewport.atHorizontalEdge(dx);
                // A zoomed photo may consume substantial motion before reaching an
                // edge. Do not count that already consumed pan toward a pager turn.
                if (edge && !edgeReleased && viewport.zoom() > 1
                        && getParent() instanceof PhotoReviewPager) {
                    ((PhotoReviewPager) getParent()).rebaseAtPhotoEdge(event);
                }
                edgeReleased = edge;
                getParent().requestDisallowInterceptTouchEvent(!edge);
            }
            lastX = event.getX();
            lastY = event.getY();
            render();
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            tracking = false;
            getParent().requestDisallowInterceptTouchEvent(false);
            // A continued pinch may pan but never hands its accumulated overscroll to the pager.
            if (action == MotionEvent.ACTION_CANCEL || !singleDrag) viewport.cancel();
            if (viewport.belowFit()) {
                reboundToFit();
                return true;
            }
            int delta = viewport.release(Math.max(threshold, getWidth() / 6f));
            if (delta != 0 && !nativePager) turn.accept(delta);
            else if (action == MotionEvent.ACTION_UP && singleDrag) glideAfterRelease();
        }
        return true;
    }
}
