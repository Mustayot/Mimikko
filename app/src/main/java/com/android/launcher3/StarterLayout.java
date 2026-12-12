package com.android.launcher3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Independent, small defaults. No vendor package lists, recency or usage data. */
final class StarterLayout {
    interface Resolver {
        /** An available flattened component for this package and serial, or null. */
        String resolve(long serial, String packageName);
    }

    private static final String[][] CATEGORIES = {
        {"com.android.music", "org.videolan.vlc"},
        {"com.android.camera2", "com.android.gallery3d"},
        {"com.android.dialer", "com.android.messaging"},
        {"com.android.calendar", "com.android.contacts"},
        {"com.android.deskclock", "com.android.calculator2"},
        {"com.android.documentsui", "com.android.settings"},
        {"org.mozilla.firefox", "org.chromium.chrome"},
        {"com.android.email", "com.android.browser"}
    };

    static final class Group {
        final int position;
        final List<String> members = new ArrayList<>();

        Group(int position) {
            this.position = position;
        }
    }

    static List<Group> resolve(long serial, Resolver resolver) {
        List<Group> groups = new ArrayList<>();
        if (serial < 0) return groups;
        Set<String> seen = new HashSet<>();
        for (int i = 0; i < CATEGORIES.length; i++) {
            Group group = new Group(i);
            for (String pkg : CATEGORIES[i]) {
                String component = resolver.resolve(serial, pkg);
                if (component != null && seen.add(component)) group.members.add(component);
            }
            if (!group.members.isEmpty()) groups.add(group);
        }
        return groups;
    }
}
