package com.android.launcher3;

import java.util.Objects;
import java.util.function.IntSupplier;

/** One installed M266 animation during one eligible window episode. No clock callbacks. */
final class FloatingServantPlayback<T> {
    interface Port<T> {
        void install(T clip);
        boolean running(T clip);
        void start(T clip);
        void stop(T clip);
    }

    private final T idle;
    private final T sleep;
    private final IntSupplier localHour;
    private final Port<T> port;
    private static final class Episode<T> {
        final T clip;
        Episode(T clip) { this.clip = clip; }
    }

    private Episode<T> active;

    FloatingServantPlayback(T idle, T sleep, IntSupplier localHour, Port<T> port) {
        this.idle = Objects.requireNonNull(idle);
        this.sleep = sleep;
        this.localHour = Objects.requireNonNull(localHour);
        this.port = Objects.requireNonNull(port);
    }

    void present(boolean eligible) {
        if (!eligible) {
            Episode<T> previous = active;
            active = null;
            if (previous != null && port.running(previous.clip) && active == null) {
                port.stop(previous.clip);
            }
            return;
        }
        Episode<T> owner = active;
        if (owner == null) {
            // axw$1 chooses idle or sleep using d.asF(): [23:00, 06:00) in local time.
            // Sample once on entry; repeated visible-window callbacks are not clock ticks.
            int hour = sleep == null ? -1 : localHour.getAsInt();
            owner = new Episode<>(hour >= 0 && (hour < 6 || hour == 23) ? sleep : idle);
            active = owner;
            port.install(owner.clip);
        }
        if (active == owner && !port.running(owner.clip) && active == owner) port.start(owner.clip);
    }
}
