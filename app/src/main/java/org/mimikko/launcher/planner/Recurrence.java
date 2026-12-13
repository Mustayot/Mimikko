package org.mimikko.launcher.planner;

import java.util.Calendar;
import java.util.TimeZone;

/** Provisional v19 ScheduleUtils weekday bits and next/skip paths. Sunday is index zero. */
final class Recurrence {
    static final int EVERY_DAY = 0x1111111;
    static final int WORK_DAYS = 0x0111110;

    static int bit(int index) {
        if (index < 0 || index > 6) throw new IllegalArgumentException();
        return 1 << (4 * (6 - index));
    }

    static long next(long saved, long now, int week, boolean skip, TimeZone zone) {
        if (week == 0 || (week & ~EVERY_DAY) != 0) throw new IllegalArgumentException();
        Calendar today = Calendar.getInstance(zone);
        today.setTimeInMillis(now);
        Calendar cursor = (Calendar) today.clone();
        cursor.setTimeInMillis(saved);
        cursor.set(Calendar.SECOND, 0);
        cursor.set(Calendar.MILLISECOND, 0);
        cursor.getTimeInMillis(); // Resolve the saved wall clock before replacing date fields.
        if (skip) {
            // Start one day after the stored occurrence, not one day after opening the dialog.
            cursor.add(Calendar.DAY_OF_YEAR, 1);
        } else {
            cursor.set(Calendar.YEAR, today.get(Calendar.YEAR));
            cursor.set(Calendar.DAY_OF_YEAR, today.get(Calendar.DAY_OF_YEAR));
        }
        // Keep Calendar.add through DST changes. Bound a stale skip rather than walking years
        // on the UI thread; after an old missed year use the ordinary current-week path.
        for (int days = 0; days <= (skip ? 374 : 8); days++) {
            int day = cursor.get(Calendar.DAY_OF_WEEK) - Calendar.SUNDAY;
            if ((week & bit(day)) != 0 && !cursor.before(today)) return cursor.getTimeInMillis();
            cursor.add(Calendar.DAY_OF_YEAR, 1);
        }
        if (skip) return next(saved, now, week, false, zone);
        throw new IllegalArgumentException();
    }

    private Recurrence() {}
}
