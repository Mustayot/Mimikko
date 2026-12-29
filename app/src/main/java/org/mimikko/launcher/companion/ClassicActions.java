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
    interface SelectionGate {
        boolean allows(String request, String category, ClassicSession.Order selected);
    }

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
    private final SelectionGate gate;

    private ClassicActions(ClassicActions source, SelectionGate gate) {
        categories.putAll(source.categories);
        random = source.random;
        this.gate = Objects.requireNonNull(gate);
    }

    /** Preserve row order, time rules, priorities and random choice. Reject only after selection. */
    ClassicActions guardSelection(SelectionGate gate) {
        if (this.gate != null) throw new IllegalStateException("Already guarded");
        return new ClassicActions(this, gate);
    }

    // Build off the UI thread. Preserve source order and multiplicity within each query result.
    ClassicActions(List<Row> rows, String servant, String language, int level, String nickname,
            Random random) {
        this.random = Objects.requireNonNull(random);
        gate = null;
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
            String category = wake ? "awake" : "sleep_idle";
            return checked(action, category, pick(category, admits));
        }
        if (timeCode != null && !timeCode.isEmpty()) {
            String category = action + "_" + timeCode;
            ClassicSession.Order timed = pick(category, admits);
            if (timed != null) return checked(action, category, timed);
        }
        return checked(action, action, pick(action, admits));
    }

    private ClassicSession.Order checked(String request, String category, ClassicSession.Order selected) {
        // A rejected choice is not a missing category. Never fall back, re-roll, or synthesize.
        return selected == null || gate == null || gate.allows(request, category, selected)
                ? selected : null;
    }

    // Membership of the exact witnessed rows in the non-timecoded effective profile pools.
    // Does not choose a random row or confer anything about rendering/audio by itself.
    boolean matchesPlaybackProof(ClassicPlaybackProof proof) {
        return matchesBasePair(proof.idle, proof.tapName, proof.tap);
    }

    boolean matchesBasePair(ClassicSession.Order idle, String tapName, ClassicSession.Order tap) {
        return includes("idle", idle) && includes(tapName, tap);
    }

    private boolean includes(String name, ClassicSession.Order order) {
        Category category = categories.get(name);
        if (category == null) return false;
        for (ClassicSession.Order row : effective(category)) {
            if (ClassicPlaybackProof.sameOrder(order, row)) return true;
        }
        return false;
    }

    boolean hasVoicedBase(String name) { return hasVoice(categories.get(name)); }

    // Roster discovery must respect the same effective timed pool without rolling a row.
    // A timed category that exists but is silent still takes precedence over the base.
    boolean hasVoicedFor(String name, String timeCode) {
        Category timed = timeCode.isEmpty() ? null : categories.get(name + "_" + timeCode);
        return timed != null ? hasVoice(timed) : hasVoicedBase(name);
    }

    private static boolean hasVoice(Category category) {
        if (category == null) return false;
        for (ClassicSession.Order row : effective(category)) {
            if (row.voice != null && row.duration > 0) return true;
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
