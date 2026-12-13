package org.mimikko.launcher.planner;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.Executor;

public final class ReminderReceiver extends BroadcastReceiver {
    static final String DUE = "org.mimikko.launcher.REMINDER";
    static final String COMMAND = "org.mimikko.launcher.REMINDER_ACTION";
    private static final Executor WORK = Executors.newSingleThreadExecutor();

    private static final AtomicBoolean STARTED = new AtomicBoolean();

    /** Heal a committed edit interrupted before its OS request, once per Home process. */
    public static void recoverOnHome(Context context) {
        Context app = context.getApplicationContext();
        if (!STARTED.compareAndSet(false, true)) return;
        WORK.execute(() -> {
            try {
                if (app.getDatabasePath("planner.db").exists()) Planner.get(app).reconcile();
            } catch (RuntimeException unavailable) {
                STARTED.set(false);
            }
        });
    }

    @Override public void onReceive(Context context, Intent intent) {
        PendingResult result = goAsync();
        WORK.execute(() -> {
            try {
                Planner planner = Planner.get(context);
                String action = intent.getAction();
                if ((DUE.equals(action) || COMMAND.equals(action)) && intent.getData() != null) {
                    List<String> path = intent.getData().getPathSegments();
                    if (DUE.equals(action) && path.size() == 2) {
                        planner.deliver(Long.parseLong(path.get(0)), Long.parseLong(path.get(1)));
                    } else if (COMMAND.equals(action) && path.size() == 3) {
                        planner.act(Long.parseLong(path.get(0)), Long.parseLong(path.get(1)),
                                AlarmAction.valueOf(path.get(2)));
                    }
                } else if (Intent.ACTION_BOOT_COMPLETED.equals(action) || Intent.ACTION_TIME_CHANGED.equals(action)
                        || Intent.ACTION_TIMEZONE_CHANGED.equals(action) || Intent.ACTION_MY_PACKAGE_REPLACED.equals(action)) {
                    planner.reconcile();
                }
            } catch (RuntimeException unavailable) {
                // Retry pending rows on the next planner open; never log journal content.
            } finally {
                result.finish();
            }
        });
    }
}
