package org.mimikko.launcher.planner;

import java.util.Calendar;
import java.util.TimeZone;

import static org.mimikko.launcher.planner.Reminder.State.CONSUMED;
import static org.mimikko.launcher.planner.Reminder.State.WAITING;

/** Provisional AlarmScreenActivity clear/delay and delayed-notice cancellation. */
enum AlarmAction {
    CLEAR, SNOOZE, CANCEL_DELAY;

    static long tenMinutesAfter(long now, TimeZone zone) {
        Calendar clock = Calendar.getInstance(zone);
        clock.setTimeInMillis(now);
        clock.add(Calendar.MINUTE, 10);
        return clock.getTimeInMillis();
    }

    static Reminder claim(Reminder item, long now) {
        if (!item.claimable(item.version, now)) throw new IllegalArgumentException();
        return restore(item, now, true);
    }

    boolean allowed(Reminder item) {
        return this == CANCEL_DELAY ? item.snoozeUntil != 0 : item.alertOpen;
    }

    /** Only a snooze or its cancellation replaces the current alarm. */
    Reminder replacement(Reminder item, long now) {
        if (!allowed(item)) throw new IllegalArgumentException();
        if (this == CANCEL_DELAY) return restore(item, now, false);
        if (this == CLEAR) throw new IllegalArgumentException(); // CLEAR does not replace the alarm
        return new Reminder(item.id, item.version + 1, item.kind, item.text, item.due,
                WAITING, item.template, item.week, tenMinutesAfter(now, TimeZone.getDefault()), false);
    }

    private static Reminder restore(Reminder item, long now, boolean alert) {
        // A delayed alert normally fires while the next weekly instance is still in the
        // future. Keep that instant, rather than rounding the snoozed time into a new rule.
        long due = item.due;
        if (item.week != 0 && due <= now) {
            due = alert ? Roster.afterDelivery(item, now).due
                    : Recurrence.next(due, now, item.week, false, TimeZone.getDefault());
        }
        return new Reminder(item.id, item.version + 1, item.kind, item.text, due,
                item.week == 0 ? CONSUMED : WAITING, item.template, item.week, 0, alert);
    }
}
