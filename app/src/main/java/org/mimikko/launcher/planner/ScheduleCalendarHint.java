package org.mimikko.launcher.planner;

import android.app.Activity;
import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;

/** M219: first visit gets a tap-anywhere guide, never a synthetic tap on the date. */
final class ScheduleCalendarHint {
    private static final String SEEN = "has_showed_hot_area";

    private final Activity activity;
    private final ViewGroup calendar;
    private final FrameLayout surface;
    private final SharedPreferences prefs;
    private View overlay;
    private ViewTreeObserver observer;
    private ViewTreeObserver.OnPreDrawListener predraw;
    private int previousAccessibility;
    private int previousFocus;

    ScheduleCalendarHint(Activity activity, ViewGroup calendar) {
        this.activity = activity;
        this.calendar = calendar;
        prefs = activity.getSharedPreferences("roster_calendar_help", Activity.MODE_PRIVATE);
        surface = new FrameLayout(activity);
        surface.addView(calendar, -1, -1);
    }

    FrameLayout surface() { return surface; }

    void start(BooleanSupplier owner) {
        if (observer != null || overlay != null || prefs.getBoolean(SEEN, false)) return;
        observer = surface.getViewTreeObserver();
        predraw = () -> {
            if (!owner.getAsBoolean() || surface.getWidth() == 0 || surface.getHeight() == 0) {
                return true;
            }
            stopWatching();
            if (!prefs.getBoolean(SEEN, false)) mount();
            return true;
        };
        observer.addOnPreDrawListener(predraw);
        surface.invalidate();
    }

    private void mount() {
        TextView guide = new TextView(activity);
        TypedArray art = activity.getResources().obtainTypedArray(R.array.roster_calendar_hint_art);
        int id;
        try {
            id = art.getResourceId(0, 0);
        } finally {
            art.recycle();
        }
        if (id != 0) {
            guide.setBackgroundResource(id);
        } else {
            // No image in the ordinary build: describe the real date action instead.
            guide.setBackgroundColor(0xCC17171C);
            guide.setTextColor(Color.WHITE);
            guide.setGravity(Gravity.CENTER);
            guide.setText(R.string.roster_calendar_hint_text);
        }
        guide.setContentDescription(activity.getText(R.string.roster_calendar_hint_text));
        guide.setFocusable(true);
        guide.setOnClickListener(v -> {
            if (overlay == v && v.isShown() && v.hasWindowFocus()) remove();
        });
        previousFocus = calendar.getDescendantFocusability();
        previousAccessibility = calendar.getImportantForAccessibility();
        surface.addView(guide, -1, -1);
        overlay = guide;
        calendar.setDescendantFocusability(ViewGroup.FOCUS_BLOCK_DESCENDANTS);
        calendar.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        guide.requestFocus();
        prefs.edit().putBoolean(SEEN, true).apply();
    }

    private void remove() {
        if (overlay == null) return;
        surface.removeView(overlay);
        overlay = null;
        calendar.setDescendantFocusability(previousFocus);
        calendar.setImportantForAccessibility(previousAccessibility);
    }

    private void stopWatching() {
        if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(predraw);
        observer = null;
        predraw = null;
    }

    void stop() {
        stopWatching();
        remove();
    }
}
