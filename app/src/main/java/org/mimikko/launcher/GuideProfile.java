package org.mimikko.launcher;

import android.content.SharedPreferences;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.BooleanSupplier;

/** Private profile, separate from Launcher3's workspace, role and package readiness. */
final class GuideProfile implements GuidePresenter.Profile {
    static final String FILE = "first_run";
    static final String INITIALIZED = "key_inited";
    static final String NAME = "key_launcher_name";
    static final String CAREER = "key_career";
    static final String BIRTHDAY = "key_birthday";

    private static final String[] PROFILE_KEYS = {NAME, CAREER, BIRTHDAY, INITIALIZED};
    private static final List<Unconfirmed> UNCONFIRMED = new ArrayList<>();

    static final class WriteFailed extends RuntimeException { }

    /** A failed commit can expose its memory values even when none reached disk. */
    private static final class Unconfirmed {
        final WeakReference<SharedPreferences> owner;
        final Object[] prior = new Object[PROFILE_KEYS.length];

        Unconfirmed(SharedPreferences prefs) {
            owner = new WeakReference<>(prefs);
            Map<String, ?> saved = prefs.getAll();
            for (int i = 0; i < PROFILE_KEYS.length; i++) {
                Object value = saved.get(PROFILE_KEYS[i]);
                prior[i] = value instanceof Set ? new HashSet<>((Set<?>) value) : value;
            }
        }

        @SuppressWarnings("unchecked")
        void restore(SharedPreferences prefs) {
            SharedPreferences.Editor edit = prefs.edit();
            for (int i = 0; i < PROFILE_KEYS.length; i++) {
                String key = PROFILE_KEYS[i];
                Object value = prior[i];
                if (value == null) edit.remove(key);
                else if (value instanceof String) edit.putString(key, (String) value);
                else if (value instanceof Boolean) edit.putBoolean(key, (Boolean) value);
                else if (value instanceof Integer) edit.putInt(key, (Integer) value);
                else if (value instanceof Long) edit.putLong(key, (Long) value);
                else if (value instanceof Float) edit.putFloat(key, (Float) value);
                else if (value instanceof Set) edit.putStringSet(key, (Set<String>) value);
            }
            edit.commit();
        }
    }

    private static Unconfirmed unconfirmed(SharedPreferences prefs) {
        for (Iterator<Unconfirmed> states = UNCONFIRMED.iterator(); states.hasNext();) {
            Unconfirmed state = states.next();
            SharedPreferences owner = state.owner.get();
            if (owner == prefs) return state;
            if (owner == null) states.remove();
        }
        return null;
    }

    static Map<String, ?> committedFields(SharedPreferences prefs) {
        synchronized (UNCONFIRMED) {
            return unconfirmed(prefs) == null ? prefs.getAll() : Collections.emptyMap();
        }
    }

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
        synchronized (UNCONFIRMED) {
            return unconfirmed(prefs) == null && initializedFlag();
        }
    }

    private boolean initializedFlag() {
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
        synchronized (UNCONFIRMED) {
            Unconfirmed state = unconfirmed(prefs);
            try {
                if (state == null) {
                    if (initializedFlag()) return; // An older owner must not replace a committed profile.
                    state = new Unconfirmed(prefs);
                    UNCONFIRMED.add(state);
                }
                if (prefs.edit().putString(NAME, name).putString(CAREER, career.name())
                        .putString(BIRTHDAY, birthday).putBoolean(INITIALIZED, true).commit()) {
                    UNCONFIRMED.remove(state);
                    return;
                }
            } catch (RuntimeException unavailable) {
                // A failed write still needs the same fail-closed treatment.
            }
            if (state != null) {
                try {
                    state.restore(prefs);
                } catch (RuntimeException unavailable) {
                    // Do not trust this in-memory initialization, even if rollback also failed.
                }
            }
            throw new WriteFailed();
        }
    }
}
