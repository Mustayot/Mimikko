package org.mimikko.launcher.planner;

import android.app.Application;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Intent;
import android.net.Uri;
import android.text.format.DateFormat;

import com.android.launcher3.R;

import java.util.Date;

/** No private task text, alarm-screen privileges or externally routable actions. */
final class ReminderNotices {
    static Notification due(Application app, String channel, Reminder item) {
        PendingIntent clear = action(app, item, AlarmAction.CLEAR);
        PendingIntent snooze = action(app, item, AlarmAction.SNOOZE);
        Intent open = new Intent(app, PlannerActivity.class);
        return builder(app, channel)
                .setContentText(app.getString(R.string.plan_due))
                .setContentIntent(PendingIntent.getActivity(app, 0, open, PendingIntent.FLAG_IMMUTABLE))
                .setDeleteIntent(clear)
                .setAutoCancel(true)
                .addAction(new Notification.Action.Builder(null, app.getString(R.string.alarm_clear), clear).build())
                .addAction(new Notification.Action.Builder(null, app.getString(R.string.alarm_snooze), snooze).build())
                .build();
    }

    static Notification delayed(Application app, String channel, Reminder item) {
        String time = DateFormat.getTimeFormat(app).format(new Date(item.snoozeUntil));
        return builder(app, channel)
                .setContentText(app.getString(R.string.alarm_delay_notice, time))
                .setContentIntent(action(app, item, AlarmAction.CANCEL_DELAY))
                .setOnlyAlertOnce(true)
                .setOngoing(true)
                .build();
    }

    private static Notification.Builder builder(Application app, String channel) {
        return new Notification.Builder(app, channel)
                .setSmallIcon(android.R.drawable.ic_lock_idle_alarm)
                .setContentTitle(app.getString(R.string.plan_title));
    }

    private static PendingIntent action(Application app, Reminder item, AlarmAction action) {
        Intent intent = new Intent(app, ReminderReceiver.class)
                .setAction(ReminderReceiver.COMMAND)
                .setData(Uri.parse("mimikko-reminder://local/" + item.id + "/" + item.version + "/" + action));
        return PendingIntent.getBroadcast(app, 0, intent, PendingIntent.FLAG_IMMUTABLE);
    }

    private ReminderNotices() {}
}
