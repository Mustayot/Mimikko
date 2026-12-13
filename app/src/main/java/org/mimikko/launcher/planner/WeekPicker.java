package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.widget.Toast;

import com.android.launcher3.R;

import java.util.function.IntConsumer;

/** ScheduleEditActivity modes and Sunday-first WeekRepeatPicker on platform dialogs. */
final class WeekPicker {
    static void choose(Activity activity, Roster.Template type, int week, IntConsumer save) {
        if (type.flexible()) {
            new AlertDialog.Builder(activity).setTitle(summary(activity, week))
                    .setItems(R.array.roster_modes, (d, which) -> {
                        if (which == 0) save.accept(0);
                        else weekdays(activity, week == 0 ? Recurrence.EVERY_DAY : week, save);
                    }).setNegativeButton(android.R.string.cancel, null).show();
        } else if (type.week == 0) {
            save.accept(0);
        } else {
            weekdays(activity, week, save);
        }
    }

    private static void weekdays(Activity activity, int week, IntConsumer save) {
        boolean[] selected = new boolean[7];
        for (int i = 0; i < selected.length; i++) selected[i] = (week & Recurrence.bit(i)) != 0;
        new AlertDialog.Builder(activity).setTitle(R.string.roster_weekly)
                .setMultiChoiceItems(R.array.roster_days, selected, (d, index, on) -> selected[index] = on)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, which) -> {
                    int mask = 0;
                    for (int i = 0; i < selected.length; i++) {
                        if (selected[i]) mask |= Recurrence.bit(i);
                    }
                    if (mask != 0) save.accept(mask);
                    else {
                        Toast.makeText(activity, R.string.roster_need_day, Toast.LENGTH_LONG).show();
                        weekdays(activity, 0, save);
                    }
                }).show();
    }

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
