package org.mimikko.launcher.assistant;

import android.animation.ValueAnimator;
import android.content.Context;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** The L3 AnimationViewpager's two native heading faces and accordion transform. */
public final class ServiceHeadingPager extends ViewPager {
    private final View[] faces = new View[2];
    private BooleanSupplier accepts = () -> false;
    private Consumer<Boolean> selected = welcome -> { };
    private boolean projecting;
    private final int fallbackHeight, pagingSlop;
    private ViewParent interceptParent;
    private int pointer = -1;
    private float downX, downY;
    private boolean unresolved, yielded;

    public ServiceHeadingPager(Context context, AttributeSet attrs) {
        super(context, attrs);
        fallbackHeight = Math.round(77 * getResources().getDisplayMetrics().density);
        pagingSlop = ViewConfiguration.get(context).getScaledPagingTouchSlop();
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        faces[0] = getChildAt(0);
        faces[1] = getChildAt(1);
        removeAllViews();
        setPageTransformer(true, (face, position) -> fold(face, position, fallbackHeight));
        setAdapter(new PagerAdapter() {
            @Override public int getCount() { return faces.length; }
            @Override public boolean isViewFromObject(View view, Object object) { return view == object; }
            @Override public Object instantiateItem(ViewGroup parent, int position) {
                View face = faces[position];
                parent.addView(face);
                return face;
            }
            @Override public void destroyItem(ViewGroup parent, int position, Object object) {
                parent.removeView((View) object);
            }
        });
        addOnPageChangeListener(new SimpleOnPageChangeListener() {
            @Override public void onPageSelected(int position) {
                expose(position);
                if (!projecting && accepts.getAsBoolean()) selected.accept(position == 1);
            }
        });
        expose(0);
    }

    View welcomePanel() { return faces[1]; }

    void bind(BooleanSupplier owner, Consumer<Boolean> changed, Runnable tap) {
        accepts = owner;
        selected = changed;
        for (View face : faces) face.setOnClickListener(v -> tap.run());
    }

    void showFace(boolean welcome, boolean animate) {
        int index = welcome ? 1 : 0;
        projecting = true;
        try {
            setCurrentItem(index, animate && ValueAnimator.areAnimatorsEnabled());
            expose(index);
        } finally {
            projecting = false;
        }
    }

    private void expose(int index) {
        for (int i = 0; i < faces.length; i++) {
            faces[i].setImportantForAccessibility(i == index ? IMPORTANT_FOR_ACCESSIBILITY_AUTO
                    : IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        }
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            releaseParent();
            yielded = false;
            if (accepts.getAsBoolean()) {
                pointer = event.getPointerId(0);
                downX = event.getX(0);
                downY = event.getY(0);
                unresolved = true;
                // Reserve on the parent: ViewGroup clears this pager's own flag on
                // DOWN and CANCEL without notifying ancestors.
                interceptParent = getParent();
                if (interceptParent != null) interceptParent.requestDisallowInterceptTouchEvent(true);
            }
        }
        if (yielded) return false;
        if (pointer != -1) {
            if (!accepts.getAsBoolean() || action == MotionEvent.ACTION_POINTER_DOWN) {
                return yieldTouch(event);
            }
            if (action == MotionEvent.ACTION_MOVE && unresolved) {
                int index = event.findPointerIndex(pointer);
                if (index < 0) return yieldTouch(event);
                float distance = event.getX(index) - downX;
                float horizontal = Math.abs(distance), vertical = Math.abs(event.getY(index) - downY);
                if (vertical > pagingSlop && horizontal * .5f <= vertical) return yieldTouch(event);
                if (horizontal > pagingSlop && horizontal * .5f > vertical) {
                    if (!super.canScrollHorizontally(distance < 0 ? 1 : -1)) return yieldTouch(event);
                    unresolved = false;
                }
            }
        }
        boolean handled = super.dispatchTouchEvent(event);
        if (!handled || action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) releaseParent();
        return handled;
    }

    private boolean yieldTouch(MotionEvent event) {
        MotionEvent cancel = MotionEvent.obtain(event);
        cancel.setAction(MotionEvent.ACTION_CANCEL);
        try {
            super.dispatchTouchEvent(cancel);
        } finally {
            cancel.recycle();
            releaseParent();
            yielded = true;
        }
        return false;
    }

    private void releaseParent() {
        if (pointer == -1) return;
        pointer = -1;
        unresolved = false;
        ViewParent parent = interceptParent;
        interceptParent = null;
        if (parent != null) parent.requestDisallowInterceptTouchEvent(false);
    }

    @Override protected void onDetachedFromWindow() {
        releaseParent();
        super.onDetachedFromWindow();
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        return (event.getActionMasked() == MotionEvent.ACTION_CANCEL || accepts.getAsBoolean())
                && super.onInterceptTouchEvent(event);
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        return (event.getActionMasked() == MotionEvent.ACTION_CANCEL || accepts.getAsBoolean())
                && super.onTouchEvent(event);
    }

    @Override public boolean canScrollHorizontally(int direction) {
        return accepts.getAsBoolean() && super.canScrollHorizontally(direction);
    }

    @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        super.onLayout(changed, left, top, right, bottom);
        int width = getWidth() - getPaddingLeft() - getPaddingRight();
        if (width <= 0) return;
        for (View face : faces) {
            if (face != null && face.getParent() == this) {
                fold(face, (face.getLeft() - getScrollX() - getPaddingLeft()) / (float) width,
                        fallbackHeight);
            }
        }
    }

    static void fold(View face, float position, int fallbackHeight) {
        face.setTranslationX(-position * face.getWidth());
        face.setPivotY(position < 0 ? 0 : face.getHeight() > 0 ? face.getHeight() : fallbackHeight);
        face.setAlpha(position <= -1 || position >= 1 ? 0f : 1f);
        face.setScaleY(Math.max(0f, 1f - Math.abs(position)));
    }
}
