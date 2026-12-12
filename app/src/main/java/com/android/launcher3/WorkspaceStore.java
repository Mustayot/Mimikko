package com.android.launcher3;

import static com.android.launcher3.LauncherSettings.Favorites.CONTAINER_DESKTOP;
import static com.android.launcher3.LauncherSettings.Favorites.CONTAINER_HOTSEAT;
import static org.mimikko.launcher.companion.HomePages.COMPANION;

import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;
import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Runs before the background loader reads favorites. No second store or legacy schema. */
final class WorkspaceStore {
    private final LauncherProvider.DatabaseHelper helper;
    private final SQLiteDatabase db;
    private final Context context;
    private int nextRank;

    WorkspaceStore(Context context, LauncherProvider.DatabaseHelper helper) {
        this.context = context;
        this.helper = helper;
        db = helper.getWritableDatabase();
    }

    void prepare(boolean firstUse) {
        InvariantDeviceProfile profile = LauncherAppState.getIDP(context);
        long owner = helper.getDefaultUserSerial();
        List<StarterLayout.Group> defaults = firstUse
                ? StarterLayout.resolve(owner, this::available) : Collections.emptyList();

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
            if (firstUse && pages.isEmpty()
                    && DatabaseUtils.queryNumEntries(db, Favorites.TABLE_NAME) == 0) {
                insertScreen(COMPANION);
                pages.add(COMPANION);
                if (!defaults.isEmpty()) {
                    long page = addPage();
                    pages.add(page);
                    seed(defaults, owner, page);
                }
            }
            List<Item> items = readItems();
            WorkspaceGrid grid = new WorkspaceGrid(profile.numColumns, profile.numRows,
                    profile.numHotseatIcons, profile.getAllAppsButtonRank(), pages, this::addPage);
            grid.place(items);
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
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    private List<Item> readItems() {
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

    private String available(long serial, String pkg) {
        UserManager users = context.getSystemService(UserManager.class);
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        if (users == null || apps == null) return null;
        try {
            UserHandle profile = users.getUserForSerialNumber(serial);
            // Never promote a managed app onto a personal page without a user's drag.
            if (!Process.myUserHandle().equals(profile) || !users.isUserUnlocked(profile)
                    || users.isQuietModeEnabled(profile)) return null;
            String best = null;
            for (LauncherActivityInfo info : apps.getActivityList(pkg, profile)) {
                ComponentName component = info.getComponentName();
                if (!profile.equals(info.getUser()) || !pkg.equals(component.getPackageName())
                        || !apps.isActivityEnabled(component, profile)) continue;
                String key = component.flattenToString();
                if (best == null || key.compareTo(best) < 0) best = key;
            }
            return best;
        } catch (SecurityException | IllegalArgumentException | IllegalStateException unavailable) {
            return null;
        }
    }

    private void seed(List<StarterLayout.Group> groups, long owner, long page) {
        String[] titles = context.getResources().getStringArray(R.array.starter_groups);
        for (StarterLayout.Group group : groups) {
            long parent = CONTAINER_DESKTOP;
            int x = group.position % 4;
            int y = group.position / 4;
            if (group.members.size() > 1) {
                parent = insert(owner, parent, page, x, y, 0, titles[group.position], null);
            }
            int rank = 0;
            for (String key : group.members) {
                boolean child = parent != CONTAINER_DESKTOP;
                insert(owner, parent, child ? 0 : page, child ? rank : x, child ? 0 : y, rank,
                        null, ComponentName.unflattenFromString(key));
                rank++;
            }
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
