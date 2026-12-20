package org.mimikko.launcher.planner;

import android.app.Application;
import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Intent;
import android.net.Uri;
import android.service.notification.StatusBarNotification;
import android.text.format.DateFormat;

import com.android.launcher3.R;

import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

/** No private task text, alarm-screen privileges or externally routable actions. */
final class ReminderNotices {
    static final int ID = 1;
    private static final Pattern OWNED = Pattern.compile("planner:(alert|delay):[1-9][0-9]*:[1-9][0-9]*");

    static String tag(Reminder item) {
        String phase = item.snoozeUntil == 0 ? "alert" : "delay";
        return "planner:" + phase + ":" + item.id + ":" + item.version;
    }

    static void reconcile(Application app, NotificationManager manager, String channel,
            List<Reminder> entries) {
        if (manager == null) return;
        // A process cut can leave an ongoing notice after a delete, cancellation or edit
        // committed but before cancel() ran. Check even an empty journal. Do not cancel
        // by row ID alone: a newer generation may already have posted its own alert.
        Set<String> current = new HashSet<>();
        for (Reminder item : entries) {
            if (item.alertOpen || (item.snoozeUntil != 0 && item.state == Reminder.State.REQUESTED)) {
                current.add(tag(item));
            }
        }
        try {
            for (StatusBarNotification active : manager.getActiveNotifications()) {
                String tag = active.getTag();
                if (active.getId() == ID && app.getPackageName().equals(active.getPackageName())
                        && channel.equals(active.getNotification().getChannelId())
                        && tag != null && OWNED.matcher(tag).matches() && !current.contains(tag)) {
                    manager.cancel(tag, ID);
                }
            }
        } catch (RuntimeException unavailable) {
            // The next reconciliation retries against a fresh snapshot. Never cancel all.
        }
    }

    static Notification due(Application app, String channel, Reminder item) {
        PendingIntent clear = action(app, item, AlarmAction.CLEAR);
        PendingIntent snooze = action(app, item, AlarmAction.SNOOZE);
        Intent open = PlannerActivity.alertIntent(app, item).putExtra(AlarmTarget.DELIVERED, true);
        return builder(app, channel)
                .setContentText(app.getString(R.string.plan_due))
                .setContentIntent(PendingIntent.getActivity(app, 0, open, PendingIntent.FLAG_IMMUTABLE))
                .setDeleteIntent(clear)
                // Back from the private detail must not consume the alert.
                .setAutoCancel(false)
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
