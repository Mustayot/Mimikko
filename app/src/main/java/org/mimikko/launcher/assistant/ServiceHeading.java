package org.mimikko.launcher.assistant;

import android.os.SystemClock;
import android.view.View;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Calendar;

/** UserCardPresenter: two tap targets, timed return, and reattachment with elapsed time deducted. */
final class ServiceHeading implements View.OnAttachStateChangeListener {
    private final View heading;
    private final TextView greeting;
    private final Runnable returnToDate = () -> show(false);
    private boolean welcoming;
    private long detachedAt;

    ServiceHeading(View heading) {
        this.heading = heading;
        greeting = heading.findViewById(R.id.service_greeting);
        heading.addOnAttachStateChangeListener(this);
        heading.setOnClickListener(v -> show(!welcoming));
    }

    private void show(boolean welcome) {
        heading.removeCallbacks(returnToDate);
        welcoming = welcome;
        heading.findViewById(R.id.service_date).setVisibility(welcome ? View.GONE : View.VISIBLE);
        heading.findViewById(R.id.service_day).setVisibility(welcome ? View.GONE : View.VISIBLE);
        heading.findViewById(R.id.service_welcome).setVisibility(welcome ? View.VISIBLE : View.GONE);
        greeting.setVisibility(welcome ? View.VISIBLE : View.GONE);
        if (welcome) {
            // AnimationViewpager.anL() fallback only. No unqualified greeting corpus.
            String[] periods = heading.getResources().getStringArray(R.array.service_grid_greetings);
            int hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
            greeting.setText(heading.getContext().getString(R.string.service_grid_hello,
                    periods[WelcomeTime.period(hour)]));
            heading.postDelayed(returnToDate, WelcomeTime.DURATION_MS);
        }
    }

    @Override public void onViewDetachedFromWindow(View view) {
        detachedAt = SystemClock.elapsedRealtime();
        heading.removeCallbacks(returnToDate);
    }

    @Override public void onViewAttachedToWindow(View view) {
        if (welcoming && detachedAt > 0) {
            heading.postDelayed(returnToDate,
                    WelcomeTime.remaining(SystemClock.elapsedRealtime() - detachedAt));
        }
    }
}
