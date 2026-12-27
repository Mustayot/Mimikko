package org.mimikko.launcher.assistant;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.os.Build;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Calendar;
import java.util.Random;
import java.util.function.BooleanSupplier;

/** Date/welcome heading only; owns no card, gesture, account, or navigation state. */
final class ServiceHeading implements View.OnAttachStateChangeListener {
    private final View heading;
    private final View datePanel;
    private final View welcomePanel;
    private final TextView greeting;
    private final Visit services;
    private long visit;
    private final ServiceGreetingPolicy cycle = new ServiceGreetingPolicy();
    private final Rect visible = new Rect();
    private final Random random = new Random();
    private final Runnable returnToDate = this::expire;
    private final ViewTreeObserver.OnPreDrawListener frame = this::drawFrame;
    private final ViewTreeObserver.OnWindowFocusChangeListener focus = ignored -> inspectVisibility();
    private final BroadcastReceiver time = new BroadcastReceiver() {
        @Override public void onReceive(Context context, Intent intent) { onClock(); }
    };
    private ViewTreeObserver observer;
    private boolean watchingClock;
    private boolean loaded;
    private ServiceGreetingSource source;
    private int renderedBucket = -1;
    private ValueAnimator motion;
    private View bottomHinge;

    ServiceHeading(View heading, Visit services) {
        this.heading = heading;
        this.services = services;
        datePanel = heading.findViewById(R.id.service_date_panel);
        welcomePanel = heading.findViewById(R.id.service_welcome_panel);
        greeting = heading.findViewById(R.id.service_greeting);
        heading.addOnAttachStateChangeListener(this);
        heading.setOnClickListener(v -> tap());
        if (heading.isAttachedToWindow()) onViewAttachedToWindow(heading);
    }

    private boolean ownsWindow() {
        return heading.isAttachedToWindow() && heading.hasWindowFocus() && heading.isShown()
                && services.eligible();
    }

    private void refreshVisit() {
        long current = services.generation();
        if (current == visit) return;
        visit = current;
        if (cycle.active()) leave();
        else cycle.leave();
    }

    private boolean ready() {
        refreshVisit();
        return ownsWindow() && heading.getHeight() > 0 && heading.getGlobalVisibleRect(visible)
                && visible.height() * 2 >= heading.getHeight();
    }

    private void retireInvisible() {
        if (ownsWindow()) {
            if (cycle.active()) {
                // RecyclerView can clip the card before its native detach. Keep
                // only the unexpired face, not its animation/timer, until then.
                cycle.clip(SystemClock.uptimeMillis());
                retirePresentation();
            }
        } else if (cycle.active()) {
            leave();
        } else {
            cycle.discardClipped();
        }
    }

    private boolean drawFrame() {
        inspectVisibility();
        // AnimationViewpager.anP and the accordion use the panel's current
        // laid-out height, including when the geometry changes between steps.
        if (bottomHinge != null) updateBottomHinge(bottomHinge);
        return true;
    }

    private void updateBottomHinge(View panel) {
        int height = panel.getHeight();
        panel.setPivotY(height > 0 ? height : heading.getHeight());
    }

    private void inspectVisibility() {
        if (!ready()) {
            retireInvisible();
            return;
        }
        if (cycle.active()) return;
        if (!loaded) {
            source = ServiceGreetingSource.load(heading.getContext());
            loaded = true;
        }
        beginClock();
        boolean animate = cycle.enter(hour(), source != null, SystemClock.uptimeMillis());
        if (cycle.welcoming()) render(animate);
    }

    private void tap() {
        if (!ready()) return;
        boolean entering = !cycle.active();
        inspectVisibility();
        if (entering && cycle.welcoming()) return;
        resampleHour();
        cycle.tap(SystemClock.uptimeMillis());
        render(true);
    }

    private void onClock() {
        if (!ready()) {
            retireInvisible();
            return;
        }
        if (!cycle.active()) return;
        resampleHour();
        // TextClock owns native civil-date/weekday formatting and refresh. A
        // time-zone switch also resamples the current greeting hour immediately.
        if (cycle.welcoming()) refreshGreeting();
    }

    private void resampleHour() {
        int before = cycle.period();
        cycle.updateHour(hour());
        if (cycle.period() != before) renderedBucket = -1;
    }

    private static int hour() {
        return Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
    }

    private void beginClock() {
        if (watchingClock) return;
        IntentFilter filter = new IntentFilter(Intent.ACTION_TIME_TICK);
        filter.addAction(Intent.ACTION_TIME_CHANGED);
        filter.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        Context context = heading.getContext().getApplicationContext();
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                context.registerReceiver(time, filter, Context.RECEIVER_NOT_EXPORTED);
            } else {
                context.registerReceiver(time, filter);
            }
            watchingClock = true;
        } catch (SecurityException unavailable) {
            // The native TextClocks and explicit greeting taps still work.
        }
    }

    private void leave() {
        cycle.leave();
        retirePresentation();
    }

    private void retirePresentation() {
        heading.removeCallbacks(returnToDate);
        if (watchingClock) {
            watchingClock = false;
            heading.getContext().getApplicationContext().unregisterReceiver(time);
        }
        showPanels(false, false);
    }

    private void render(boolean animate) {
        heading.removeCallbacks(returnToDate);
        if (cycle.welcoming()) {
            refreshGreeting();
            heading.postDelayed(returnToDate, cycle.remaining(SystemClock.uptimeMillis()));
        }
        showPanels(cycle.welcoming(), animate);
    }

    private void expire() {
        if (!ready()) {
            retireInvisible();
            return;
        }
        long now = SystemClock.uptimeMillis();
        if (cycle.expire(now)) {
            render(true);
        } else if (cycle.welcoming()) {
            heading.removeCallbacks(returnToDate);
            heading.postDelayed(returnToDate, cycle.remaining(now));
        }
    }

    private void refreshGreeting() {
        int bucket = cycle.period();
        if (bucket == renderedBucket) return;
        Context context = heading.getContext();
        if (source == null) {
            String[] periods = heading.getResources().getStringArray(R.array.service_grid_greetings);
            greeting.setText(context.getString(R.string.service_grid_hello, periods[bucket]));
        } else {
            SharedPreferences prefs = context.getSharedPreferences("service_greeting.v1", Context.MODE_PRIVATE);
            String key = "period." + bucket;
            int last = 0; // L3 GreetingHelper.mc reads the absent index as zero.
            try {
                last = prefs.getInt(key, 0);
            } catch (ClassCastException ignored) {
                // Foreign or stale local data does not prevent showing the date.
            }
            ServiceGreetingSource.Choice choice = source.pick(bucket, last, random);
            greeting.setText(choice.text);
            prefs.edit().putInt(key, choice.index).apply();
        }
        renderedBucket = bucket;
    }

    private void showPanels(boolean welcome, boolean animate) {
        boolean interrupted = motion != null;
        if (interrupted) {
            ValueAnimator previous = motion;
            motion = null;
            bottomHinge = null;
            previous.cancel();
        }
        View incoming = welcome ? welcomePanel : datePanel;
        View outgoing = welcome ? datePanel : welcomePanel;
        if (!animate || interrupted || outgoing.getVisibility() != View.VISIBLE
                || !heading.isLaidOut() || !ValueAnimator.areAnimatorsEnabled()) {
            settle(incoming, outgoing);
            return;
        }
        // L3 ban: negative page hinges on its top edge; positive page on the
        // bottom. Neither panel takes a new native swipe away from Workspace.
        View negative = welcome ? outgoing : incoming;
        View positive = welcome ? incoming : outgoing;
        negative.setPivotY(0);
        updateBottomHinge(positive);
        outgoing.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        incoming.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        incoming.setVisibility(View.VISIBLE);
        incoming.setScaleY(0f);
        ValueAnimator next = ValueAnimator.ofFloat(0f, 1f);
        motion = next;
        bottomHinge = positive;
        next.setDuration(heading.getResources().getInteger(android.R.integer.config_shortAnimTime));
        next.addUpdateListener(animation -> {
            if (motion != next) return;
            float progress = (float) animation.getAnimatedValue();
            outgoing.setScaleY(1f - progress);
            incoming.setScaleY(progress);
        });
        next.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (motion != next) return;
                motion = null;
                bottomHinge = null;
                settle(incoming, outgoing);
            }
        });
        next.start();
    }

    private static void settle(View incoming, View outgoing) {
        incoming.setScaleY(1f);
        outgoing.setScaleY(1f);
        incoming.setVisibility(View.VISIBLE);
        outgoing.setVisibility(View.GONE);
        incoming.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        outgoing.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
    }

    @Override public void onViewAttachedToWindow(View view) {
        if (observer != null) return;
        refreshVisit();
        cycle.reattach(SystemClock.uptimeMillis(), SystemClock.elapsedRealtime());
        observer = view.getViewTreeObserver();
        observer.addOnPreDrawListener(frame);
        observer.addOnWindowFocusChangeListener(focus);
    }

    @Override public void onViewDetachedFromWindow(View view) {
        if (observer == null) return;
        if (observer.isAlive()) {
            observer.removeOnPreDrawListener(frame);
            observer.removeOnWindowFocusChangeListener(focus);
        }
        observer = null;
        refreshVisit();
        cycle.detach(SystemClock.uptimeMillis(), SystemClock.elapsedRealtime());
        retirePresentation();
    }

    /** One page-level observer, independent of its recycled user card. */
    static final class Visit implements View.OnAttachStateChangeListener {
        private final View page;
        private final BooleanSupplier settled;
        private final ViewTreeObserver.OnPreDrawListener frame = this::observe;
        private ViewTreeObserver observer;
        private boolean viewing, disposed;
        private long generation;

        Visit(View page, BooleanSupplier settled) {
            this.page = page;
            this.settled = settled;
            page.addOnAttachStateChangeListener(this);
            if (page.isAttachedToWindow()) onViewAttachedToWindow(page);
        }

        boolean eligible() {
            return !disposed && observer != null && settled.getAsBoolean();
        }

        long generation() {
            // Native input or attachment can run before the next pre-draw.
            observe();
            return generation;
        }

        private boolean observe() {
            boolean nowViewing = eligible();
            if (viewing && !nowViewing) generation++;
            viewing = nowViewing;
            return true;
        }

        @Override public void onViewAttachedToWindow(View view) {
            if (disposed || observer != null) return;
            observer = view.getViewTreeObserver();
            observer.addOnPreDrawListener(frame);
            observe();
        }

        @Override public void onViewDetachedFromWindow(View view) {
            if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(frame);
            observer = null;
            observe();
        }

        void dispose() {
            disposed = true;
            page.removeOnAttachStateChangeListener(this);
            onViewDetachedFromWindow(page);
        }
    }
}
