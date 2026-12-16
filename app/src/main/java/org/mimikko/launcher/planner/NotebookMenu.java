package org.mimikko.launcher.planner;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Application;
import android.content.res.ColorStateList;
import android.graphics.Insets;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;

/** L3 FloatingButtonMenu: committed editor kind and independent Add in the secured notebook. */
final class NotebookMenu extends LinearLayout {
    private final Activity activity;
    private final View page;
    private final FrameLayout frame;
    private final Notebook book;
    private final NotebookChoice choice;
    private final BooleanSupplier ownsWindow;
    private final Runnable persist;
    private final Button current;
    private final Button other;
    private final Button add;
    private Animator animator;
    private ViewTreeObserver observer;
    private boolean paused;
    private final int[] framePosition = new int[2];
    private final int[] decorPosition = new int[2];

    private final ViewTreeObserver.OnPreDrawListener protection = () -> {
        if (ownsContent()) {
            if (getVisibility() != VISIBLE) setVisibility(VISIBLE);
            return !placeInsideSystemBars();
        } else if (getVisibility() != INVISIBLE) {
            collapse();
            setVisibility(INVISIBLE);
        }
        return true;
    };

    private final OnAttachStateChangeListener pageAttachment = new OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) {}
        @Override public void onViewDetachedFromWindow(View view) {
            collapse();
            setVisibility(INVISIBLE);
            // A parent can be walking its children during detach. Do not remove a sibling inline.
            frame.post(() -> {
                if (!page.isAttachedToWindow()) remove();
            });
        }
    };

    private final Application.ActivityLifecycleCallbacks lifecycle = new Application.ActivityLifecycleCallbacks() {
        @Override public void onActivityPaused(Activity owner) {
            if (owner == activity) {
                paused = true;
                collapse();
            }
        }

        @Override public void onActivityResumed(Activity owner) {
            if (owner == activity) paused = false;
        }

        @Override public void onActivityDestroyed(Activity owner) {
            if (owner == activity) remove();
        }

        @Override public void onActivityCreated(Activity owner, Bundle state) {}
        @Override public void onActivityStarted(Activity owner) {}
        @Override public void onActivityStopped(Activity owner) {}
        @Override public void onActivitySaveInstanceState(Activity owner, Bundle state) {}
    };

    NotebookMenu(Activity activity, View page, FrameLayout frame, Notebook book,
            BooleanSupplier ownsWindow, Runnable create, Runnable persist) {
        super(activity);
        this.activity = activity;
        this.page = page;
        this.frame = frame;
        this.book = book;
        this.ownsWindow = ownsWindow;
        this.persist = persist;
        choice = new NotebookChoice(book);

        setGravity(Gravity.BOTTOM);
        setClipChildren(false);
        setClipToPadding(false);
        setPadding(dp(10), dp(10), dp(10), dp(10));

        LinearLayout column = new LinearLayout(activity);
        column.setOrientation(VERTICAL);
        column.setClipChildren(false);
        other = action(column, () -> transition(choice.begin(true)));
        current = action(column, () -> transition(choice.begin(false)));
        LayoutParams params = new LayoutParams(-2, -2);
        params.setMarginEnd(dp(15));
        addView(column, params);
        add = action(this, () -> {
            collapse();
            create.run();
        });
        add.setText(R.string.book_fab_plus);
        add.setTextSize(24);
        render();
    }

    void mount() {
        FrameLayout.LayoutParams params =
                new FrameLayout.LayoutParams(-2, -2, Gravity.END | Gravity.BOTTOM);
        params.setMarginEnd(dp(13));
        params.bottomMargin = dp(13);
        frame.addView(this, params);
    }

    @SuppressWarnings("deprecation") // API 27–29 publish the same bar insets through the older accessors.
    private boolean placeInsideSystemBars() {
        WindowInsets windowInsets = getRootWindowInsets();
        if (windowInsets == null) return false;
        int left = windowInsets.getSystemWindowInsetLeft();
        int right = windowInsets.getSystemWindowInsetRight();
        int bottom = windowInsets.getSystemWindowInsetBottom();
        if (Build.VERSION.SDK_INT >= 30) {
            Insets bars = windowInsets.getInsets(WindowInsets.Type.systemBars()
                    | WindowInsets.Type.displayCutout());
            left = bars.left;
            right = bars.right;
            bottom = bars.bottom;
        }
        View decor = getRootView();
        frame.getLocationInWindow(framePosition);
        decor.getLocationInWindow(decorPosition);
        int alreadyLeft = framePosition[0] - decorPosition[0];
        int alreadyRight = decor.getWidth() - frame.getWidth() - alreadyLeft;
        int alreadyBottom = decor.getHeight() - frame.getHeight()
                - (framePosition[1] - decorPosition[1]);
        int endInset = getLayoutDirection() == LAYOUT_DIRECTION_RTL
                ? Math.max(0, left - alreadyLeft) : Math.max(0, right - alreadyRight);
        int endMargin = dp(13) + endInset;
        int bottomMargin = dp(13) + Math.max(0, bottom - alreadyBottom);
        FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) getLayoutParams();
        if (params.getMarginEnd() == endMargin && params.bottomMargin == bottomMargin) return false;
        params.setMarginEnd(endMargin);
        params.bottomMargin = bottomMargin;
        setLayoutParams(params);
        return true;
    }

    void remove() {
        if (getParent() == frame) frame.removeView(this);
        else collapse();
    }

    private Button action(LinearLayout column, Runnable run) {
        Button button = new Button(activity);
        button.setAllCaps(false);
        button.setPadding(0, 0, 0, 0);
        button.setTextSize(12);
        button.setTextColor(0xff333333);
        button.setStateListAnimator(null);
        button.setElevation(dp(5));
        GradientDrawable face = new GradientDrawable();
        face.setShape(GradientDrawable.OVAL);
        face.setColor(0xffffffff);
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(0xffdddddd), face, null));
        button.setOnClickListener(v -> {
            if (available() && v.isShown() && v.isEnabled()) run.run();
        });
        LayoutParams size = new LayoutParams(dp(50), dp(50));
        if (column != this && column.getChildCount() > 0) size.topMargin = dp(10);
        column.addView(button, size);
        return button;
    }

    private boolean ownsContent() {
        return isAttachedToWindow() && getParent() == frame && ownsWindow.getAsBoolean();
    }

    private boolean available() {
        return !paused && ownsContent() && hasWindowFocus() && isShown() && isEnabled() && !book.searching();
    }

    private void render() {
        String selected = activity.getString(book.choice() == 0 ? R.string.plan_note : R.string.plan_todo);
        String alternate = activity.getString(book.choice() == 0 ? R.string.plan_todo : R.string.plan_note);
        current.setText(selected);
        current.setContentDescription(activity.getString(R.string.book_choice, selected));
        other.setText(alternate);
        other.setContentDescription(activity.getString(R.string.book_fab_use, alternate));
        add.setContentDescription(activity.getString(R.string.book_create, selected));
        other.setVisibility(book.expanded() ? VISIBLE : GONE);
        other.setEnabled(book.expanded());
        other.setAlpha(book.expanded() ? 1f : 0f);
        other.setTranslationY(book.expanded() ? 0f : dp(30));
    }

    void dismissFromRow() {
        if (animator != null || !available()) collapse();
        else if (other.getVisibility() == VISIBLE) transition(choice.hide());
    }

    boolean handlesBack() {
        return choice.active() || other.getVisibility() == VISIBLE;
    }

    boolean back() {
        if (!handlesBack()) return false;
        collapse();
        return true;
    }

    private void transition(NotebookChoice.Motion motion) {
        if (motion == null) return;
        if (!ValueAnimator.areAnimatorsEnabled()) {
            finish(motion);
            return;
        }
        other.setEnabled(false);
        if (motion.reveal) other.setVisibility(VISIBLE);
        float distance = dp(30);
        animator = ObjectAnimator.ofPropertyValuesHolder(other,
                PropertyValuesHolder.ofFloat(View.TRANSLATION_Y, motion.reveal ? distance : 0f,
                        motion.reveal ? 0f : distance),
                PropertyValuesHolder.ofFloat(View.ALPHA, motion.reveal ? 0f : 1f,
                        motion.reveal ? 1f : 0f));
        animator.setDuration(200);
        animator.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationCancel(Animator canceled) {
                if (animator != canceled) return;
                animator = null;
                choice.reset();
                render();
            }

            @Override public void onAnimationEnd(Animator ended) {
                if (animator != ended) return;
                animator = null;
                finish(motion);
            }
        });
        animator.start();
    }

    private void finish(NotebookChoice.Motion motion) {
        if (!available()) choice.reset();
        else if (choice.complete(motion)) persist.run();
        render();
    }

    private void collapse() {
        Animator previous = animator;
        animator = null;
        choice.reset();
        if (previous != null) previous.cancel();
        render();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (!focused) collapse();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility != VISIBLE) collapse();
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        activity.getApplication().registerActivityLifecycleCallbacks(lifecycle);
        page.addOnAttachStateChangeListener(pageAttachment);
        observer = getViewTreeObserver();
        observer.addOnPreDrawListener(protection);
    }

    @Override protected void onDetachedFromWindow() {
        if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(protection);
        observer = null;
        page.removeOnAttachStateChangeListener(pageAttachment);
        activity.getApplication().unregisterActivityLifecycleCallbacks(lifecycle);
        collapse();
        super.onDetachedFromWindow();
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }
}
