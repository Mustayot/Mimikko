package org.mimikko.launcher.planner;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.Executor;

public final class ReminderReceiver extends BroadcastReceiver {
    static final String DUE = "org.mimikko.launcher.REMINDER";
    private static final Executor WORK = Executors.newSingleThreadExecutor();

    @Override public void onReceive(Context context, Intent intent) {
        PendingResult result = goAsync();
        WORK.execute(() -> {
            try {
                Planner planner = Planner.get(context);
                String action = intent.getAction();
                if (DUE.equals(action) && intent.getData() != null) {
                    List<String> path = intent.getData().getPathSegments();
                    if (path.size() == 2) planner.deliver(Long.parseLong(path.get(0)), Long.parseLong(path.get(1)));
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
