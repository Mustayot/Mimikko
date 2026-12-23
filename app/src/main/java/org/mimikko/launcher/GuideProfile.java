package org.mimikko.launcher;

import android.content.SharedPreferences;

import java.util.function.BooleanSupplier;

/** Private profile, separate from Launcher3's workspace, role and package readiness. */
final class GuideProfile implements GuidePresenter.Profile {
    static final String FILE = "first_run";
    static final String INITIALIZED = "key_inited";
    static final String NAME = "key_launcher_name";
    static final String CAREER = "key_career";
    static final String BIRTHDAY = "key_birthday";

    private final SharedPreferences prefs;

    GuideProfile(SharedPreferences prefs) {
        this.prefs = prefs;
    }

    GuidePresenter.Entry entry(BooleanSupplier verified) {
        boolean initialized = initialized();
        return GuidePresenter.entry(initialized, initialized ? packageVersion() : 0, verified);
    }

    boolean hasCurrentPackageReceipt() {
        return initialized() && packageVersion() == Preparation.VERSION;
    }

    private boolean initialized() {
        try {
            return prefs.getBoolean(INITIALIZED, false);
        } catch (ClassCastException invalidFlag) {
            return false;
        }
    }

    private int packageVersion() {
        try {
            return prefs.getInt("key_servant_pkg_version", 0);
        } catch (ClassCastException invalidVersion) {
            return 0;
        }
    }

    void recordPackage() {
        prefs.edit().putInt("key_servant_pkg_version", Preparation.VERSION).apply();
    }

    @Override public void save(String name, GuidePresenter.Career career, String birthday) {
        prefs.edit().putString(NAME, name)
                .putString(CAREER, career.name())
                .putString(BIRTHDAY, birthday)
                .putBoolean(INITIALIZED, true).apply();
    }
}
