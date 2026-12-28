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
    private final BooleanSupplier interactiveOwner;
    private final PolicyChanged changed;
    private boolean observing;
    private boolean rendering;
    private boolean shown, touchable;

    public CompanionDisplayControls(SharedPreferences settings, CompoundButton show, CompoundButton touch,
            BooleanSupplier activeOwner) {
        this(settings, show, touch, activeOwner, (visible, interactive, displayChanged, touchChanged) -> {});
    }

    public static CompanionDisplayControls forAssistant(SharedPreferences settings,
            CompoundButton show, CompoundButton touch, BooleanSupplier activeOwner,
            BooleanSupplier interactiveOwner) {
        return new CompanionDisplayControls(settings, show, touch, activeOwner, interactiveOwner,
                (visible, interactive, displayChanged, touchChanged) -> {});
    }

    CompanionDisplayControls(SharedPreferences settings, CompoundButton show, CompoundButton touch,
            BooleanSupplier activeOwner, PolicyChanged changed) {
        this(settings, show, touch, activeOwner, () -> true, changed);
    }

    private CompanionDisplayControls(SharedPreferences settings, CompoundButton show, CompoundButton touch,
            BooleanSupplier activeOwner, BooleanSupplier interactiveOwner, PolicyChanged changed) {
        this.settings = settings;
        this.show = show;
        this.touch = touch;
        this.activeOwner = activeOwner;
        this.interactiveOwner = interactiveOwner;
        this.changed = changed;
        shown = showsCharacter(settings);
        touchable = allowsTouch(settings);
        render();
        bind(show, SHOW, true);
        bind(touch, TOUCH, true);
    }

    static boolean showsCharacter(SharedPreferences settings) { return settings.getBoolean(SHOW, true); }
    static boolean allowsTouch(SharedPreferences settings) { return settings.getBoolean(TOUCH, true); }

    public void bindPositionLock(CompoundButton control) {
        lock = control;
        render();
        bind(control, LOCK, false);
    }

    public void resetPosition(String role) {
        if (!active()) return;
        // Missing role-specific state means no explicit adjustment or reset yet.
        // Write false for an explicit Reset; the legacy unowned slot still only clears.
        String marker = role == null ? PLACED : ClassicAppearance.homePositionPrefix(role) + "placed";
        try {
            if (!settings.getBoolean(marker, role != null)) return;
        } catch (ClassCastException malformed) {
            // Explicit reset can retire a malformed marker without touching the raw coordinates.
        }
        settings.edit().putBoolean(marker, false).apply();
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

    private void bind(CompoundButton control, String key, boolean fallback) {
        control.setOnCheckedChangeListener((button, checked) -> {
            if (rendering) return;
            boolean current = settings.getBoolean(key, fallback);
            if (!active() || !button.isEnabled() || !interactiveOwner.getAsBoolean()
                    || (LOCK.equals(key) && button != lock)) {
                renderChecked(button, current);
                return;
            }
            if (current != checked) {
                settings.edit().putBoolean(key, checked).apply();
            }
            // Settings readback is immediate even when notification delivery is deferred.
            refresh();
        });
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
        renderChecked(show, shown);
        renderChecked(touch, touchable);
        if (lock != null) renderChecked(lock, settings.getBoolean(LOCK, false));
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
