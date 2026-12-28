package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.CompoundButton;

import java.util.function.BooleanSupplier;

/** M123 voice controls backed by one private preference store. */
public final class CompanionVoiceControls implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static final String MUTED = "muted";
    private static final String TOUCH_VOICE = "touch_voice";
    private static final String DRESS_UP = "key_servant_dressup_notice";
    private static final String SHAKE_VOICE = "key_servant_gravity_notice";
    private static final String BATTERY_VOICE = "key_servant_battery_notice";
    private static final String NETWORK_VOICE = "key_servant_network_notice";
    private static final String APP_VOICE = "key_servant_app_notice";
    private static final String NOTICES = "key_servant_notice";
    private static final String SYSTEM_NOTICES = "key_servant_system_notice";

    private final SharedPreferences settings;
    private final CompoundButton master;
    private final CompoundButton touch;
    private final CompoundButton dressUp;
    private final CompoundButton shake;
    private final CompoundButton battery;
    private final CompoundButton network;
    private final CompoundButton appVoice;
    private final BooleanSupplier showActivities;
    private final BooleanSupplier visibleOwner;
    private final BooleanSupplier interactiveOwner;
    private final Runnable onRefresh;
    private boolean observing;
    private boolean rendering;

    public static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("home_bird", Context.MODE_PRIVATE);
    }

    static boolean muted(SharedPreferences settings) {
        return settings.getBoolean(MUTED, false);
    }

    static boolean touchEnabled(SharedPreferences settings) {
        return settings.getBoolean(TOUCH_VOICE, true);
    }

    static boolean dressUpEnabled(SharedPreferences settings) {
        return settings.getBoolean(DRESS_UP, false);
    }

    static boolean shakeEnabled(SharedPreferences settings) {
        return settings.getBoolean(SHAKE_VOICE, true);
    }

    static boolean systemNoticesEnabled(SharedPreferences settings) {
        return settings.getBoolean(NOTICES, true) && settings.getBoolean(SYSTEM_NOTICES, true);
    }

    static boolean networkEnabled(SharedPreferences settings) {
        return settings.getBoolean(NETWORK_VOICE, true);
    }

    static boolean batteryEnabled(SharedPreferences settings) {
        return settings.getBoolean(BATTERY_VOICE, true);
    }

    static boolean appVoiceEnabled(SharedPreferences settings) {
        try {
            return settings.getBoolean(APP_VOICE, true);
        } catch (ClassCastException malformed) {
            return false;
        }
    }

    public CompanionVoiceControls(SharedPreferences settings, CompoundButton master, CompoundButton touch,
            BooleanSupplier visibleOwner, Runnable onRefresh) {
        this(settings, master, touch, null, null, () -> false, visibleOwner, onRefresh);
    }

    CompanionVoiceControls(SharedPreferences settings, CompoundButton master, CompoundButton touch,
            CompoundButton shake, CompoundButton battery, BooleanSupplier showActivities,
            BooleanSupplier visibleOwner, Runnable onRefresh) {
        this(settings, master, touch, null, shake, battery, null, null, showActivities, visibleOwner,
                () -> true, onRefresh);
    }

    public static CompanionVoiceControls forAssistant(SharedPreferences settings, CompoundButton master,
            CompoundButton dressUp, CompoundButton shake, CompoundButton touch, CompoundButton battery,
            CompoundButton network, CompoundButton appVoice, BooleanSupplier owner,
            BooleanSupplier interactiveOwner) {
        // M123 can save these choices before an original is active. Home only exposes live rows.
        return new CompanionVoiceControls(settings, master, touch, dressUp, shake, battery, network,
                appVoice, () -> true, owner, interactiveOwner, () -> { });
    }

    private CompanionVoiceControls(SharedPreferences settings, CompoundButton master, CompoundButton touch,
            CompoundButton dressUp, CompoundButton shake, CompoundButton battery, CompoundButton network,
            CompoundButton appVoice,
            BooleanSupplier showActivities,
            BooleanSupplier visibleOwner, BooleanSupplier interactiveOwner, Runnable onRefresh) {
        this.dressUp = dressUp;
        this.settings = settings;
        this.master = master;
        this.touch = touch;
        this.shake = shake;
        this.battery = battery;
        this.network = network;
        this.appVoice = appVoice;
        this.showActivities = showActivities;
        this.visibleOwner = visibleOwner;
        this.interactiveOwner = interactiveOwner;
        this.onRefresh = onRefresh;
        bindVoice(master, MUTED, false);
        bindVoice(touch, TOUCH_VOICE, false);
        bindVoice(dressUp, DRESS_UP, true);
        bindVoice(shake, SHAKE_VOICE, true);
        bindVoice(battery, BATTERY_VOICE, true);
        bindVoice(network, NETWORK_VOICE, true);
        bindVoice(appVoice, APP_VOICE, true);
        render();
    }

    private void bindVoice(CompoundButton control, String key, boolean activityCue) {
        if (control == null) return;
        // Android Switch can commit a thumb drag by changing checked without a click.
        control.setOnCheckedChangeListener((button, checked) -> {
            if (rendering) return;
            boolean masterSwitch = MUTED.equals(key);
            boolean current = masterSwitch ? muted(settings) : activityEnabled(key);
            if (!active() || !button.isEnabled() || !interactiveOwner.getAsBoolean()) {
                renderChecked(button, masterSwitch ? !current : current);
                return;
            }
            boolean requested = masterSwitch ? !checked : checked;
            if ((masterSwitch || (!muted(settings) && (!activityCue || showActivities.getAsBoolean())))
                    && current != requested) {
                settings.edit().putBoolean(key, requested).apply();
            }
            // Re-read the current state even when preference notifications are deferred.
            render();
        });
    }

    private boolean activityEnabled(String key) {
        if (DRESS_UP.equals(key)) return dressUpEnabled(settings);
        if (APP_VOICE.equals(key)) return appVoiceEnabled(settings);
        return settings.getBoolean(key, true);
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
                || DRESS_UP.equals(key) || SHAKE_VOICE.equals(key) || BATTERY_VOICE.equals(key)
                || NETWORK_VOICE.equals(key) || APP_VOICE.equals(key) || NOTICES.equals(key)
                || SYSTEM_NOTICES.equals(key))) {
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
        renderChecked(master, !muted);
        renderChecked(touch, touchEnabled(settings));
        touch.setEnabled(!muted);
        boolean shown = showActivities.getAsBoolean();
        renderActivityVoice(dressUp, DRESS_UP, shown, muted);
        renderActivityVoice(shake, SHAKE_VOICE, shown, muted);
        renderActivityVoice(battery, BATTERY_VOICE, shown, muted);
        renderActivityVoice(network, NETWORK_VOICE, shown, muted);
        renderActivityVoice(appVoice, APP_VOICE, shown, muted);
    }

    private void renderActivityVoice(CompoundButton control, String key, boolean shown, boolean muted) {
        if (control == null) return;
        control.setVisibility(shown ? View.VISIBLE : View.GONE);
        renderChecked(control, activityEnabled(key));
        control.setEnabled(shown && !muted);
    }

    private void renderChecked(CompoundButton control, boolean checked) {
        rendering = true;
        try {
            control.setChecked(checked);
        } finally {
            rendering = false;
        }
    }
}
