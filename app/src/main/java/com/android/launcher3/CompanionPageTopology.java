package com.android.launcher3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Collection;
import java.util.List;
import java.util.Set;

/**
 * Transaction plan for a distinct optional desktop page. Not a Launcher bind, data migration, or
 * media grant. A parked ID stays durable so its screens/cells cannot become an orphan or be reused.
 */
final class CompanionPageTopology {
    static final long STRUCTURAL_HOME = 0;
    static final long COMPANION = 1000;
    static final long SERVICES = -301;
    static final long MISSING = Long.MIN_VALUE;

    private CompanionPageTopology() {}

    static final class Snapshot {
        final long revision;
        final boolean present;
        final long defaultHome;
        final long reveal;
        final List<Long> durableOrder;

        private Snapshot(long revision, boolean present, long defaultHome, long reveal, List<Long> order) {
            this.revision = revision;
            this.present = present;
            this.defaultHome = defaultHome;
            this.reveal = reveal;
            durableOrder = Collections.unmodifiableList(new ArrayList<>(order));
        }

        /** Only for a previously verified topology record, never inferred from the presence of ID 1000. */
        static Snapshot fromRecord(long revision, boolean present, long defaultHome, long reveal,
                List<Long> durableOrder) {
            if (revision < 1 || !validOrder(durableOrder) || !durableOrder.contains(COMPANION)
                    || !isVisibleDesktop(present, durableOrder, defaultHome)
                    || (reveal != SERVICES && !isVisibleDesktop(present, durableOrder, reveal))) {
                return null;
            }
            return new Snapshot(revision, present, defaultHome, reveal, durableOrder);
        }

        List<Long> visibleDesktop() {
            List<Long> visible = new ArrayList<>(durableOrder);
            if (!present) visible.remove(Long.valueOf(COMPANION));
            return Collections.unmodifiableList(visible);
        }

        /** Existing M159 snapshots address desktop cells by ordinal, with structural ID 0 first. */
        List<Long> legacyBackupOrder() {
            List<Long> ordinary = new ArrayList<>(durableOrder);
            ordinary.remove(Long.valueOf(COMPANION));
            ordinary.remove(Long.valueOf(STRUCTURAL_HOME));
            ordinary.add(0, STRUCTURAL_HOME);
            return Collections.unmodifiableList(ordinary);
        }

        boolean matches(Snapshot other) {
            return other != null && revision == other.revision && present == other.present
                    && defaultHome == other.defaultHome && reveal == other.reveal
                    && durableOrder.equals(other.durableOrder);
        }
    }

    /**
     * A one-time claim requires a complete existing screen order and exact checks for both orphan
     * cell rows and in-flight allocations. If the ID is in use, leave the existing layout alone.
     * First creation inserts at index zero. An established #299 profile retains its existing
     * selection, page zero and every existing cell; this plan does not reinterpret those cells.
     */
    static Snapshot claim(List<Long> ordinary, Set<Long> occupiedOrPending, boolean originallyPresent,
            boolean firstCreation, long defaultHome, long reveal) {
        if (!validOrder(ordinary) || occupiedOrPending == null || ordinary.contains(COMPANION)
                || occupiedOrPending.contains(COMPANION)) return null;
        List<Long> next = new ArrayList<>(ordinary);
        boolean firstRole = firstCreation && originallyPresent;
        next.add(firstRole ? 0 : next.size(), COMPANION);
        return Snapshot.fromRecord(1L, originallyPresent,
                firstRole ? COMPANION : defaultHome, firstRole && reveal == STRUCTURAL_HOME ? COMPANION : reveal,
                next);
    }

    /**
     * On removal, park the durable page and preserve its cells/widget IDs. On explicit re-add,
     * position it after all ordinary pages and before the transient Overview Add card.
     * Nothing goes to disk or the UI until an exact fresh snapshot is checked in the same transaction.
     */
    static Snapshot changeVisibility(Snapshot current, Snapshot expected, boolean makePresent) {
        if (current == null || !current.matches(expected) || current.present == makePresent
                || current.revision == Long.MAX_VALUE) return null;
        List<Long> next = new ArrayList<>(current.durableOrder);
        long home = current.defaultHome, reveal = current.reveal;
        if (makePresent) {
            next.remove(Long.valueOf(COMPANION));
            next.add(COMPANION);
        } else {
            // Donor denies removing selected Home. If an independent removal must be supported,
            // the safe candidate fallback is the stable ordinary home, never Services or a tile.
            if (home == COMPANION) home = STRUCTURAL_HOME;
            if (reveal == COMPANION) {
                int roleIndex = next.indexOf(COMPANION);
                reveal = roleIndex + 1 < next.size() ? next.get(roleIndex + 1) : home;
            }
        }
        return Snapshot.fromRecord(current.revision + 1, makePresent, home, reveal, next);
    }

    static Snapshot selectHome(Snapshot current, Snapshot expected, long home) {
        if (current == null || !current.matches(expected) || current.revision == Long.MAX_VALUE
                || home == current.defaultHome) return null;
        return Snapshot.fromRecord(current.revision + 1, current.present, home, current.reveal,
                current.durableOrder);
    }

    /** A queued ordinary reorder cannot unpark, resurrect, move, or relabel the Companion row. */
    static Snapshot reorderOrdinary(Snapshot current, Snapshot expected, List<Long> ordinary) {
        if (current == null || !current.matches(expected) || current.revision == Long.MAX_VALUE
                || !validOrder(ordinary) || ordinary.contains(COMPANION)) return null;
        List<Long> before = new ArrayList<>(current.durableOrder);
        int index = before.indexOf(COMPANION);
        before.remove(index);
        if (before.equals(ordinary) || !new HashSet<>(before).equals(new HashSet<>(ordinary))) return null;
        List<Long> next = new ArrayList<>(ordinary);
        next.add(index, COMPANION);
        return Snapshot.fromRecord(current.revision + 1, current.present, current.defaultHome, current.reveal,
                next);
    }

    /**
     * Native ordinary order may omit unrelated screens or contain ephemeral negatives. Omission is
     * not deletion. Existing typed role keeps its rank boundary and only explicit allocations may
     * introduce ordinary IDs.
     */
    static Snapshot ordinaryOrder(Snapshot current, List<Long> requested, Collection<Long> newIds) {
        if (current == null || requested == null || newIds == null || current.revision == Long.MAX_VALUE) return null;
        Set<Long> allowed = new HashSet<>(current.durableOrder);
        Set<Long> admitted = new HashSet<>();
        for (Long id : newIds) {
            if (id == null || id <= 0 || id == COMPANION || !admitted.add(id)) return null;
        }
        allowed.addAll(admitted);
        Set<Long> arranged = new LinkedHashSet<>();
        for (Long id : requested) {
            if (id == null) return null;
            if (id < 0 || id == COMPANION) continue;
            if (!allowed.contains(id) || !arranged.add(id)) return null;
        }
        if (!arranged.containsAll(admitted)) return null;
        for (long id : current.durableOrder) if (id != COMPANION) arranged.add(id);
        List<Long> next = new ArrayList<>(arranged);
        next.add(current.durableOrder.indexOf(COMPANION), COMPANION);
        if (next.equals(current.durableOrder)) return current;
        return Snapshot.fromRecord(current.revision + 1, current.present, current.defaultHome, current.reveal, next);
    }

    /** Scope bind acceptance to the exact committed snapshot and the owning view/loader ticket. */
    static boolean acceptsBind(Snapshot live, Snapshot captured, Object owner, Object capturedOwner) {
        return owner != null && owner == capturedOwner && live != null && live.matches(captured);
    }

    private static boolean validOrder(List<Long> ids) {
        if (ids == null || !ids.contains(STRUCTURAL_HOME)) return false;
        Set<Long> seen = new HashSet<>();
        for (Long id : ids) if (id == null || id < 0 || !seen.add(id)) return false;
        return true;
    }

    private static boolean isVisibleDesktop(boolean present, List<Long> order, long id) {
        return id >= 0 && order.contains(id) && (id != COMPANION || present);
    }
}
