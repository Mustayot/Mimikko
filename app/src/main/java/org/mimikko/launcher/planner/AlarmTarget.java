package org.mimikko.launcher.planner;

import java.util.List;

/** An immutable alert target carries identity only, never the private reminder text. */
final class AlarmTarget {
    static final String ACTION = "org.mimikko.launcher.OPEN_ALARM_ALERT";
    static final String DELIVERED = "org.mimikko.launcher.FROM_DUE_NOTIFICATION";
    private static final String PREFIX = "mimikko-reminder://local/alert/";

    final long id;
    final long version;

    AlarmTarget(long id, long version) {
        if (id <= 0 || version <= 0) throw new IllegalArgumentException();
        this.id = id;
        this.version = version;
    }

    String uri() {
        return PREFIX + id + "/" + version;
    }

    static AlarmTarget parse(String uri) {
        if (uri == null || !uri.startsWith(PREFIX) || uri.length() > PREFIX.length() + 39) return null;
        String[] path = uri.substring(PREFIX.length()).split("/", -1);
        if (path.length != 2) return null;
        try {
            AlarmTarget target = new AlarmTarget(Long.parseLong(path[0]), Long.parseLong(path[1]));
            return target.uri().equals(uri) ? target : null;
        } catch (IllegalArgumentException invalid) {
            return null;
        }
    }

    Reminder find(List<Reminder> entries) {
        for (Reminder item : entries) {
            if (item.id == id && item.version == version && item.alertOpen) return item;
        }
        return null;
    }
}
