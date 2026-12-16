package org.mimikko.launcher.companion;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.Looper;
import android.view.Display;
import android.view.View;

import java.util.List;
import java.util.function.BooleanSupplier;

/** A bounded UI-owned listener, installed only by a qualified current Classic window. */
final class ClassicShakeInput {
    private final View view;
    private final SensorManager sensors;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private Subscription current;
    private boolean unavailable;

    ClassicShakeInput(Context context, View view) {
        this.view = view;
        sensors = sensorManager(context);
        unavailable = sensors == null;
    }

    private static SensorManager sensorManager(Context context) {
        try {
            return context.getSystemService(SensorManager.class);
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    void frame(BooleanSupplier live, Runnable trigger) {
        if (unavailable || !live.getAsBoolean()) {
            stop();
            return;
        }
        if (current != null && !current.live.getAsBoolean()) stop();
        if (current == null) start(live);
        if (current != null && current.live.getAsBoolean() && current.detector.consume()) trigger.run();
    }

    ClassicShake.Tilt tilt() {
        return current != null && current.live.getAsBoolean() ? current.detector.tilt : null;
    }

    private void start(BooleanSupplier live) {
        Subscription next = new Subscription(live);
        try {
            Sensor magnetic = first(Sensor.TYPE_MAGNETIC_FIELD);
            Sensor acceleration = first(Sensor.TYPE_ACCELEROMETER);
            current = next;
            if (magnetic != null && acceleration != null
                    && sensors.registerListener(next, magnetic, SensorManager.SENSOR_DELAY_NORMAL, ui)
                    && sensors.registerListener(next, acceleration, SensorManager.SENSOR_DELAY_NORMAL, ui)) {
                return;
            }
        } catch (RuntimeException notAvailable) {
            // A denied/missing sensor is not a companion renderer failure.
        }
        unavailable = true;
        stop();
    }

    private Sensor first(int type) {
        List<Sensor> matching = sensors.getSensorList(type);
        return matching.isEmpty() ? null : matching.get(0);
    }

    void stop() {
        Subscription old = current;
        current = null;
        if (old != null) {
            old.detector.tilt.retire();
            try {
                sensors.unregisterListener(old);
            } catch (RuntimeException notAvailable) {
                unavailable = true;
            }
        }
    }

    private final class Subscription implements SensorEventListener {
        final BooleanSupplier live;
        final ClassicShake detector = new ClassicShake();

        Subscription(BooleanSupplier live) { this.live = live; }

        @Override public void onSensorChanged(SensorEvent event) {
            if (current != this || !live.getAsBoolean() || event.values.length < 3) return;
            float[] sample = event.values;
            Display display = view.getDisplay();
            int rotation = display == null ? 0 : display.getRotation();
            switch (event.sensor.getType()) {
                case Sensor.TYPE_MAGNETIC_FIELD:
                    detector.magnetic(sample[0], sample[1], sample[2], rotation);
                    break;
                case Sensor.TYPE_ACCELEROMETER:
                    detector.acceleration(sample[0], sample[1], sample[2], rotation);
                    break;
                default:
                    break;
            }
        }

        @Override public void onAccuracyChanged(Sensor sensor, int accuracy) {}
    }
}
