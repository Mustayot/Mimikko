package org.mimikko.launcher.planner;

import android.content.Context;
import android.os.VibrationEffect;
import android.os.Vibrator;

/** A single finite signal on the active M222 surface. Called on the main thread. */
final class AlarmVibration {
    // The platform cancellation API is not scoped to our Activity. Never cancel a newer owner.
    private static Object current;
    private final Object token = new Object();
    private final Vibrator motor;
    private boolean attempted;

    AlarmVibration(Context context) {
        motor = device(context);
    }

    static Vibrator device(Context context) {
        try {
            Vibrator motor = context.getSystemService(Vibrator.class);
            return motor != null && motor.hasVibrator() ? motor : null;
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    void play(Runnable unavailable) {
        if (attempted) return;
        attempted = true;
        if (motor == null) {
            unavailable.run();
            return;
        }
        // L3 common/utils/i.cw: 1 s pause, 2 s on. Bound to the existing 30 s signal window
        // even if this owner disappears before its lifecycle callback.
        long[] pattern = new long[20];
        for (int i = 0; i < pattern.length; i += 2) {
            pattern[i] = 1000;
            pattern[i + 1] = 2000;
        }
        try {
            motor.vibrate(VibrationEffect.createWaveform(pattern, -1));
            current = token;
        } catch (RuntimeException failure) {
            unavailable.run();
        }
    }

    void stop() {
        if (current != token) return;
        current = null;
        try {
            motor.cancel();
        } catch (RuntimeException unavailable) {
            // A rejected cancellation cannot extend the finite waveform.
        }
    }
}
