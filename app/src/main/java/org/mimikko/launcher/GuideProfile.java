package org.mimikko.launcher;

import android.content.SharedPreferences;

import java.util.function.BooleanSupplier;

/** Private profile, separate from Launcher3's workspace, role and package readiness. */
final class GuideProfile implements GuidePresenter.Profile {
    private final SharedPreferences prefs;

    GuideProfile(SharedPreferences prefs) {
        this.prefs = prefs;
    }

    GuidePresenter.Entry entry(BooleanSupplier verified) {
        boolean initialized;
        try {
            initialized = prefs.getBoolean("key_inited", false);
        } catch (ClassCastException invalidFlag) {
            initialized = false;
        }
        int version;
        try {
            version = initialized ? prefs.getInt("key_servant_pkg_version", 0) : 0;
        } catch (ClassCastException invalidVersion) {
            version = 0;
        }
        return GuidePresenter.entry(initialized, version, verified);
    }

    void recordPackage() {
        prefs.edit().putInt("key_servant_pkg_version", Preparation.VERSION).apply();
    }

    @Override public void save(String name, GuidePresenter.Career career, String birthday) {
        prefs.edit().putString("key_launcher_name", name)
                .putString("key_career", career.name())
                .putString("key_birthday", birthday)
                .putBoolean("key_inited", true).apply();
    }
}
