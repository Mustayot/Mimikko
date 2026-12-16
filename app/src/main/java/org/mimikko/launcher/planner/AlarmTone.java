package org.mimikko.launcher.planner;

import java.net.URI;
import java.util.Locale;
import java.util.Objects;

/** Private signal settings for the foreground reminder screen, not the notification channel. */
final class AlarmTone {
    enum Mode {
        // L3 RingType codes are stable. Existing local records did not choose a foreground signal.
        COMPANION(0), SYSTEM(1), CUSTOM(2), VIBRATE(3), UNCHANGED(-1), UNAVAILABLE(-2);

        final int code;
        Mode(int code) { this.code = code; }
    }

    final Mode mode;
    final String source;

    final boolean vibrate;

    private AlarmTone(Mode mode, String source) {
        this(mode, source, mode == Mode.VIBRATE);
    }

    private AlarmTone(Mode mode, String source, boolean vibrate) {
        this.vibrate = vibrate;
        this.mode = mode;
        this.source = source;
    }

    AlarmTone withVibration(boolean enabled) {
        if (mode == Mode.UNAVAILABLE || mode == Mode.VIBRATE || enabled == vibrate) return this;
        return new AlarmTone(mode, source, enabled);
    }

    static AlarmTone restore(int code, String source, String ownPackage) {
        for (Mode mode : Mode.values()) {
            if (mode.code != code) continue;
            if (mode == Mode.CUSTOM) {
                AlarmTone tone = custom(source, ownPackage);
                return tone == null ? new AlarmTone(Mode.UNAVAILABLE, null) : tone;
            }
            if (source == null) return new AlarmTone(mode, null);
            break;
        }
        return new AlarmTone(Mode.UNAVAILABLE, null);
    }

    static AlarmTone custom(String source, String ownPackage) {
        if (source == null || source.length() > 2048 || ownPackage == null) return null;
        try {
            URI parsed = URI.create(source);
            String authority = parsed.getRawAuthority();
            String path = parsed.getRawPath();
            if (!"content".equals(parsed.getScheme()) || authority == null
                    || !authority.matches("[A-Za-z0-9._-]+") || path == null || path.length() <= 1
                    || parsed.getRawQuery() != null || parsed.getRawFragment() != null) return null;
            String provider = authority.toLowerCase(Locale.ROOT);
            String own = ownPackage.toLowerCase(Locale.ROOT);
            if (provider.equals(own) || provider.startsWith(own + ".")) return null;
            return new AlarmTone(Mode.CUSTOM, source);
        } catch (IllegalArgumentException invalid) {
            return null;
        }
    }

    static String selected(String data, String[] items, String ownPackage) {
        if (items != null && (items.length != 1 || items[0] == null
                || (data != null && !data.equals(items[0])))) return null;
        String source = items == null ? data : items[0];
        return custom(source, ownPackage) == null ? null : source;
    }

    @Override public boolean equals(Object other) {
        if (!(other instanceof AlarmTone)) return false;
        AlarmTone tone = (AlarmTone) other;
        return mode == tone.mode && vibrate == tone.vibrate && Objects.equals(source, tone.source);
    }

    @Override public int hashCode() {
        return Objects.hash(mode, source, vibrate);
    }

    static final class Request {
        private Request() { }
    }

    /** Owned by one editor. Only Save outside this class can commit the signal to a task. */
    static final class Draft {
        private AlarmTone current;
        private Request pending;
        private boolean retired;

        Draft(AlarmTone initial) { current = Objects.requireNonNull(initial); }
        AlarmTone current() { return current; }

        Request request() {
            if (retired) return null;
            pending = new Request();
            return pending;
        }

        boolean complete(Request owner, AlarmTone selected) {
            if (retired || owner == null || pending != owner) return false;
            pending = null;
            if (selected != null) current = selected.withVibration(current.vibrate);
            return true;
        }

        boolean select(AlarmTone chosen) {
            if (retired || chosen == null) return false;
            pending = null;
            current = chosen.withVibration(current.vibrate);
            return true;
        }

        void vibration(boolean enabled) {
            if (!retired && pending == null) current = current.withVibration(enabled);
        }

        void retire() {
            retired = true;
            pending = null;
        }
    }
}
