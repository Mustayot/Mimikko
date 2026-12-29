package org.mimikko.launcher.companion;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Foreground-only L3 transport changes. No network requests, identifiers or persisted state. */
final class ClassicNetworkInput {
    private final Context app;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private Subscription current;
    private boolean unavailable;

    ClassicNetworkInput(Context context) { app = context.getApplicationContext(); }

    void frame(BooleanSupplier live, Consumer<ClassicConnectivity.Action> trigger) {
        if (!live.getAsBoolean() || unavailable) { stop(); return; }
        if (current != null && !current.live.getAsBoolean()) stop();
        if (current != null || unavailable) return;
        Subscription next = new Subscription(live, trigger);
        try {
            next.manager = app.getSystemService(ConnectivityManager.class);
            if (next.manager == null) { unavailable = true; return; }
            current = next;
            IntentFilter filter = new IntentFilter(ConnectivityManager.CONNECTIVITY_ACTION);
            if (Build.VERSION.SDK_INT >= 33) {
                app.registerReceiver(next, filter, Context.RECEIVER_NOT_EXPORTED);
            } else {
                app.registerReceiver(next, filter);
            }
            next.registered = true;
            next.previous = next.sample(); // Registration is not a transition.
        } catch (RuntimeException unsupported) { unavailable = true; stop(); }
    }

    void stop() {
        Subscription old = current;
        current = null;
        if (old == null) return;
        ui.removeCallbacks(old);
        old.pending = null;
        if (old.registered) {
            try { app.unregisterReceiver(old); }
            catch (RuntimeException unsupported) { unavailable = true; }
        }
    }

    private final class Subscription extends BroadcastReceiver implements Runnable {
        final BooleanSupplier live;
        final Consumer<ClassicConnectivity.Action> trigger;
        ConnectivityManager manager;
        ClassicConnectivity previous, pending;
        boolean registered;

        Subscription(BooleanSupplier live, Consumer<ClassicConnectivity.Action> trigger) {
            this.live = live;
            this.trigger = trigger;
        }

        ClassicConnectivity sample() {
            Network active = manager.getActiveNetwork();
            if (active == null) return ClassicConnectivity.OFFLINE;
            NetworkCapabilities c = manager.getNetworkCapabilities(active);
            if (c == null || c.hasTransport(NetworkCapabilities.TRANSPORT_VPN))
                return ClassicConnectivity.OTHER;
            boolean wifi = c.hasTransport(NetworkCapabilities.TRANSPORT_WIFI);
            boolean mobile = c.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR);
            if (wifi == mobile) return ClassicConnectivity.OTHER;
            return wifi ? ClassicConnectivity.WIFI : ClassicConnectivity.MOBILE;
        }

        @Override public void onReceive(Context context, Intent intent) {
            if (current != this || intent == null || !live.getAsBoolean()
                    || !ConnectivityManager.CONNECTIVITY_ACTION.equals(intent.getAction())) return;
            // L3 observes the route on delivery, then settles that observation.
            // The system's coarse state, not broadcast extras, supplies the sample.
            try { pending = sample(); }
            catch (RuntimeException unsupported) { unavailable = true; stop(); return; }
            ui.removeCallbacks(this);
            if (!ui.postDelayed(this, 500)) pending = null;
        }

        @Override public void run() {
            if (current != this || !live.getAsBoolean()) return;
            ClassicConnectivity now = pending;
            pending = null;
            if (now == null) return;
            ClassicConnectivity.Action action = previous == null ? null : now.enteringFrom(previous);
            previous = now;
            if (action != null && current == this && live.getAsBoolean()) trigger.accept(action);
        }
    }
}
