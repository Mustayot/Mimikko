package org.mimikko.launcher.planner;

import android.app.Activity;
import com.android.launcher3.R;

/** Labels for the retained Sunday-first weekday mask. */
final class WeekPicker {
    static String summary(Activity activity, int week) {
        if (week == 0) return activity.getString(R.string.roster_once);
        if (week == Recurrence.EVERY_DAY) return activity.getString(R.string.roster_daily);
        if (week == Recurrence.WORK_DAYS) return activity.getString(R.string.roster_weekdays);
        String[] labels = activity.getResources().getStringArray(R.array.roster_days);
        StringBuilder days = new StringBuilder();
        for (int i = 0; i < 7; i++) {
            if ((week & Recurrence.bit(i)) != 0) {
                if (days.length() != 0) days.append(' ');
                days.append(labels[i]);
            }
        }
        return days.toString();
    }

    private WeekPicker() {}
}
