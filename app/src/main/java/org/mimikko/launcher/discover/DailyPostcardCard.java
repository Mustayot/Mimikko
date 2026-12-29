package org.mimikko.launcher.discover;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.function.BooleanSupplier;

/** Two owned Daily Share faces; only a settled back can open the existing offline reader. */
public final class DailyPostcardCard extends FrameLayout {
    private static final ZoneId DAILY_ZONE = ZoneId.of("Asia/Shanghai");
    private static final int FLIP_DURATION_MS = 400;
    private final Clock clock;
    private final int touchSlop;
    private TextView front;
    private TextView back;
    private LocalDate revealedDay;
    private Catalog.Page revealed;
    private ValueAnimator flip;
    private BooleanSupplier owner;
    private BooleanSupplier servicesSettled;
    private long faceGeneration;
    private Press press;
    private ViewTreeObserver servicesObserver;
    private ViewTreeObserver.OnPreDrawListener servicesFrame;
    private boolean showingOnServices;

    private static final class Press {
        final int pointerId;
        final long generation;
        final LocalDate day;

        Press(int pointerId, long generation, LocalDate day) {
            this.pointerId = pointerId;
            this.generation = generation;
            this.day = day;
        }
    }

    public DailyPostcardCard(Context context, AttributeSet attrs) {
        this(context, attrs, Clock.system(DAILY_ZONE));
    }

    DailyPostcardCard(Context context, AttributeSet attrs, Clock clock) {
        super(context, attrs);
        this.clock = clock;
        touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        front = findViewById(R.id.service_daily_front);
        back = findViewById(R.id.service_daily_back);
        float camera = 8000f * getResources().getDisplayMetrics().density;
        front.setCameraDistance(camera);
        back.setCameraDistance(camera);
        reset();
    }

    public void bind(BooleanSupplier owns, BooleanSupplier settled) {
        reset();
        owner = owns;
        servicesSettled = settled;
    }

    public void unbind() {
        owner = null;
        servicesSettled = null;
        reset();
    }

    private void reset() {
        faceGeneration++;
        showingOnServices = false;
        retirePress();
        ValueAnimator previous = flip;
        flip = null; // Android may deliver an end callback from inside cancel().
        if (previous != null) previous.cancel();
        revealedDay = null;
        revealed = null;
        back.setText("");
        settleFace(false);
    }

    public boolean activate(Activity activity) {
        if (!isCurrent()) return true; // Stale input is consumed, not a failed reader launch.
        LocalDate today = LocalDate.now(clock);
        if (revealedDay != null && !today.equals(revealedDay)) reset();
        if (flip != null) return true;
        retirePress(); // A non-touch activation cannot leave a physical press armed.
        if (revealed != null) return DailyPostcardActivity.open(activity, revealed);
        try {
            Catalog.Page page = new Edition(activity).load().daily(today);
            if (!page.available) return false;
            revealed = page;
            revealedDay = today;
            back.setText(activity.getString(R.string.service_daily_revealed, page.text));
            faceGeneration++;
            reveal();
            return true;
        } catch (Resources.NotFoundException | IllegalArgumentException unreadable) {
            reset();
            return false;
        }
    }

    private void reveal() {
        if (!ValueAnimator.areAnimatorsEnabled()) {
            settleFace(true);
            return;
        }
        ValueAnimator run = ValueAnimator.ofFloat(0f, 1f);
        flip = run;
        run.setDuration(FLIP_DURATION_MS);
        run.addUpdateListener(animation -> {
            if (flip != animation) return;
            if (!ownsFlip()) {
                reset();
                return;
            }
            float phase = (float) animation.getAnimatedValue();
            // L3 rotates these two faces around X, switching visibility at half-duration.
            float turn = 180f * phase;
            front.setRotationX(turn);
            back.setRotationX(turn - 180f);
            showBack(phase >= .5f);
        });
        run.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (flip != animation) return;
                if (!ownsFlip()) {
                    reset();
                    return;
                }
                flip = null;
                settleFace(true);
            }
        });
        run.start();
    }

    private boolean isCurrent() {
        return hasWindowFocus() && isAttachedToWindow() && isShown()
                && owner != null && owner.getAsBoolean();
    }

    private boolean ownsFlip() {
        return revealedDay != null && revealedDay.equals(LocalDate.now(clock)) && isCurrent();
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            retirePress();
            refreshDay();
            // Do not enlist View's click recognizer on a turning face. The list
            // remains free to take the original touch as a scroll.
            if (flip != null || !isCurrent() || !isClickable() || !isEnabled()
                    || event.getPointerCount() != 1 || !withinSlop(event)) return false;
            Press candidate = new Press(event.getPointerId(0), faceGeneration, LocalDate.now(clock));
            press = candidate;
            if (super.onTouchEvent(event)) return true;
            press = null;
            return false;
        }
        Press active = press;
        if (active == null) return false;
        if (action == MotionEvent.ACTION_CANCEL) {
            press = null;
            return super.onTouchEvent(event);
        }
        boolean eligible = event.getPointerCount() == 1
                && event.getPointerId(0) == active.pointerId && withinSlop(event)
                && ownsPress(active);
        if (eligible && action == MotionEvent.ACTION_MOVE) return super.onTouchEvent(event);
        press = null;
        finishNativePress(event);
        // Finish the physical activation here. Never post a generic click that
        // could be delivered later on a different face or recycled binding.
        if (eligible && action == MotionEvent.ACTION_UP && ownsPress(active)) performClick();
        return true;
    }

    private boolean withinSlop(MotionEvent event) {
        float x = event.getX();
        float y = event.getY();
        return x >= -touchSlop && y >= -touchSlop && x < getWidth() + touchSlop
                && y < getHeight() + touchSlop;
    }

    private boolean ownsPress(Press candidate) {
        return candidate.generation == faceGeneration && flip == null && isCurrent()
                && isClickable() && isEnabled() && candidate.day.equals(LocalDate.now(clock));
    }

    private void finishNativePress(MotionEvent event) {
        MotionEvent cancel = MotionEvent.obtain(event);
        try {
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            super.onTouchEvent(cancel);
        } finally {
            cancel.recycle();
        }
    }

    private void retirePress() {
        if (press != null) cancelPendingInputEvents();
    }

    @Override public void onCancelPendingInputEvents() {
        super.onCancelPendingInputEvents();
        press = null;
        setPressed(false);
    }

    @Override public boolean performClick() {
        return super.performClick();
    }

    private void showBack(boolean show) {
        front.setVisibility(show ? INVISIBLE : VISIBLE);
        back.setVisibility(show ? VISIBLE : INVISIBLE);
    }

    private void settleFace(boolean show) {
        front.setRotationX(0f);
        back.setRotationX(0f);
        showBack(show);
        setContentDescription((show ? back : front).getText());
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        refreshDay();
        if (servicesObserver != null) return;
        servicesObserver = getViewTreeObserver();
        servicesFrame = new ViewTreeObserver.OnPreDrawListener() {
            @Override public boolean onPreDraw() {
                if (servicesFrame == this) inspectServicesEntry();
                return true;
            }
        };
        servicesObserver.addOnPreDrawListener(servicesFrame);
    }

    @Override protected void onDetachedFromWindow() {
        ViewTreeObserver observer = servicesObserver;
        ViewTreeObserver.OnPreDrawListener frame = servicesFrame;
        servicesObserver = null;
        servicesFrame = null;
        showingOnServices = false;
        if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(frame);
        retirePress();
        if (flip != null) reset();
        super.onDetachedFromWindow();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) {
            refreshDay();
        } else {
            retirePress();
            if (flip != null) reset();
        }
    }

    private void inspectServicesEntry() {
        // The workspace pager can leave and return within the same focused window.
        // Sample the date on the first eligible frame, not on every draw.
        boolean showing = revealedDay != null && isCurrent() && servicesSettled.getAsBoolean();
        if (showing && !showingOnServices) refreshDay();
        showingOnServices = showing && revealedDay != null;
    }

    private void refreshDay() {
        if (revealedDay != null && !revealedDay.equals(LocalDate.now(clock))) reset();
    }
}
