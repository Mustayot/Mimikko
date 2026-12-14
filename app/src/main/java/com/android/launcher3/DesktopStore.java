package com.android.launcher3;

import static com.android.launcher3.LauncherSettings.Favorites.*;

import android.content.ComponentName;
import android.content.ContentProviderClient;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;

import com.android.launcher3.DesktopSnapshot.Spot;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;
import com.android.launcher3.WorkspaceGrid.Item;

import java.io.IOException;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** The settings row lives in the same transaction as position updates, not a preferences mirror. */
public final class DesktopStore {
    private final Context context;
    private final LauncherProvider.DatabaseHelper helper;
    private final SQLiteDatabase db;
    private static volatile int current = -1;

    DesktopStore(Context context) {
        this.context = context;
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            if (client == null) throw new IllegalStateException();
            LauncherProvider provider = (LauncherProvider) client.getLocalContentProvider();
            if (provider == null) throw new IllegalStateException();
            provider.createDbIfNotExists();
            helper = provider.mOpenHelper;
        }
        db = helper.getWritableDatabase();
        db.execSQL("CREATE TABLE IF NOT EXISTS desktop_v1 (id INTEGER PRIMARY KEY, flags INTEGER NOT NULL)");
    }

    static int flags(Context context) {
        if (current < 0) {
            try {
                current = new DesktopStore(context).readFlags();
            } catch (RuntimeException unavailable) {
                return 0;
            }
        }
        return current;
    }

    public static boolean classic(Context context) {
        return (flags(context) & DesktopSnapshot.CLASSIC) != 0;
    }

    public static boolean hideBird(Context context) {
        return (flags(context) & DesktopSnapshot.HIDE_BIRD) != 0;
    }

    static boolean fast() {
        return current >= 0 && (current & DesktopSnapshot.FAST_SCROLL) != 0;
    }

    private int readFlags() {
        try (Cursor c = db.rawQuery("SELECT flags FROM desktop_v1 WHERE id=1", null)) {
            if (c.moveToFirst()) return c.getInt(0);
        }
        return Utilities.getPrefs(context).getBoolean("drawer.reverse", false)
                ? DesktopSnapshot.REVERSE : 0;
    }

    private void write(int value) {
        db.execSQL("INSERT OR REPLACE INTO desktop_v1 VALUES (1,?)", new Object[]{value});
    }

    void set(int value) {
        write(value);
        current = value;
    }

    void setHomeTint(boolean enabled) {
        setFlag(DesktopSnapshot.WARM, enabled);
    }

    void setFloatingControl(boolean enabled) {
        setFlag(DesktopSnapshot.FLOAT, enabled);
    }

    /** Change one shared bit without copying stale or unavailable fallback flags. */
    private void setFlag(int flag, boolean enabled) {
        int value;
        db.beginTransaction();
        try {
            int flags = readFlags();
            value = enabled ? flags | flag : flags & ~flag;
            write(value);
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
        current = value;
    }

    static final class Preview {
        final DesktopSnapshot local;
        final Map<String, Long> matches;
        final List<Long> pages;

        Preview(DesktopSnapshot local, Map<String, Long> matches, List<Long> pages) {
            this.local = local;
            this.matches = matches;
            this.pages = pages;
        }

        int count(DesktopSnapshot desired) {
            int result = 0;
            for (String key : desired.spots.keySet()) if (matches.containsKey(key)) result++;
            return result;
        }
    }

    Preview scan(int sections) throws IOException {
        List<Long> pages = new ArrayList<>();
        int flags = (sections & DesktopSnapshot.SETTINGS) != 0 ? readFlags() : 0;
        if (sections == DesktopSnapshot.SETTINGS) {
            return new Preview(new DesktopSnapshot(flags, false).select(sections), new LinkedHashMap<>(), pages);
        }
        if (sections != DesktopSnapshot.HOME && sections != DesktopSnapshot.BOTH) throw new IOException();
        pages.add(0L);
        try (Cursor c = db.rawQuery("SELECT _id FROM workspaceScreens WHERE _id>0 ORDER BY screenRank,_id",
                null)) {
            while (c.moveToNext()) pages.add(c.getLong(0));
        }
        UserHandle user = Process.myUserHandle();
        UserManager users = context.getSystemService(UserManager.class);
        long owner = helper.getDefaultUserSerial();
        if (users == null || owner < 0 || !user.equals(users.getUserForSerialNumber(owner))
                || !users.isUserUnlocked(user) || users.isQuietModeEnabled(user)) throw new IOException();
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        if (apps == null) throw new IOException();
        Map<String, Long> matches = new LinkedHashMap<>();
        boolean widgets = false;
        List<Spot> spots = new ArrayList<>();
        try (Cursor c = db.rawQuery("SELECT _id,itemType,container,screen,cellX,cellY,intent "
                + "FROM favorites WHERE profileId=? AND container IN (?,?) AND spanX=1 AND spanY=1 "
                + "AND itemType=? ORDER BY _id", new String[]{String.valueOf(owner),
                String.valueOf(CONTAINER_DESKTOP), String.valueOf(CONTAINER_HOTSEAT),
                String.valueOf(ITEM_TYPE_APPLICATION)})) {
            while (c.moveToNext()) {
                if (c.isNull(6)) continue;
                ComponentName name = Intent.parseUri(c.getString(6), 0).getComponent();
                if (name == null || !available(apps, user, name)) continue;
                boolean dock = c.getInt(2) == CONTAINER_HOTSEAT;
                int page = dock ? DesktopSnapshot.DOCK : pages.indexOf(c.getLong(3));
                if (!dock && page < 0) throw new IOException();
                Spot spot = new Spot(name.flattenToString(), page, dock ? c.getInt(3) : c.getInt(4),
                        dock ? 0 : c.getInt(5));
                spots.add(spot);
                matches.put(spot.fingerprint, c.getLong(0));
            }
        } catch (URISyntaxException badRow) {
            throw new IOException(badRow);
        }
        try (Cursor c = db.rawQuery("SELECT 1 FROM favorites WHERE profileId=? AND itemType=? LIMIT 1",
                new String[]{String.valueOf(owner), String.valueOf(ITEM_TYPE_APPWIDGET)})) {
            widgets = c.moveToFirst();
        }
        DesktopSnapshot local = new DesktopSnapshot(flags, widgets).select(sections);
        for (Spot spot : spots) local.add(spot);
        return new Preview(local, matches, pages);
    }

    private boolean available(LauncherApps apps, UserHandle user, ComponentName name) {
        // Only resolve local pinned targets, never enumerate based on data from a document.
        for (LauncherActivityInfo info : apps.getActivityList(name.getPackageName(), user)) {
            if (user.equals(info.getUser()) && name.equals(info.getComponentName())
                    && apps.isActivityEnabled(name, user)) return true;
        }
        return false;
    }

    void apply(DesktopSnapshot desired, Preview prior) throws IOException {
        InvariantDeviceProfile profile = desired.includes(DesktopSnapshot.HOME)
                ? LauncherAppState.getIDP(context) : null;
        db.beginTransaction();
        try {
            Preview now = scan(desired.sections);
            if (!Arrays.equals(prior.local.encode(), now.local.encode())
                    || !prior.matches.equals(now.matches) || !prior.pages.equals(now.pages)) {
                throw new IOException("Reopen preview");
            }
            int sections = desired.restorableSections(now.matches.keySet());
            if (sections == 0) throw new IOException("No matching pins");
            if ((sections & DesktopSnapshot.HOME) != 0) movePins(desired, now, profile);
            if (desired.includes(DesktopSnapshot.SETTINGS)) write(desired.flags);
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
        if (desired.includes(DesktopSnapshot.SETTINGS)) current = desired.flags;
    }

    private void movePins(DesktopSnapshot desired, Preview now, InvariantDeviceProfile profile)
            throws IOException {
        WorkspaceStore workspace = new WorkspaceStore(context, helper);
        List<Item> moves = DesktopLayout.plan(desired, workspace.readItems(), now.matches,
                now.pages, profile.numColumns, profile.numRows, profile.numHotseatIcons,
                profile.getAllAppsButtonRank(), () -> {
                    long page = helper.generateNewScreenId();
                    ContentValues values = new ContentValues();
                    values.put(WorkspaceScreens._ID, page);
                    values.put(WorkspaceScreens.SCREEN_RANK, android.database.DatabaseUtils
                            .longForQuery(db, "SELECT COALESCE(MAX(screenRank),0)+1 FROM workspaceScreens",
                                    null));
                    db.insertOrThrow(WorkspaceScreens.TABLE_NAME, null, values);
                    return page;
                });
        for (Item item : moves) {
            ContentValues values = new ContentValues();
            values.put(CONTAINER, item.dock ? CONTAINER_HOTSEAT : CONTAINER_DESKTOP);
            values.put(SCREEN, item.page);
            values.put(CELLX, item.x);
            values.put(CELLY, item.y);
            values.put(MODIFIED, System.currentTimeMillis());
            if (db.update(TABLE_NAME, values, "_id=?", new String[]{String.valueOf(item.id)}) != 1) {
                throw new IOException("Layout changed");
            }
        }
    }
}
