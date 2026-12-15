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
        // Remember the requested clock before asking Calendar to project it onto other dates.
        int hour = cursor.get(Calendar.HOUR_OF_DAY);
        int minute = cursor.get(Calendar.MINUTE);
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
            if (cursor.get(Calendar.HOUR_OF_DAY) != hour || cursor.get(Calendar.MINUTE) != minute) {
                // Calendar can shift through a gap. Keep its result on the transition day, but
                // don't carry that shifted hour into the next day where the saved clock exists.
                Calendar wall = (Calendar) cursor.clone();
                wall.setLenient(false);
                wall.set(Calendar.HOUR_OF_DAY, hour);
                wall.set(Calendar.MINUTE, minute);
                try {
                    wall.getTimeInMillis();
                    wall.setLenient(true);
                    cursor = wall;
                } catch (IllegalArgumentException gap) {
                    // The requested wall clock doesn't exist on this date; keep Calendar's rule.
                }
            }
            int day = cursor.get(Calendar.DAY_OF_WEEK) - Calendar.SUNDAY;
            if ((week & bit(day)) != 0 && !cursor.before(today)) return cursor.getTimeInMillis();
            cursor.add(Calendar.DAY_OF_YEAR, 1);
        }
        if (skip) return next(saved, now, week, false, zone);
        throw new IllegalArgumentException();
    }

    private Recurrence() {}
}
