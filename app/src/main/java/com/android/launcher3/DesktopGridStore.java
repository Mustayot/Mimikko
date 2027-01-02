package com.android.launcher3;

import static com.android.launcher3.LauncherSettings.Favorites.CONTAINER_DESKTOP;
import static com.android.launcher3.LauncherSettings.Favorites.CONTAINER_HOTSEAT;

import android.content.ContentProviderClient;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;
import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.List;

/** Writes the selected M163 profile and its placements in the same Launcher3 transaction. */
final class DesktopGridStore {
    enum Result { APPLIED, UNCHANGED, STALE, BLOCKED }

    static final String TABLE = "desktop_grid_v1";
    private static final String FIRST_CREATION = "desktop_first_creation_v1";

    private final WorkspaceStore workspace;
    private final LauncherProvider.DatabaseHelper helper;
    private final SQLiteDatabase db;

    static DesktopGridStore open(Context context) {
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            if (client == null) throw new IllegalStateException("Missing launcher provider");
            LauncherProvider provider = (LauncherProvider) client.getLocalContentProvider();
            if (provider == null) throw new IllegalStateException("Missing launcher store");
            provider.createDbIfNotExists();
            return new DesktopGridStore(context, provider.mOpenHelper);
        }
    }

    static int startupProfile(Context context) {
        DesktopGridStore store = open(context);
        boolean firstUse = Utilities.getPrefs(context).getBoolean(
                LauncherProvider.EMPTY_DATABASE_CREATED, false);
        return ClassicGridProfile.startupId(store.selected(), firstUse,
                () -> tableExists(store.db, FIRST_CREATION) && store.workspace.isEmpty());
    }

    DesktopGridStore(Context context, LauncherProvider.DatabaseHelper helper) {
        this.helper = helper;
        this.db = helper.getWritableDatabase();
        workspace = new WorkspaceStore(context, helper);
    }

    int selected() {
        return selected(db);
    }

    static int selected(SQLiteDatabase db) {
        if (!tableExists(db, TABLE)) return 0;
        try (Cursor cursor = db.rawQuery("SELECT profile, typeof(profile) FROM " + TABLE + " WHERE id=1", null)) {
            if (!cursor.moveToNext()) return 0;
            long value = cursor.getLong(0);
            if (!"integer".equals(cursor.getString(1)) || value < 1 || value > 6 || cursor.moveToNext()) {
                throw new SQLiteException("Unsupported saved desktop grid");
            }
            return (int) value;
        }
    }

    Result apply(int expectedId, int rows, int columns, int dockSize, int drawerRank,
            ClassicGridProfile chosen) {
        if (chosen == null || dockSize != 5 || drawerRank < -1 || drawerRank >= dockSize
                || ClassicGridProfile.forSize(rows, columns) == null) return Result.BLOCKED;

        db.beginTransaction();
        try {
            if (selected() != expectedId) return Result.STALE;
            ClassicGridProfile persisted = ClassicGridProfile.forId(expectedId);
            if (persisted != null && (persisted.rows != rows || persisted.columns != columns)) {
                return Result.STALE;
            }
            if (chosen.rows == rows && chosen.columns == columns) return Result.UNCHANGED;

            CompanionPageTopologyStore topology = CompanionTopologyActivation.ENABLED
                    ? new CompanionPageTopologyStore(db) : null;
            CompanionPageTopology.Snapshot scope = topology == null ? null
                    : topology.readInCallerTransaction(CompanionPageTopology.MISSING);
            if (scope != null && scope.revision == Long.MAX_VALUE) return Result.BLOCKED;

            List<Long> pages = new ArrayList<>();
            int nextRank = readPages(pages);
            if (hasMissingGeometry()) return Result.BLOCKED;
            int[] rank = {nextRank};
            List<Long> appended = new ArrayList<>();
            long reserved = scope == null ? -1 : CompanionPageTopology.COMPANION;
            List<Item> next = DesktopGridPlan.reflow(columns, rows, chosen, dockSize, drawerRank,
                    pages, workspace.readItems(), () -> {
                        long page = addPage(rank);
                        appended.add(page);
                        return page;
                    }, reserved);
            if (next == null) return Result.BLOCKED;
            for (Item item : next) {
                if (!item.moved) continue;
                if (item.dock || item.page <= 0 || item.page == reserved) {
                    throw new SQLiteException("Invalid desktop move");
                }
                move(item);
            }
            // Generation advances even when every item still fits: old pending placement
            // receipts were issued under a different grid and must not outlive this commit.
            if (scope != null) topology.recordGridReflowInCallerTransaction(scope, appended);
            writeSelected(chosen.id);
            db.setTransactionSuccessful();
            return Result.APPLIED;
        } finally {
            db.endTransaction();
        }
    }

    /** Complete layout identity reviewed on the worker, never serialized into a backup. */
    static final class RestoreState {
        final int selected;
        final List<Long> pages;
        final List<Integer> ranks;
        final List<Item> items;
        final List<List<Long>> identities;
        final CompanionPageTopology.Snapshot topology;

        RestoreState(int selected, List<Long> pages, List<Integer> ranks, List<Item> items,
                List<List<Long>> identities, CompanionPageTopology.Snapshot topology) {
            this.selected = selected;
            this.pages = pages;
            this.ranks = ranks;
            this.items = items;
            this.identities = identities;
            this.topology = topology;
        }

        boolean same(RestoreState later) {
            if (later == null || selected != later.selected
                    || !pages.equals(later.pages) || !ranks.equals(later.ranks)
                    || !identities.equals(later.identities) || items.size() != later.items.size()) return false;
            if (topology == null ? later.topology != null
                    : later.topology == null || topology.revision != later.topology.revision
                            || !topology.legacyBackupOrder().equals(later.topology.legacyBackupOrder())) {
                return false;
            }
            for (int i = 0; i < items.size(); i++) {
                Item a = items.get(i), b = later.items.get(i);
                if (a.id != b.id || a.page != b.page || a.x != b.x || a.y != b.y
                        || a.width != b.width || a.height != b.height || a.dock != b.dock) return false;
            }
            return true;
        }
    }

    RestoreState reviewRestore() {
        if (!db.inTransaction() || hasMissingGeometry()) {
            throw new SQLiteException("Invalid desktop grid review");
        }
        CompanionPageTopology.Snapshot scope = CompanionTopologyActivation.ENABLED
                ? new CompanionPageTopologyStore(db).readInCallerTransaction(CompanionPageTopology.MISSING)
                : null;
        List<Long> pages = new ArrayList<>();
        List<Integer> ranks = new ArrayList<>();
        try (Cursor rows = db.rawQuery("SELECT _id, screenRank FROM workspaceScreens"
                + " ORDER BY screenRank,_id", null)) {
            while (rows.moveToNext()) {
                long rawRank = rows.getLong(1);
                if (rows.getLong(0) < 0 || rows.isNull(1) || rawRank < 0 || rawRank >= Integer.MAX_VALUE
                        || (!ranks.isEmpty() && rawRank <= ranks.get(ranks.size() - 1))) {
                    throw new SQLiteException("Invalid desktop rank");
                }
                pages.add(rows.getLong(0));
                ranks.add((int) rawRank);
            }
        }
        List<List<Long>> identities = new ArrayList<>();
        // Preserve local widget ID/provider-profile ownership and item kind. This
        // transient review identity is never serialized into a backup.
        try (Cursor rows = db.rawQuery("SELECT _id,itemType,profileId,appWidgetId FROM favorites"
                + " WHERE container IN (?,?) ORDER BY _id",
                new String[]{String.valueOf(CONTAINER_DESKTOP), String.valueOf(CONTAINER_HOTSEAT)})) {
            while (rows.moveToNext()) {
                List<Long> identity = new ArrayList<>(4);
                for (int i = 0; i < 4; i++) identity.add(rows.isNull(i) ? null : rows.getLong(i));
                identities.add(identity);
            }
        }
        return new RestoreState(selected(), pages, ranks, workspace.readItems(), identities, scope);
    }

    /** Caller owns one SQLite transaction for grid, restored matches, options and ranks. */
    final class RestoreGrid {
        final RestoreState current;
        final ClassicGridProfile chosen;
        final List<Long> appended = new ArrayList<>();
        private final int[] nextRank;
        private final java.util.Map<Long, Item> expectedItems = new java.util.LinkedHashMap<>();

        RestoreGrid(RestoreState current, ClassicGridProfile chosen) {
            this.current = current;
            this.chosen = chosen;
            nextRank = new int[]{current.ranks.isEmpty() ? 0
                    : Math.addExact(current.ranks.get(current.ranks.size() - 1), 1)};
        }

        long append() {
            long id = addPage(nextRank);
            appended.add(id);
            return id;
        }

        boolean moved;

        void finish(boolean selectedChanged) {
            if (!db.inTransaction()) throw new IllegalStateException("Missing grid restore transaction");
            if (current.topology != null && (selectedChanged || !appended.isEmpty())) {
                new CompanionPageTopologyStore(db).recordGridReflowInCallerTransaction(
                        current.topology, appended);
            }
            if (selectedChanged) writeSelected(chosen.id);
            RestoreState stored = reviewRestore();
            List<Long> expectedPages = new ArrayList<>(current.pages);
            expectedPages.addAll(appended);
            List<Integer> expectedRanks = new ArrayList<>(current.ranks);
            for (int i = appended.size(); i > 0; i--) expectedRanks.add(nextRank[0] - i);
            if (stored.selected != chosen.id || !expectedPages.equals(stored.pages)
                    || !expectedRanks.equals(stored.ranks) || !stored.identities.equals(current.identities)
                    || expectedItems.size() != stored.items.size()) {
                throw new SQLiteException("Grid restore rank or identity readback changed");
            }
            for (Item row : stored.items) {
                Item expected = expectedItems.get(row.id);
                if (expected == null || row.page != expected.page || row.x != expected.x
                        || row.y != expected.y || row.dock != expected.dock
                        || row.width != expected.width || row.height != expected.height) {
                    throw new SQLiteException("Grid restore placement did not persist");
                }
            }
        }

        void expect(Item item) {
            expectedItems.put(item.id, item);
        }
    }

    RestoreGrid restoreInCallerTransaction(RestoreState expected, InvariantDeviceProfile source,
            ClassicGridProfile chosen, List<Item> restoredPins) {
        RestoreState state = reviewRestore();
        if (expected == null || !expected.same(state) || chosen == null || source.desktopGridId != state.selected
                || source.numHotseatIcons != 5
                || ClassicGridProfile.forSize(source.numRows, source.numColumns) == null
                || (state.topology != null && state.topology.revision == Long.MAX_VALUE
                        && state.selected != chosen.id)) {
            throw new SQLiteException("Stale or unsupported desktop grid");
        }
        ClassicGridProfile persisted = ClassicGridProfile.forId(state.selected);
        if (persisted != null && (persisted.rows != source.numRows || persisted.columns != source.numColumns)) {
            throw new SQLiteException("Stored grid changed");
        }
        RestoreGrid transaction = new RestoreGrid(state, chosen);
        long reserved = state.topology == null ? -1 : CompanionPageTopology.COMPANION;
        List<Item> next = DesktopGridPlan.reflow(source.numColumns, source.numRows, chosen,
                source.numHotseatIcons, source.getAllAppsButtonRank(), state.pages, state.items,
                transaction::append, reserved, restoredPins);
        if (next == null) throw new SQLiteException("Grid cannot preserve existing layout");
        java.util.Map<Long, Item> before = new java.util.HashMap<>();
        for (Item item : state.items) before.put(item.id, item);
        java.util.Set<Long> matches = new java.util.HashSet<>();
        for (Item item : restoredPins) matches.add(item.id);
        for (Item item : next) {
            transaction.expect(item);
            if (!item.moved) continue;
            if ((!item.dock && (item.page < 0 || item.page == reserved))
                    || (!matches.contains(item.id) && (item.dock || item.page <= 0))) {
                throw new SQLiteException("Invalid desktop restore move");
            }
            if (matches.contains(item.id)) {
                ContentValues values = new ContentValues();
                values.put(Favorites.CONTAINER, item.dock ? CONTAINER_HOTSEAT : CONTAINER_DESKTOP);
                values.put(Favorites.SCREEN, item.page);
                values.put(Favorites.CELLX, item.x);
                values.put(Favorites.CELLY, item.y);
                values.put(Favorites.MODIFIED, System.currentTimeMillis());
                if (db.update(Favorites.TABLE_NAME, values, "_id=? AND container=?",
                        new String[]{String.valueOf(item.id), String.valueOf(before.get(item.id).dock
                                ? CONTAINER_HOTSEAT : CONTAINER_DESKTOP)}) != 1) {
                    throw new SQLiteException("Missing reviewed desktop pin");
                }
            } else {
                move(item);
            }
            transaction.moved = true;
        }
        return transaction;
    }

    private void writeSelected(int id) {
        createProfileTable(db);
        db.execSQL("INSERT OR REPLACE INTO " + TABLE + " (id,profile) VALUES (1,?)", new Object[]{id});
        if (selected() != id) throw new SQLiteException("Desktop grid did not persist");
    }

    private static boolean tableExists(SQLiteDatabase db, String table) {
        try (Cursor cursor = db.rawQuery(
                "SELECT 1 FROM sqlite_master WHERE type='table' AND name=?", new String[]{table})) {
            return cursor.moveToNext();
        }
    }

    /** SQLiteOpenHelper calls this only as part of its genuine new-database transaction. */
    static void markFirstCreation(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE " + FIRST_CREATION + " (marker INTEGER)");
    }

    static void clearFirstCreation(SQLiteDatabase db) {
        db.execSQL("DROP TABLE IF EXISTS " + FIRST_CREATION);
    }

    /** Called only inside the empty-workspace bootstrap transaction. */
    static void rememberFirstUse(SQLiteDatabase db, int id) {
        createProfileTable(db);
        // Do not replace a profile selected by another owner before the bootstrap.
        db.execSQL("INSERT INTO " + TABLE + " (id,profile) VALUES (1,?)", new Object[]{id});
        if (selected(db) != id) throw new SQLiteException("First-use desktop grid did not persist");
    }

    private static void createProfileTable(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE IF NOT EXISTS " + TABLE
                + " (id INTEGER PRIMARY KEY CHECK(id=1),"
                + " profile INTEGER NOT NULL CHECK(profile BETWEEN 1 AND 6))");
    }

    private boolean hasMissingGeometry() {
        try (Cursor c = db.rawQuery("SELECT 1 FROM favorites WHERE container IN (?,?)"
                + " AND (screen IS NULL OR cellX IS NULL OR cellY IS NULL OR spanX IS NULL OR spanY IS NULL)"
                + " LIMIT 1", new String[]{String.valueOf(CONTAINER_DESKTOP),
                        String.valueOf(CONTAINER_HOTSEAT)})) {
            return c.moveToNext();
        }
    }

    private int readPages(List<Long> pages) {
        int nextRank = 0;
        try (Cursor c = db.rawQuery("SELECT _id, screenRank FROM workspaceScreens"
                + " WHERE _id>=0 ORDER BY screenRank,_id", null)) {
            while (c.moveToNext()) {
                if (c.isNull(1) || c.getInt(1) < 0) throw new SQLiteException("Invalid screen rank");
                pages.add(c.getLong(0));
                nextRank = Math.max(nextRank, Math.addExact(c.getInt(1), 1));
            }
        }
        return nextRank;
    }

    private long addPage(int[] rank) {
        long id = helper.generateNewScreenId();
        if (id <= 0) throw new SQLiteException("Invalid screen ID");
        ContentValues values = new ContentValues();
        values.put(WorkspaceScreens._ID, id);
        values.put(WorkspaceScreens.SCREEN_RANK, rank[0]);
        rank[0] = Math.addExact(rank[0], 1);
        db.insertOrThrow(WorkspaceScreens.TABLE_NAME, null, values);
        return id;
    }

    private void move(Item item) {
        ContentValues values = new ContentValues();
        values.put(Favorites.SCREEN, item.page);
        values.put(Favorites.CELLX, item.x);
        values.put(Favorites.CELLY, item.y);
        values.put(Favorites.MODIFIED, System.currentTimeMillis());
        if (db.update(Favorites.TABLE_NAME, values, "_id=? AND container=?",
                new String[]{String.valueOf(item.id), String.valueOf(CONTAINER_DESKTOP)}) != 1) {
            throw new SQLiteException("Missing desktop item");
        }
    }
}
