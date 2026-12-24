package com.android.launcher3;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;

import java.util.ArrayList;
import java.util.List;
import java.util.Collection;
import java.util.Set;
import java.util.function.Function;
import java.util.function.BooleanSupplier;

/**
 * Atomic backing transaction for the separate-page rehearsal. No production caller yet: the
 * Launcher loader, first-use writer, and backup paths must migrate together before admitting it.
 */
final class CompanionPageTopologyStore {
    static final String TABLE = "desktop_companion_topology_v1";
    static final String SCREENS = "workspaceScreens";
    private final SQLiteDatabase db;

    CompanionPageTopologyStore(SQLiteDatabase db) {
        this.db = db;
    }

    /** The role record and permanent screen ranks are one SQLite snapshot. */
    CompanionPageTopology.Snapshot read(long visibleRequest) {
        if (db.inTransaction()) return null; // A caller cannot publish an uncommitted read.
        db.beginTransaction();
        try {
            CompanionPageTopology.Snapshot result = readInside(visibleRequest);
            db.setTransactionSuccessful();
            return result;
        } finally {
            db.endTransaction();
        }
    }

    /**
     * Read inside the calling store's existing transaction (for example, an atomic desktop backup).
     * Never publish this result as committed loader state before the caller's transaction closes.
     */
    CompanionPageTopology.Snapshot readInCallerTransaction(long visibleRequest) {
        if (!db.inTransaction()) throw new IllegalStateException("Caller topology read requires a transaction");
        return readInside(visibleRequest);
    }

    private CompanionPageTopology.Snapshot readInside(long visibleRequest) {
        if (!hasRecordTable()) return null;
        List<Long> order = order();
        try (Cursor row = db.rawQuery("SELECT id,revision,present,defaultHome,"
                + "typeof(id),typeof(revision),typeof(present),typeof(defaultHome) FROM " + TABLE, null)) {
            if (!row.moveToNext()) throw new SQLiteException("Missing Companion topology row");
            for (int col = 4; col <= 7; col++) {
                if (!"integer".equals(row.getString(col))) throw new SQLiteException("Invalid topology type");
            }
            long id = row.getLong(0), revision = row.getLong(1);
            long present = row.getLong(2), home = row.getLong(3);
            if (id != 1 || (present != 0 && present != 1) || row.moveToNext()) {
                throw new SQLiteException("Invalid Companion topology row");
            }
            long reveal = visibleRequest == CompanionPageTopology.SERVICES
                    || (visibleRequest >= 0 && order.contains(visibleRequest)
                    && (present == 1 || visibleRequest != CompanionPageTopology.COMPANION))
                    ? visibleRequest : home;
            CompanionPageTopology.Snapshot result = CompanionPageTopology.Snapshot.fromRecord(
                    revision, present == 1, home, reveal, order);
            if (result == null) throw new SQLiteException("Invalid Companion topology");
            return result;
        }
    }

    /** Caller must serialize the allocator/pending-ID snapshot with any ordinary screen author. */
    CompanionPageTopology.Snapshot claim(List<Long> expectedOrdinary, Set<Long> pendingScreenIds,
            boolean present, boolean firstCreation, long selectedHome, long visibleRequest) {
        if (expectedOrdinary == null) return null;
        return claimInternal(expectedOrdinary, pendingScreenIds, () -> present, firstCreation,
                selectedHome, visibleRequest);
    }

    /** The legacy #299 membership is read inside the claim's exact transaction. */
    CompanionPageTopology.Snapshot claimFromLegacy(BooleanSupplier legacyPresence, boolean firstCreation,
            long selectedHome) {
        return claimInternal(null, java.util.Collections.emptySet(), legacyPresence, firstCreation,
                selectedHome, selectedHome);
    }

    private CompanionPageTopology.Snapshot claimInternal(List<Long> expectedOrdinary, Set<Long> pendingScreenIds,
            BooleanSupplier presence, boolean firstCreation, long selectedHome, long visibleRequest) {
        if (pendingScreenIds == null || presence == null || db.inTransaction()) return null;
        db.beginTransaction();
        try {
            List<Long> stored = order();
            if (hasRecordTable() || (expectedOrdinary != null && !stored.equals(expectedOrdinary))
                    || ownsAnyCell()) return null;
            CompanionPageTopology.Snapshot next = CompanionPageTopology.claim(
                    stored, pendingScreenIds, presence.getAsBoolean(), firstCreation, selectedHome, visibleRequest);
            if (next == null) return null;
            db.execSQL("CREATE TABLE " + TABLE
                    + " (id INTEGER PRIMARY KEY CHECK(id=1), revision INTEGER NOT NULL CHECK(revision>0),"
                    + " present INTEGER NOT NULL CHECK(present IN (0,1)), defaultHome INTEGER NOT NULL)");
            db.execSQL("INSERT INTO " + TABLE + " (id,revision,present,defaultHome) VALUES (1,?,?,?)",
                    row(next));
            db.execSQL("INSERT INTO " + SCREENS + " (_id,screenRank) VALUES (?,?)",
                    new Object[]{CompanionPageTopology.COMPANION, next.durableOrder.size() - 1});
            return finish(next);
        } finally {
            db.endTransaction();
        }
    }

    CompanionPageTopology.Snapshot change(CompanionPageTopology.Snapshot expected, boolean present) {
        return transition(expected, current -> CompanionPageTopology.changeVisibility(current, expected, present));
    }

    CompanionPageTopology.Snapshot reorder(CompanionPageTopology.Snapshot expected, List<Long> ordinary) {
        return transition(expected, current -> CompanionPageTopology.reorderOrdinary(current, expected, ordinary));
    }

    CompanionPageTopology.Snapshot selectHome(CompanionPageTopology.Snapshot expected, long home) {
        return transition(expected, current -> CompanionPageTopology.selectHome(current, expected, home));
    }

    private CompanionPageTopology.Snapshot transition(CompanionPageTopology.Snapshot expected,
            Function<CompanionPageTopology.Snapshot, CompanionPageTopology.Snapshot> plan) {
        if (expected == null || db.inTransaction()) return null;
        db.beginTransaction();
        try {
            CompanionPageTopology.Snapshot live = readInside(expected.reveal);
            if (live == null || !live.matches(expected)) return null;
            CompanionPageTopology.Snapshot next = plan.apply(live);
            if (next == null) return null;
            db.execSQL("UPDATE " + TABLE + " SET revision=?,present=?,defaultHome=? WHERE id=1", row(next));
            return finish(next);
        } finally {
            db.endTransaction();
        }
    }

    CompanionPageTopology.Snapshot writeOrdinaryOrder(CompanionPageTopology.Snapshot expected,
            List<Long> requested, Collection<Long> allocated) {
        if (expected == null || db.inTransaction()) return null;
        db.beginTransaction();
        try {
            CompanionPageTopology.Snapshot live = readInside(expected.reveal);
            if (live == null || !live.matches(expected)) return null;
            CompanionPageTopology.Snapshot next = CompanionPageTopology.ordinaryOrder(live, requested, allocated);
            if (next == null) return null;
            admitScreens(live, next);
            return finish(next);
        } finally {
            db.endTransaction();
        }
    }

    /**
     * Only this guarded item callback may write the favorite on a newly admitted ordinary page.
     * It must execute synchronously against this DB, not enqueue another provider/model operation.
     */
    CompanionPageTopology.Snapshot placeOrdinary(CompanionPageTopology.Snapshot expected, long screen,
            List<Long> order, Collection<Long> allocated, int x, int y, int w, int h, BooleanSupplier insertFavorite) {
        if (expected == null || screen < 0 || screen == CompanionPageTopology.COMPANION || insertFavorite == null
                || x < 0 || y < 0 || w <= 0 || h <= 0 || x > Integer.MAX_VALUE - w
                || y > Integer.MAX_VALUE - h || db.inTransaction()) return null;
        db.beginTransaction();
        try {
            CompanionPageTopology.Snapshot live = readInside(expected.reveal);
            if (live == null || !live.matches(expected) || !isVacant(screen, x, y, w, h)) return null;
            if (allocated == null || (live.durableOrder.contains(screen)
                    ? !allocated.isEmpty() : (allocated.size() != 1 || !allocated.contains(screen)))) return null;
            CompanionPageTopology.Snapshot next = CompanionPageTopology.ordinaryOrder(live, order, allocated);
            if (next == null || !next.durableOrder.contains(screen)) return null;
            admitScreens(live, next);
            if (!insertFavorite.getAsBoolean()) return null;
            return finish(next);
        } finally {
            db.endTransaction();
        }
    }

    private void admitScreens(CompanionPageTopology.Snapshot live, CompanionPageTopology.Snapshot next) {
        for (int rank = 0; rank < next.durableOrder.size(); rank++) {
            long screen = next.durableOrder.get(rank);
            if (!live.durableOrder.contains(screen)) db.execSQL("INSERT INTO " + SCREENS
                    + " (_id,screenRank) VALUES (?,?)", new Object[]{screen, rank});
        }
        if (next.revision != live.revision) {
            db.execSQL("UPDATE " + TABLE + " SET revision=?,present=?,defaultHome=? WHERE id=1", row(next));
        }
    }

    private boolean isVacant(long screen, int x, int y, int w, int h) {
        try (Cursor rows = db.rawQuery("SELECT 1 FROM favorites WHERE container=-100 AND screen=?"
                + " AND (cellX IS NULL OR cellY IS NULL OR spanX IS NULL OR spanY IS NULL"
                + " OR (cellX < CAST(? AS INTEGER) AND cellY < CAST(? AS INTEGER)"
                + " AND cellX + spanX > CAST(? AS INTEGER) AND cellY + spanY > CAST(? AS INTEGER))) LIMIT 1",
                new String[]{Long.toString(screen), Integer.toString(x + w), Integer.toString(y + h),
                        Integer.toString(x), Integer.toString(y)})) {
            return !rows.moveToNext();
        }
    }

    /** For the legacy remove/prune store, before deleting any closure inside its open transaction. */
    boolean canRemoveInCallerTransaction(CompanionPageTopology.Snapshot expected, long screen) {
        CompanionPageTopology.Snapshot live = readInCallerTransaction(
                expected == null ? CompanionPageTopology.MISSING : expected.reveal);
        return live == null || (live.matches(expected) && screen > 0 && screen != live.defaultHome
                && screen != CompanionPageTopology.COMPANION);
    }

    /**
     * Record an ordinary deletion within the transaction that already checked each removal.
     * Outer store owns commit/rollback, so no state may be published from this method.
     */
    void recordOrdinaryRemovalInCallerTransaction(CompanionPageTopology.Snapshot expected, List<Long> deleted) {
        if (deleted.isEmpty()) return;
        CompanionPageTopology.Snapshot remaining = readInCallerTransaction(
                expected == null ? CompanionPageTopology.MISSING : expected.reveal);
        if (remaining == null) return;
        if (expected == null || expected.revision == Long.MAX_VALUE || expected.revision != remaining.revision
                || expected.present != remaining.present || expected.defaultHome != remaining.defaultHome) {
            throw new SQLiteException("Stale Companion deletion");
        }
        List<Long> order = new ArrayList<>(expected.durableOrder);
        for (long id : deleted) {
            if (id <= 0 || id == expected.defaultHome || id == CompanionPageTopology.COMPANION
                    || !order.remove(Long.valueOf(id))) throw new SQLiteException("Protected screen deletion");
        }
        if (!order.equals(remaining.durableOrder)) throw new SQLiteException("Workspace membership changed");
        db.execSQL("UPDATE " + TABLE + " SET revision=? WHERE id=1", new Object[]{expected.revision + 1});
        CompanionPageTopology.Snapshot checked = readInCallerTransaction(remaining.reveal);
        if (checked == null || checked.revision != expected.revision + 1 || !order.equals(checked.durableOrder)) {
            throw new SQLiteException("Workspace deletion generation did not persist");
        }
    }

    /** Grid reflow appends ordinary pages but may not reorder or change role/default ownership. */
    void recordGridReflowInCallerTransaction(CompanionPageTopology.Snapshot expected,
            List<Long> appended) {
        if (expected == null || expected.revision == Long.MAX_VALUE || appended == null) {
            throw new SQLiteException("Invalid grid topology scope");
        }
        List<Long> order = new ArrayList<>(expected.durableOrder);
        order.addAll(appended);
        CompanionPageTopology.Snapshot before = CompanionPageTopology.Snapshot.fromRecord(
                expected.revision, expected.present, expected.defaultHome, expected.reveal, order);
        if (before == null || !before.matches(readInCallerTransaction(expected.reveal))) {
            throw new SQLiteException("Workspace membership changed during grid reflow");
        }
        db.execSQL("UPDATE " + TABLE + " SET revision=? WHERE id=1", new Object[]{expected.revision + 1});
        CompanionPageTopology.Snapshot after = CompanionPageTopology.Snapshot.fromRecord(
                expected.revision + 1, expected.present, expected.defaultHome, expected.reveal, order);
        if (!after.matches(readInCallerTransaction(expected.reveal))) {
            throw new SQLiteException("Grid generation did not persist");
        }
    }

    private CompanionPageTopology.Snapshot finish(CompanionPageTopology.Snapshot next) {
        for (int index = 0; index < next.durableOrder.size(); index++) {
            db.execSQL("UPDATE " + SCREENS + " SET screenRank=? WHERE _id=? AND screenRank<>?",
                    new Object[]{index, next.durableOrder.get(index), index});
        }
        try (Cursor rows = db.rawQuery("SELECT _id,screenRank FROM " + SCREENS
                + " ORDER BY screenRank,_id", null)) {
            for (int rank = 0; rank < next.durableOrder.size(); rank++) {
                if (!rows.moveToNext() || rows.getLong(0) != next.durableOrder.get(rank)
                        || rows.getLong(1) != rank) throw new SQLiteException("Unexpected screen rank");
            }
            if (rows.moveToNext()) throw new SQLiteException("Unexpected extra screen");
        }
        if (!next.matches(readInside(next.reveal))) throw new SQLiteException("Companion topology did not persist");
        db.setTransactionSuccessful();
        return next;
    }

    private static Object[] row(CompanionPageTopology.Snapshot snapshot) {
        return new Object[]{snapshot.revision, snapshot.present ? 1 : 0, snapshot.defaultHome};
    }

    private List<Long> order() {
        List<Long> result = new ArrayList<>();
        try (Cursor rows = db.rawQuery("SELECT _id,typeof(_id),typeof(screenRank)"
                + " FROM " + SCREENS + " ORDER BY screenRank,_id", null)) {
            while (rows.moveToNext()) {
                if (!"integer".equals(rows.getString(1)) || !"integer".equals(rows.getString(2))) {
                    throw new SQLiteException("Invalid workspace rank");
                }
                result.add(rows.getLong(0));
            }
        }
        return result;
    }

    private boolean hasRecordTable() {
        try (Cursor schema = db.rawQuery("SELECT type FROM sqlite_master WHERE name=? COLLATE NOCASE",
                new String[]{TABLE})) {
            if (!schema.moveToNext()) return false;
            if (!"table".equals(schema.getString(0)) || schema.moveToNext()) {
                throw new SQLiteException("Invalid Companion topology object");
            }
            return true;
        }
    }

    private boolean ownsAnyCell() {
        try (Cursor row = db.rawQuery("SELECT 1 FROM favorites WHERE container=-100 AND screen=? LIMIT 1",
                new String[]{Long.toString(CompanionPageTopology.COMPANION)})) {
            return row.moveToNext();
        }
    }
}
