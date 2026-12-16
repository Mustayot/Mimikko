package org.mimikko.launcher.companion;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.BatteryManager;
import android.os.Build;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Receives only local, protected system battery events for one live foreground window. */
final class ClassicPowerInput {
    private final Context app;
    private Subscription current;
    private boolean unavailable;

    ClassicPowerInput(Context context) { app = context.getApplicationContext(); }

    void frame(BooleanSupplier live, Consumer<ClassicPower.Action> trigger) {
        if (!live.getAsBoolean() || unavailable) {
            stop();
            return;
        }
        if (current != null && !current.live.getAsBoolean()) stop();
        if (current != null) return;

        Subscription next = new Subscription(live, trigger);
        IntentFilter filter = new IntentFilter(Intent.ACTION_BATTERY_CHANGED);
        filter.addAction(Intent.ACTION_POWER_CONNECTED);
        filter.addAction(Intent.ACTION_POWER_DISCONNECTED);
        current = next;
        try {
            Intent initial = Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU
                    ? app.registerReceiver(next, filter, Context.RECEIVER_NOT_EXPORTED)
                    : app.registerReceiver(next, filter);
            next.sample(initial, true); // It can also arrive as an initial sticky callback.
        } catch (RuntimeException notAvailable) {
            unavailable = true;
            stop();
        }
    }

    void stop() {
        Subscription old = current;
        current = null;
        if (old != null) {
            try {
                app.unregisterReceiver(old);
            } catch (RuntimeException notAvailable) {
                unavailable = true;
            }
        }
    }

    private final class Subscription extends BroadcastReceiver {
        final BooleanSupplier live;
        final Consumer<ClassicPower.Action> trigger;
        final ClassicPower state = new ClassicPower();

        Subscription(BooleanSupplier live, Consumer<ClassicPower.Action> trigger) {
            this.live = live;
            this.trigger = trigger;
        }

        @Override public void onReceive(Context context, Intent intent) {
            if (current != this || !live.getAsBoolean() || intent == null) return;
            String action = intent.getAction();
            ClassicPower.Action reaction = null;
            if (Intent.ACTION_BATTERY_CHANGED.equals(action)) {
                reaction = sample(intent, isInitialStickyBroadcast());
            } else if (Intent.ACTION_POWER_CONNECTED.equals(action) && !isInitialStickyBroadcast()) {
                reaction = state.connected();
            } else if (Intent.ACTION_POWER_DISCONNECTED.equals(action) && !isInitialStickyBroadcast()) {
                state.disconnected(); // Episode control only; never an unplug/level reaction.
            }
            if (reaction != null && live.getAsBoolean()) trigger.accept(reaction);
        }

        ClassicPower.Action sample(Intent intent, boolean sticky) {
            if (intent == null || !Intent.ACTION_BATTERY_CHANGED.equals(intent.getAction())) return null;
            return state.sample(intent.getIntExtra(BatteryManager.EXTRA_PLUGGED, -1),
                    intent.getIntExtra(BatteryManager.EXTRA_LEVEL, -1),
                    intent.getIntExtra(BatteryManager.EXTRA_SCALE, -1), sticky);
        }
    }
}
