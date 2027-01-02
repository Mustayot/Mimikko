package com.android.launcher3;

import static com.android.launcher3.LauncherSettings.Favorites.CONTAINER_DESKTOP;
import static com.android.launcher3.LauncherSettings.Favorites.CONTAINER_HOTSEAT;
import static org.mimikko.launcher.companion.HomePages.COMPANION;

import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;
import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Runs before the background loader reads favorites. No second store or legacy schema. */
final class WorkspaceStore {
    private final LauncherProvider.DatabaseHelper helper;
    private final SQLiteDatabase db;
    private final Context context;
    private int nextRank;
    private boolean createdWorkspace;

    WorkspaceStore(Context context, LauncherProvider.DatabaseHelper helper) {
        this.context = context;
        this.helper = helper;
        db = helper.getWritableDatabase();
    }

    boolean prepare(boolean firstUse) {
        InvariantDeviceProfile profile = LauncherAppState.getIDP(context);
        long owner = helper.getDefaultUserSerial();
        // Avoid PackageManager calls under the write lock or after a stale first-use flag.
        StarterLayout defaults = firstUse && isEmpty() ? HomeDefaults.load(context, owner, profile)
                : null;

        boolean createdHere = false;
        db.beginTransaction();
        try {
            List<Long> pages = new ArrayList<>();
            try (Cursor c = db.query(WorkspaceScreens.TABLE_NAME, new String[]{
                    WorkspaceScreens._ID, WorkspaceScreens.SCREEN_RANK}, null, null, null, null,
                    WorkspaceScreens.SCREEN_RANK + ", _id")) {
                while (c.moveToNext()) {
                    pages.add(c.getLong(0));
                    nextRank = Math.max(nextRank, c.getInt(1) + 1);
                }
            }
            // If the process died after commit but before clearing Launcher3's preference,
            // even a zero-match bootstrap has a durable companion screen.
            boolean bootstrap = firstUse && pages.isEmpty() && isEmpty();
            // The user can be locked or the profile catalog temporarily inaccessible. Keep
            // first creation retryable, but never overwrite rows created during the observation.
            if (bootstrap && defaults == null) return false;
            if (bootstrap) {
                createdHere = true;
                insertScreen(COMPANION);
                pages.add(COMPANION);
                for (Map.Entry<Integer, String> pin : defaults.dock.entrySet()) {
                    int rank = pin.getKey();
                    insert(owner, CONTAINER_HOTSEAT, rank, rank, 0, rank, null,
                            ComponentName.unflattenFromString(pin.getValue()));
                }
                if (!defaults.groups.isEmpty()) {
                    long page = addPage();
                    pages.add(page);
                    // Keep h.xml coordinates until valid cells and overflow have been resolved.
                    for (StarterLayout.Group group : defaults.groups) {
                        seed(group, owner, page, group.position % 4, group.position / 4);
                    }
                }
            }
            List<Item> items = readItems();
            WorkspaceGrid grid = new WorkspaceGrid(profile.numColumns, profile.numRows,
                    profile.numHotseatIcons, profile.getAllAppsButtonRank(), pages, this::addPage);
            grid.place(items);
            WorkspaceGrid.Vacancy vacancy = bootstrap ? grid.compactFirstUse() : null;
            for (Item item : items) {
                if (!item.moved) continue;
                ContentValues values = new ContentValues();
                values.put(Favorites.CONTAINER, CONTAINER_DESKTOP);
                values.put(Favorites.SCREEN, item.page);
                values.put(Favorites.CELLX, item.x);
                values.put(Favorites.CELLY, item.y);
                values.put(Favorites.MODIFIED, System.currentTimeMillis());
                if (db.update(Favorites.TABLE_NAME, values, "_id=?",
                        new String[]{Long.toString(item.id)}) != 1) {
                    throw new SQLiteException("Missing layout row");
                }
            }
            if (bootstrap && !defaults.system.members.isEmpty()) {
                // Never overwrite a full page or allocate onto the reserved companion screen.
                if (vacancy == null) vacancy = new WorkspaceGrid.Vacancy(addPage(), 0, 0);
                seed(defaults.system, owner, vacancy.page, vacancy.x, vacancy.y);
            }
            if (bootstrap && profile.persistDesktopGridOnBootstrap) {
                DesktopGridStore.rememberFirstUse(db, profile.desktopGridId);
            }
            // Consume the native provenance with the successful rows, before the provider
            // clears its separate preference. A failed seed keeps it for a cold retry.
            if (firstUse) DesktopGridStore.clearFirstCreation(db);
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
        createdWorkspace = createdHere;
        return true;
    }

    boolean createdWorkspace() {
        return createdWorkspace;
    }

    List<Item> readItems() {
        List<Item> items = new ArrayList<>();
        // Exclude folder children: container is their parent ID, rank is their order.
        String sql = "SELECT f._id, f.screen, f.cellX, f.cellY, f.spanX, f.spanY, f.container "
                + "FROM favorites f LEFT JOIN workspaceScreens p ON p._id=f.screen "
                + "WHERE f.container IN (?, ?) ORDER BY f.container DESC, p.screenRank, "
                + "f.screen, f.cellY, f.cellX, f._id";
        try (Cursor c = db.rawQuery(sql, new String[]{String.valueOf(CONTAINER_DESKTOP),
                String.valueOf(CONTAINER_HOTSEAT)})) {
            while (c.moveToNext()) {
                items.add(new Item(c.getLong(0), c.getLong(1), c.getInt(2), c.getInt(3),
                        c.isNull(4) ? 1 : c.getInt(4), c.isNull(5) ? 1 : c.getInt(5),
                        c.getInt(6) == CONTAINER_HOTSEAT));
            }
        }
        return items;
    }

    private long addPage() {
        long page = helper.generateNewScreenId();
        insertScreen(page);
        return page;
    }

    private void insertScreen(long id) {
        ContentValues values = new ContentValues();
        values.put(WorkspaceScreens._ID, id);
        values.put(WorkspaceScreens.SCREEN_RANK, nextRank++);
        db.insertOrThrow(WorkspaceScreens.TABLE_NAME, null, values);
    }

    boolean isEmpty() {
        return DatabaseUtils.queryNumEntries(db, WorkspaceScreens.TABLE_NAME) == 0
                && DatabaseUtils.queryNumEntries(db, Favorites.TABLE_NAME) == 0;
    }

    private void seed(StarterLayout.Group group, long owner, long page, int x, int y) {
        long parent = CONTAINER_DESKTOP;
        if (group.needsFolder()) {
            String[] titles = context.getResources().getStringArray(R.array.starter_groups);
            parent = insert(owner, parent, page, x, y, 0, titles[group.position], null);
        }
        int rank = 0;
        for (String key : group.members) {
            boolean child = parent != CONTAINER_DESKTOP;
            insert(owner, parent, child ? 0 : page, child ? rank % 3 : x,
                    child ? (rank / 3) % 3 : y, rank, null, ComponentName.unflattenFromString(key));
            rank++;
        }
    }

    private long insert(long owner, long parent, long screen, int x, int y, int rank,
            String title, ComponentName component) {
        long id = helper.generateNewItemId();
        ContentValues values = new ContentValues();
        values.put(Favorites._ID, id);
        values.put(Favorites.PROFILE_ID, owner);
        values.put(Favorites.CONTAINER, parent);
        values.put(Favorites.SCREEN, screen);
        values.put(Favorites.CELLX, x);
        values.put(Favorites.CELLY, y);
        values.put(Favorites.SPANX, 1);
        values.put(Favorites.SPANY, 1);
        values.put(Favorites.RANK, rank);
        if (title != null) {
            values.put(Favorites.ITEM_TYPE, Favorites.ITEM_TYPE_FOLDER);
            values.put(Favorites.TITLE, title);
        } else {
            values.put(Favorites.ITEM_TYPE, Favorites.ITEM_TYPE_APPLICATION);
            values.put(Favorites.INTENT, AppInfo.makeLaunchIntent(component).toUri(0));
        }
        db.insertOrThrow(Favorites.TABLE_NAME, null, values);
        return id;
    }
}
