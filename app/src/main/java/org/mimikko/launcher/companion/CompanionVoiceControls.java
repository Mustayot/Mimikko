package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.CheckBox;

import java.util.function.BooleanSupplier;

/** M123 voice controls backed by one private preference store. */
public final class CompanionVoiceControls implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static final String MUTED = "muted";
    private static final String TOUCH_VOICE = "touch_voice";
    private static final String SHAKE_VOICE = "key_servant_gravity_notice";

    private final SharedPreferences settings;
    private final CheckBox master;
    private final CheckBox touch;
    private final CheckBox shake;
    private final BooleanSupplier showShake;
    private final BooleanSupplier visibleOwner;
    private final Runnable onRefresh;
    private boolean observing;

    public static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("home_bird", Context.MODE_PRIVATE);
    }

    static boolean muted(SharedPreferences settings) {
        return settings.getBoolean(MUTED, false);
    }

    static boolean touchEnabled(SharedPreferences settings) {
        return settings.getBoolean(TOUCH_VOICE, true);
    }

    static boolean shakeEnabled(SharedPreferences settings) {
        return settings.getBoolean(SHAKE_VOICE, true);
    }

    public CompanionVoiceControls(SharedPreferences settings, CheckBox master, CheckBox touch,
            BooleanSupplier visibleOwner, Runnable onRefresh) {
        this(settings, master, touch, null, () -> false, visibleOwner, onRefresh);
    }

    CompanionVoiceControls(SharedPreferences settings, CheckBox master, CheckBox touch,
            CheckBox shake, BooleanSupplier showShake, BooleanSupplier visibleOwner, Runnable onRefresh) {
        this.settings = settings;
        this.master = master;
        this.touch = touch;
        this.shake = shake;
        this.showShake = showShake;
        this.visibleOwner = visibleOwner;
        this.onRefresh = onRefresh;
        master.setOnClickListener(v -> {
            if (!active()) return;
            boolean requested = !master.isChecked();
            if (muted(settings) != requested) settings.edit().putBoolean(MUTED, requested).apply();
            else refresh();
        });
        touch.setOnClickListener(v -> {
            if (!active()) return;
            boolean requested = touch.isChecked();
            if (!muted(settings) && touchEnabled(settings) != requested) {
                settings.edit().putBoolean(TOUCH_VOICE, requested).apply();
            } else {
                refresh();
            }
        });
        if (shake != null) shake.setOnClickListener(v -> {
            if (!active()) return;
            boolean requested = shake.isChecked();
            if (showShake.getAsBoolean() && !muted(settings) && shakeEnabled(settings) != requested) {
                settings.edit().putBoolean(SHAKE_VOICE, requested).apply();
            } else {
                refresh();
            }
        });
        render();
    }

    public void attach() {
        if (observing) return;
        observing = true;
        settings.registerOnSharedPreferenceChangeListener(this);
        refresh();
    }

    public void detach() {
        if (!observing) return;
        observing = false;
        settings.unregisterOnSharedPreferenceChangeListener(this);
    }

    private boolean active() {
        return observing && visibleOwner.getAsBoolean();
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences preferences, String key) {
        if (preferences == settings && (key == null || MUTED.equals(key) || TOUCH_VOICE.equals(key)
                || SHAKE_VOICE.equals(key))) {
            refresh();
        }
    }

    void refresh() {
        if (!active()) return;
        render();
        onRefresh.run();
    }

    private void render() {
        boolean muted = muted(settings);
        master.setChecked(!muted);
        touch.setChecked(touchEnabled(settings));
        touch.setEnabled(!muted);
        if (shake != null) {
            boolean shown = showShake.getAsBoolean();
            shake.setVisibility(shown ? View.VISIBLE : View.GONE);
            shake.setChecked(shakeEnabled(settings));
            shake.setEnabled(shown && !muted);
        }
    }
}
