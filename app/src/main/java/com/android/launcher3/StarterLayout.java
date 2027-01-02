package com.android.launcher3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;

/** Provisional P3 first use. Operates only on the current user's launchable components. */
final class StarterLayout {
    enum Role { DIAL, MESSAGES, BROWSER, CAMERA, EMAIL, MUSIC, GALLERY }

    private static final Role[] PHONE = {
        Role.DIAL, Role.MESSAGES, null, Role.BROWSER, Role.CAMERA
    };
    private static final Role[] TABLET = {
        Role.MESSAGES, Role.EMAIL, Role.BROWSER, null, Role.MUSIC, Role.GALLERY, Role.CAMERA
    };

    static final class Group {
        final int position;
        final List<String> members = new ArrayList<>();

        Group(int position) {
            this.position = position;
        }

        boolean needsFolder() {
            // L3 adds System apps after parsing F. Even a singleton starts as a folder.
            return members.size() > 1 || (members.size() == 1
                    && position == ClassicPresets.GROUPS.length);
        }
    }

    final Map<Integer, String> dock = new LinkedHashMap<>();
    final List<Group> groups = new ArrayList<>();
    final Group system = new Group(ClassicPresets.GROUPS.length);

    /** A chooser is not a default. Only one system activity may break a tie. */
    static String chooseHandler(String resolved, Map<String, Boolean> handlers) {
        if (handlers.containsKey(resolved)) return resolved;
        String system = null;
        for (Map.Entry<String, Boolean> entry : handlers.entrySet()) {
            if (!entry.getValue()) continue;
            if (system != null) return null;
            system = entry.getKey();
        }
        return system;
    }

    static StarterLayout resolve(long serial, int slots, int drawer, Map<String, Boolean> visible,
            Function<Role, String> handler, Function<String, String> renamed) {
        StarterLayout layout = new StarterLayout();
        if (serial < 0 || visible.isEmpty()) return layout;
        // The explicit XML ranks and F entries each insert their own favorite.
        // Deduplicate only the later residual system-app pass against those placements.
        Set<String> placed = new HashSet<>();
        // Never guess ranks on a short/partner layout or displace the drawer button.
        Role[] roles = slots == PHONE.length ? PHONE : TABLET;
        if (slots == roles.length && drawer == slots / 2) {
            for (int rank = 0; rank < slots; rank++) {
                if (rank == drawer) continue;
                String key = handler.apply(roles[rank]);
                if (key != null && visible.containsKey(key)) {
                    layout.dock.put(rank, key);
                    placed.add(key);
                }
            }
        }

        for (int i = 0; i < ClassicPresets.GROUPS.length; i++) {
            Group group = new Group(i);
            for (String original : ClassicPresets.GROUPS[i]) {
                String key = original;
                if (!visible.containsKey(key)) {
                    int slash = key.indexOf('/');
                    String current = renamed.apply(key.substring(0, slash));
                    if (current == null) continue;
                    key = current + key.substring(slash); // Keep the exact class on a rename.
                }
                if (visible.containsKey(key)) {
                    group.members.add(key);
                    placed.add(key);
                }
            }
            if (!group.members.isEmpty()) layout.groups.add(group);
        }
        for (Map.Entry<String, Boolean> app : visible.entrySet()) {
            if (app.getValue() && placed.add(app.getKey())) layout.system.members.add(app.getKey());
        }
        return layout;
    }
}
