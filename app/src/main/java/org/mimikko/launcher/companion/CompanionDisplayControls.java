package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.widget.CompoundButton;

import java.util.function.BooleanSupplier;

/** M123's independent display/touch rows, shared by the settings route and its Home owner. */
public final class CompanionDisplayControls implements SharedPreferences.OnSharedPreferenceChangeListener {
    static final String LOCK = "key_servant_locked";
    static final String PLACED = "classic_home_position_set";
    private CompoundButton lock;
    private static final String SHOW = "key_servant_enable";
    private static final String TOUCH = "key_servant_touchable";

    interface PolicyChanged { void update(boolean show, boolean touch, boolean displayChanged, boolean touchChanged); }

    private final SharedPreferences settings;
    private final CompoundButton show;
    private final CompoundButton touch;
    private final BooleanSupplier activeOwner;
    private final PolicyChanged changed;
    private boolean observing;
    private boolean shown, touchable;

    public CompanionDisplayControls(SharedPreferences settings, CompoundButton show, CompoundButton touch,
            BooleanSupplier activeOwner) {
        this(settings, show, touch, activeOwner, (visible, interactive, displayChanged, touchChanged) -> {});
    }

    CompanionDisplayControls(SharedPreferences settings, CompoundButton show, CompoundButton touch,
            BooleanSupplier activeOwner, PolicyChanged changed) {
        this.settings = settings;
        this.show = show;
        this.touch = touch;
        this.activeOwner = activeOwner;
        this.changed = changed;
        shown = showsCharacter(settings);
        touchable = allowsTouch(settings);
        render();
        show.setOnClickListener(v -> write(SHOW, show.isChecked()));
        touch.setOnClickListener(v -> write(TOUCH, touch.isChecked()));
    }

    static boolean showsCharacter(SharedPreferences settings) { return settings.getBoolean(SHOW, true); }
    static boolean allowsTouch(SharedPreferences settings) { return settings.getBoolean(TOUCH, true); }

    public void bindPositionLock(CompoundButton control) {
        lock = control;
        render();
        lock.setOnClickListener(v -> {
            if (active() && lock == control && settings.getBoolean(LOCK, false) != lock.isChecked()) {
                settings.edit().putBoolean(LOCK, lock.isChecked()).apply();
            }
            refresh();
        });
    }

    public void resetPosition() {
        // The saved coordinates stay dormant until overwritten together by the next drag.
        if (active() && settings.getBoolean(PLACED, false)) settings.edit().putBoolean(PLACED, false).apply();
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

    private boolean active() { return observing && activeOwner.getAsBoolean(); }

    private void write(String key, boolean value) {
        if (active() && settings.getBoolean(key, true) != value) {
            settings.edit().putBoolean(key, value).apply();
        }
        // SharedPreferences normally notifies on the UI thread. Rendering again is safe when
        // delivery is deferred, and change-only effects keep duplicate callbacks harmless.
        refresh();
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences source, String key) {
        if (source == settings && (key == null || SHOW.equals(key) || TOUCH.equals(key) || LOCK.equals(key))) refresh();
    }

    private void refresh() {
        if (!active()) return;
        boolean visible = showsCharacter(settings);
        boolean interactive = allowsTouch(settings);
        boolean displayChanged = visible != shown;
        boolean touchChanged = interactive != touchable;
        shown = visible;
        touchable = interactive;
        render();
        if (displayChanged || touchChanged) changed.update(visible, interactive, displayChanged, touchChanged);
    }

    private void render() {
        show.setChecked(shown);
        touch.setChecked(touchable);
        if (lock != null) lock.setChecked(settings.getBoolean(LOCK, false));
    }
}
