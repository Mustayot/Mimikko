package org.mimikko.launcher.assistant;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.util.Log;

import java.util.TimeZone;
import java.util.function.LongSupplier;
import java.util.function.Supplier;

/** P8 palette observation while a Launcher AppWidgetHost is listening. */
public final class WeatherClockRefresh {
    private final Context owner;
    private final Supplier<int[]> hosted;
    private final LongSupplier now;
    private BroadcastReceiver receiver;
    private Boolean displayedNight;

    public WeatherClockRefresh(Context owner, Supplier<int[]> hosted) {
        this(owner, hosted, System::currentTimeMillis);
    }

    WeatherClockRefresh(Context owner, Supplier<int[]> hosted, LongSupplier now) {
        this.owner = owner;
        this.hosted = hosted;
        this.now = now;
    }

    public void start() {
        if (receiver != null) return;
        receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context context, Intent intent) {
                if (receiver != this) return;
                String action = intent.getAction();
                if (Intent.ACTION_TIME_TICK.equals(action) || Intent.ACTION_TIME_CHANGED.equals(action)
                        || Intent.ACTION_TIMEZONE_CHANGED.equals(action)) refresh();
                else if (Intent.ACTION_CONFIGURATION_CHANGED.equals(action)
                        || Intent.ACTION_LOCALE_CHANGED.equals(action))
                    refreshDecoration();
            }
        };
        IntentFilter filter = new IntentFilter(Intent.ACTION_TIME_TICK);
        filter.addAction(Intent.ACTION_TIME_CHANGED);
        filter.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        filter.addAction(Intent.ACTION_CONFIGURATION_CHANGED);
        filter.addAction(Intent.ACTION_LOCALE_CHANGED);
        try {
            if (Build.VERSION.SDK_INT >= 33) owner.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED);
            else owner.registerReceiver(receiver, filter);
        } catch (RuntimeException unavailable) {
            receiver = null;
            Log.w("WeatherClock", "Local clock observation unavailable");
        }
        refreshDecoration();
        refresh();
    }

    private void refreshDecoration() {
        try {
            WeatherClock.refreshHostedDecoration(owner, hosted.get());
        } catch (RuntimeException unavailable) {
            Log.w("WeatherClock", "Hosted widget decoration unavailable");
        }
    }

    public void stop() {
        BroadcastReceiver previous = receiver;
        receiver = null;
        displayedNight = null;
        if (previous == null) return;
        try {
            owner.unregisterReceiver(previous);
        } catch (RuntimeException unavailable) {
            Log.w("WeatherClock", "Local clock observer already unavailable");
        }
    }

    private void refresh() {
        boolean night = WeatherClock.nightAt(now.getAsLong(), TimeZone.getDefault());
        if (displayedNight != null && displayedNight == night) return;
        try {
            WeatherClock.refreshHostedAppearance(owner, hosted.get(), night);
            displayedNight = night;
        } catch (RuntimeException unavailable) {
            Log.w("WeatherClock", "Hosted widget appearance unavailable");
        }
    }
}
