package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Random;
import java.util.function.IntPredicate;

/** Prepared ServantControllerService.ak lookup for one character and profile. No file or DB I/O. */
final class ClassicActions {
    // The caller joins each action to its category ID and resolves permitted tracks before use.
    static final class Row {
        final String categoryName;
        final String servant;
        final String language;
        final int level;
        final String nickname;
        final ClassicSession.Order order;

        Row(String categoryName, String servant, String language, int level, String nickname,
                ClassicSession.Order order) {
            this.categoryName = Objects.requireNonNull(categoryName);
            this.servant = Objects.requireNonNull(servant);
            this.language = Objects.requireNonNull(language);
            this.level = level;
            this.nickname = nickname;
            this.order = Objects.requireNonNull(order);
            if (categoryName.isEmpty() || order.duration < 0) throw new IllegalArgumentException();
        }
    }

    private static final class Category {
        final int priority;
        final List<ClassicSession.Order> preferred = new ArrayList<>();
        final List<ClassicSession.Order> fallback = new ArrayList<>();

        Category(int priority) { this.priority = priority; }
    }

    private final Map<String, Category> categories = new HashMap<>();
    private final Random random;

    // Build off the UI thread. Preserve source order and multiplicity within each query result.
    ClassicActions(List<Row> rows, String servant, String language, int level, String nickname,
            Random random) {
        this.random = Objects.requireNonNull(random);
        Objects.requireNonNull(servant);
        Objects.requireNonNull(language);
        Objects.requireNonNull(nickname);
        boolean defaultName = nickname.equals("默认称呼");
        for (Row row : rows) {
            if (!servant.equals(row.servant) || !language.equals(row.language)) continue;
            boolean sameLevel = level == row.level;
            // Only the default salutation constrains the preferred query by level.
            boolean preferred = nickname.equals(row.nickname) && (!defaultName || sameLevel);
            if (!preferred && !sameLevel) continue;
            Category group = categories.computeIfAbsent(row.categoryName,
                    ignored -> new Category(row.order.priority));
            if (group.priority != row.order.priority) {
                throw new IllegalArgumentException("Conflicting action category priority");
            }
            if (preferred) group.preferred.add(row.order);
            else group.fallback.add(row.order);
        }
    }

    ClassicSession.Order choose(String action, boolean sleeping, String timeCode, IntPredicate admits) {
        if (action == null || action.isEmpty()) return null;
        if (sleeping && !action.contains("sleep")) {
            boolean wake = action.contains("tap_") || action.equals("awake");
            return pick(wake ? "awake" : "sleep_idle", admits);
        }
        if (timeCode != null && !timeCode.isEmpty()) {
            ClassicSession.Order timed = pick(action + "_" + timeCode, admits);
            if (timed != null) return timed;
        }
        return pick(action, admits);
    }

    // Match the effective named pools, not an unrelated language/level/salutation row.
    // This checks one independently witnessed plain idle/tap chain without consuming the RNG.
    boolean hasQualificationTracks(String witnessedTap) {
        return witnessedTap.startsWith("tap_")
                && hasTracks("idle", false) && hasTracks(witnessedTap, true);
    }

    private boolean hasTracks(String name, boolean voiced) {
        Category group = categories.get(name);
        if (group == null) return false;
        for (ClassicSession.Order order : effective(group)) {
            if (order.duration > 0 && order.body != null
                    && (!voiced || (order.voice != null && order.lip != null))) return true;
        }
        return false;
    }

    private static List<ClassicSession.Order> effective(Category group) {
        return group.preferred.isEmpty() ? group.fallback : group.preferred;
    }

    private ClassicSession.Order pick(String name, IntPredicate admits) {
        Category group = categories.get(name);
        if (group == null || !admits.test(group.priority)) return null;
        List<ClassicSession.Order> choices = effective(group);
        return choices.get(random.nextInt(choices.size()));
    }
}
