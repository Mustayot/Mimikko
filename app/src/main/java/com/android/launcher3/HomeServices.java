package com.android.launcher3;

import android.view.View;
import android.view.ViewGroup;

import org.mimikko.launcher.assistant.ServiceCards;
import org.mimikko.launcher.companion.HomeCompanion;

/** Services is bound with the desktop, not with an optional Companion renderer or role. */
final class HomeServices {
    private final Launcher launcher;
    private final ServiceCards cards;
    private final ViewGroup settingsSlot, fixtureSlot;
    private Controls pending, controls;
    private boolean disposed;

    HomeServices(Launcher launcher, ViewGroup parent) {
        this.launcher = launcher;
        View page = launcher.getLayoutInflater().inflate(R.layout.home_services, parent, false);
        page.setSaveFromParentEnabled(false); // Preferences, not old hierarchy snapshots.
        settingsSlot = page.findViewById(R.id.service_role_settings);
        fixtureSlot = page.findViewById(R.id.service_role_fixture);
        cards = new ServiceCards(launcher, page);
        launcher.addToCustomContentPage(page, null, launcher.getString(R.string.service_title));
    }

    static final class Controls {
        final View settings, fixtures;

        private Controls(View settings, View fixtures) {
            this.settings = settings;
            this.fixtures = fixtures;
        }
    }

    Controls prepareRoleControls() {
        if (disposed || pending != null || controls != null) {
            throw new IllegalStateException("Services role already bound or pending");
        }
        pending = new Controls(
                launcher.getLayoutInflater().inflate(R.layout.companion_settings, settingsSlot, false),
                launcher.getLayoutInflater().inflate(R.layout.companion_fixture_controls, fixtureSlot, false));
        return pending;
    }

    void attachRole(Controls next, HomeCompanion owner) {
        if (disposed || owner == null || next == null || next != pending || controls != null) {
            throw new IllegalStateException("Services role owner changed");
        }
        pending = null;
        controls = next;
        settingsSlot.addView(next.settings);
        fixtureSlot.addView(next.fixtures);
        cards.setWardrobe(owner);
    }

    void clearRole() {
        pending = null;
        if (controls == null) return;
        Controls old = controls;
        controls = null;
        cards.setWardrobe(null);
        settingsSlot.removeView(old.settings);
        fixtureSlot.removeView(old.fixtures);
    }

    void refreshWeather() {
        if (!disposed) cards.refreshWeather();
    }

    void dispose() {
        if (disposed) return;
        disposed = true;
        clearRole();
        cards.dispose();
    }
}
