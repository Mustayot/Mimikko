package org.mimikko.launcher.companion;

import android.Manifest;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Handler;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** A single visible L3 Home window. Transport changes only; never inspect names or open a socket. */
final class ClassicConnectivityInput {
    private final Context app;
    private final Handler ui;
    private Subscription current;
    private boolean unavailable;

    ClassicConnectivityInput(Context context, Handler ui) {
        app = context.getApplicationContext();
        this.ui = ui;
    }

    void frame(BooleanSupplier live, SharedPreferences settings, ClassicPerformer performer) {
        if (current != null && !current.active()) stop();
        if (current != null || unavailable || !live.getAsBoolean()) return;
        try {
            if (app.checkSelfPermission(Manifest.permission.ACCESS_NETWORK_STATE)
                    != PackageManager.PERMISSION_GRANTED) {
                unavailable = true;
                return;
            }
            ConnectivityManager manager = app.getSystemService(ConnectivityManager.class);
            if (manager == null) {
                unavailable = true;
                return;
            }
            // Read a baseline outside the callbacks. A first capabilities report is not a change.
            Network initial = manager.getActiveNetwork();
            ClassicConnectivity baseline = initial == null ? ClassicConnectivity.OFFLINE
                    : transport(manager.getNetworkCapabilities(initial));
            if (!live.getAsBoolean()) return;
            current = new Subscription(manager, initial, baseline, live, action -> {
                if (CompanionVoiceControls.systemNoticesEnabled(settings)) performer.connectivity(action);
            });
            manager.registerDefaultNetworkCallback(current, ui);
        } catch (RuntimeException noCallback) {
            unavailable = true;
            stop();
        }
    }

    void stop() {
        Subscription old = current;
        current = null;
        if (old == null) return;
        old.cancel();
        try {
            old.manager.unregisterNetworkCallback(old);
        } catch (RuntimeException unavailableManager) {
            unavailable = true;
        }
    }

    private static ClassicConnectivity transport(NetworkCapabilities caps) {
        if (caps == null || caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)) {
            return ClassicConnectivity.OTHER;
        }
        boolean wifi = caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI);
        boolean mobile = caps.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR);
        if (wifi == mobile) return ClassicConnectivity.OTHER;
        return wifi ? ClassicConnectivity.WIFI : ClassicConnectivity.MOBILE;
    }

    private final class Subscription extends ConnectivityManager.NetworkCallback {
        final ConnectivityManager manager;
        final BooleanSupplier live;
        final Consumer<ClassicConnectivity.Action> trigger;
        private Network latest;
        private ClassicConnectivity previous;
        private Runnable pending;
        private ClassicConnectivity proposed;

        Subscription(ConnectivityManager manager, Network initial, ClassicConnectivity baseline,
                BooleanSupplier live, Consumer<ClassicConnectivity.Action> trigger) {
            this.manager = manager;
            latest = initial;
            previous = baseline;
            this.live = live;
            this.trigger = trigger;
        }

        boolean active() { return current == this && live.getAsBoolean(); }

        void cancel() {
            if (pending != null) ui.removeCallbacks(pending);
            pending = null;
        }

        @Override public void onAvailable(Network network) {
            if (!active()) return;
            latest = network;
            cancel(); // Do not announce a loss while the replacement awaits its capabilities.
        }

        @Override public void onCapabilitiesChanged(Network network, NetworkCapabilities caps) {
            if (active() && network.equals(latest)) settle(transport(caps));
        }

        @Override public void onLost(Network network) {
            if (!active() || !network.equals(latest)) return;
            latest = null;
            settle(ClassicConnectivity.OFFLINE);
        }

        private void settle(ClassicConnectivity next) {
            // Bandwidth and signal changes on the same route must not starve the 500 ms handoff.
            if (pending != null && proposed == next) return;
            cancel();
            if (previous == next) return;
            proposed = next;
            pending = new Runnable() {
                @Override public void run() {
                    if (pending != this || !active()) return;
                    pending = null;
                    ClassicConnectivity.Action action = next.enteringFrom(previous);
                    previous = next;
                    if (action != null) trigger.accept(action);
                }
            };
            if (!ui.postDelayed(pending, 500)) pending = null;
        }
    }
}
