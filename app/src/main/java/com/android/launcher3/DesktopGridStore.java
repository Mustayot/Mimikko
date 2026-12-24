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

    private static int selected(SQLiteDatabase db) {
        if (!tableExists(db, TABLE)) return 0;
        try (Cursor cursor = db.rawQuery("SELECT profile FROM " + TABLE + " WHERE id=1", null)) {
            if (!cursor.moveToNext()) return 0;
            int result = cursor.getInt(0);
            if (ClassicGridProfile.forId(result) == null) {
                throw new SQLiteException("Unsupported saved desktop grid");
            }
            return result;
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
            createProfileTable(db);
            db.execSQL("INSERT OR REPLACE INTO " + TABLE + " (id,profile) VALUES (1,?)",
                    new Object[]{chosen.id});
            if (selected() != chosen.id) throw new SQLiteException("Desktop grid did not persist");
            db.setTransactionSuccessful();
            return Result.APPLIED;
        } finally {
            db.endTransaction();
        }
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
