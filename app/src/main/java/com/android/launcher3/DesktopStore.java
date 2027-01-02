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
import com.android.launcher3.DesktopSnapshot.Options;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;
import com.android.launcher3.WorkspaceGrid.Item;

import java.io.IOException;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

/** The settings row lives in the same transaction as position updates, not a preferences mirror. */
public final class DesktopStore {
    private final Context context;
    private final LauncherProvider.DatabaseHelper helper;
    private final SQLiteDatabase db;
    private final TopologyReader topologyReader;
    private static volatile int current = -1;

    interface TopologyReader {
        // Called under the same transaction as the rank and favorite reads.
        BackupTopology read(SQLiteDatabase db) throws IOException;
    }

    static final class BackupTopology {
        final long rolePage, revision;
        final List<Long> ordinaryPages;

        BackupTopology(long rolePage, long revision, List<Long> legacyBackupOrder)
                throws IOException {
            if (rolePage <= 0 || revision <= 0 || legacyBackupOrder == null
                    || legacyBackupOrder.isEmpty() || !Long.valueOf(0).equals(legacyBackupOrder.get(0))
                    || legacyBackupOrder.contains(rolePage)
                    || new HashSet<>(legacyBackupOrder).size() != legacyBackupOrder.size()
                    || legacyBackupOrder.stream().anyMatch(id -> id == null || id < 0)) {
                throw new IOException("Invalid desktop backup topology");
            }
            this.rolePage = rolePage;
            this.revision = revision;
            this.ordinaryPages = Collections.unmodifiableList(new ArrayList<>(legacyBackupOrder));
        }
    }

    DesktopStore(Context context) {
        this(context, CompanionBackupTopology::read);
    }

    DesktopStore(Context context, TopologyReader topologyReader) {
        this.context = context;
        this.topologyReader = topologyReader;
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

    // Field numbers belong to our local wire format. Existing private preferences are a
    // read-only upgrade source, consulted only when this exact field has no SQLite row.
    private static String oldKey(int bit) {
        switch (bit) {
            case Options.ICON: return "desktop.icon-scale.v1";
            case Options.LABEL: return "desktop.label-scale.v1";
            case Options.COLUMNS: return "drawer.columns";
            case Options.EFFECT: return "workspace.scroll.effect";
            case Options.COMPANION_SCROLL: return "workspace.scroll.companion";
            case Options.WALLPAPER_SCROLL: return "settings_key_enable_scroll_wallpaper";
            case Options.LIGHT_WALLPAPER: return "settings_key_enable_adaptation_light_wallpaper";
            case Options.MENU_VERSION: return "home.menu.version.v1";
            case Options.MENU_SPEED: return "home.menu.speed.v1";
            case Options.MENU_LABELS: return "home.menu.labels.v1";
            default: throw new IllegalArgumentException("Unknown desktop option");
        }
    }

    private Options readOptions(int mask) throws IOException {
        return readOptions(mask, false);
    }

    private Options readOptions(int mask, boolean renderOnly) throws IOException {
        if (mask == 0) return Options.EMPTY;
        Options result = Options.EMPTY;
        android.content.SharedPreferences prefs = Utilities.getPrefs(context);
        try {
            if (android.database.DatabaseUtils.longForQuery(db,
                    "SELECT count(*) FROM sqlite_master WHERE type='table' AND name='desktop_options_v1'", null) != 0) {
                try (Cursor rows = db.rawQuery("SELECT field,value,typeof(value) FROM desktop_options_v1 WHERE (field & ?) != 0",
                        new String[]{String.valueOf(mask)})) {
                    while (rows.moveToNext()) {
                        long value = rows.getLong(1), field = rows.getLong(0);
                        if (!"integer".equals(rows.getString(2)) || value < 0 || value > 255
                                || field < 1 || field > Options.LAST) {
                            throw new IOException("Invalid stored desktop option");
                        }
                        result = result.with((int) field, (int) value);
                    }
                }
            }
            for (int bit = 1; bit <= Options.LAST; bit <<= 1) {
                if ((mask & bit) == 0 || (result.mask & bit) != 0) continue;
                String key = oldKey(bit);
                if (!prefs.contains(key)) continue;
                try {
                    boolean toggle = bit == Options.COMPANION_SCROLL
                            || bit == Options.WALLPAPER_SCROLL || bit == Options.LIGHT_WALLPAPER
                            || bit == Options.MENU_LABELS;
                    int value = toggle
                            ? (prefs.getBoolean(key, false) ? 1 : 0) : prefs.getInt(key, -1);
                    // Historical menu renderer treats a non-one integer as Old.
                    // Keep that local rendering fallback but refuse to export it.
                    if (renderOnly && bit == Options.MENU_VERSION && value != 1) value = 0;
                    result = result.with(bit, value);
                } catch (ClassCastException | IllegalArgumentException invalid) {
                    if (!renderOnly) throw invalid; // Do not export a guessed value.
                }
            }
        } catch (ClassCastException | IllegalArgumentException invalid) {
            throw new IOException("Invalid local desktop option", invalid);
        }
        return result;
    }

    private int writeOptions(Options desired, Options now) {
        int changed = 0;
        for (int bit = 1; bit <= Options.LAST; bit <<= 1) {
            if ((desired.mask & bit) == 0 || desired.value(bit, -1) == now.value(bit, -1)) continue;
            if (changed == 0) {
                db.execSQL("CREATE TABLE IF NOT EXISTS desktop_options_v1 "
                        + "(field INTEGER PRIMARY KEY, value INTEGER NOT NULL)");
            }
            db.execSQL("INSERT OR REPLACE INTO desktop_options_v1(field,value) VALUES (?,?)",
                    new Object[]{bit, desired.value(bit, -1)});
            changed |= bit;
        }
        return changed;
    }

    // The committed SQLite row already wins, including after a crash before cleanup.
    // Only retire superseded allowlisted keys after commit; an interrupted or failed restore
    // must leave the old setting intact. There is no reverse synchronization to preferences.
    private void retireLegacy(int mask) {
        if (mask == 0) return;
        try {
            android.content.SharedPreferences prefs = Utilities.getPrefs(context);
            android.content.SharedPreferences.Editor editor = null;
            for (int bit = 1; bit <= Options.LAST; bit <<= 1) {
                if ((mask & bit) == 0 || !prefs.contains(oldKey(bit))) continue;
                if (editor == null) editor = prefs.edit();
                editor.remove(oldKey(bit));
            }
            if (editor != null) editor.apply();
        } catch (RuntimeException unavailable) {
            // Cleanup is optional; it cannot change the already committed outcome.
        }
    }

    private static Context visualOwner;
    private static Options visualCache = Options.EMPTY;

    private static int visualKnown;

    static synchronized Options visual(Context context, int mask) {
        Context app = context.getApplicationContext();
        if (visualOwner != app) {
            invalidateOptions();
            visualOwner = app;
        }
        if ((visualKnown & mask) != mask) {
            try {
                DesktopStore store = new DesktopStore(app);
                // Both axes (and both scroll fields) are observed in a single generation.
                // An absent value is cached as absent; rendering a default never persists it.
                int read = mask;
                store.db.beginTransactionNonExclusive();
                try {
                    Options readBack = store.readOptions(read, true);
                    for (int bit = 1; bit <= Options.LAST; bit <<= 1) {
                        if ((readBack.mask & bit) != 0) visualCache = visualCache.with(bit, readBack.value(bit, -1));
                    }
                    store.db.setTransactionSuccessful();
                } finally {
                    store.db.endTransaction();
                }
                visualKnown |= read;
            } catch (IOException | RuntimeException unavailable) {
                return Options.EMPTY;
            }
        }
        return visualCache;
    }

    static int option(Context context, int bit, int fallback) {
        return visual(context, bit).value(bit, fallback);
    }

    private static synchronized void invalidateOptions() {
        visualKnown = 0;
        visualCache = Options.EMPTY;
    }

    static void setOptions(Context context, Options changes) {
        DesktopStore store = new DesktopStore(context);
        store.db.beginTransaction();
        try {
            // Explicit user edits may repair malformed legacy preferences without adopting them.
            store.writeOptions(changes, Options.EMPTY);
            store.db.setTransactionSuccessful();
        } finally {
            store.db.endTransaction();
        }
        invalidateOptions();
        store.retireLegacy(changes.mask);
    }

    /** A menu dialog may have outlived a reviewed Settings restore or version change. */
    static boolean changeMenuOption(Context context, int field, int before, int value) {
        if (field != Options.MENU_VERSION && field != Options.MENU_SPEED
                && field != Options.MENU_LABELS) return false;
        try {
            DesktopStore store = new DesktopStore(context);
            int changed;
            store.db.beginTransaction();
            try {
                Options now = store.readOptions(Options.MENU, true);
                int actual = now.value(field, field == Options.MENU_SPEED ? 0 : 1);
                if (actual != before || actual == value || (field != Options.MENU_VERSION
                        && now.value(Options.MENU_VERSION, 1) != 1)) return false;
                changed = store.writeOptions(Options.EMPTY.with(field, value), now);
                store.db.setTransactionSuccessful();
            } finally {
                store.db.endTransaction();
            }
            if (changed != 0) {
                invalidateOptions();
                store.retireLegacy(changed);
            }
            return changed != 0;
        } catch (IOException | RuntimeException failure) {
            // Re-read on failure; do not present a speculative or ambiguous commit.
            invalidateOptions();
            return false;
        }
    }

    /** Read/write the drawer's single shared width; never read Home grid dimensions here. */
    public static int drawerColumns(Context context) {
        return option(context, Options.COLUMNS, 4);
    }

    public static void setDrawerColumns(Context context, int columns) {
        setOptions(context, Options.EMPTY.with(Options.COLUMNS, columns));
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

    /** Native row identity is private transient review evidence, never part of the wire. */
    private static final class LocalPin {
        final Spot spot;
        final long id, owner, screen;
        final int container, cellX, cellY;
        // Intent, title, icon package/resource/digest, restored, rank, options,
        // widget ID/provider. The icon bytes themselves are not retained.
        final List<String> metadata;
        final LauncherActivityInfo activity;

        LocalPin(Spot spot, long id, long owner, long screen, int container, int cellX, int cellY,
                List<String> metadata, LauncherActivityInfo activity) {
            this.spot = spot;
            this.id = id;
            this.owner = owner;
            this.screen = screen;
            this.container = container;
            this.cellX = cellX;
            this.cellY = cellY;
            this.metadata = Collections.unmodifiableList(new ArrayList<>(metadata));
            this.activity = activity;
        }

        boolean interchangeable(LocalPin other) {
            return owner == other.owner && spot.fingerprint.equals(other.spot.fingerprint)
                    && metadata.equals(other.metadata);
        }

        @Override public boolean equals(Object object) {
            if (!(object instanceof LocalPin)) return false;
            LocalPin other = (LocalPin) object;
            return id == other.id && owner == other.owner && screen == other.screen
                    && container == other.container && cellX == other.cellX && cellY == other.cellY
                    && spot.key().equals(other.spot.key()) && metadata.equals(other.metadata);
        }

        @Override public int hashCode() {
            return Objects.hash(id, owner, screen, container, cellX, cellY, spot.key(), metadata);
        }
    }

    private static String digest(String value) {
        if (value == null) return null;
        try {
            return new String(MessageDigest.getInstance("SHA-256").digest(
                    value.getBytes(StandardCharsets.UTF_8)), StandardCharsets.ISO_8859_1);
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }

    private static String iconDigest(byte[] bytes) {
        if (bytes == null) return null;
        char[] hex = new char[bytes.length * 2];
        final String digits = "0123456789ABCDEF";
        for (int i = 0; i < bytes.length; i++) {
            hex[i * 2] = digits.charAt((bytes[i] & 255) >>> 4);
            hex[i * 2 + 1] = digits.charAt(bytes[i] & 15);
        }
        return digest(new String(hex));
    }

    // Only needed for a singleton live candidate with several non-exact saved
    // destinations. The current native AppInfo/icon-cache witness is local;
    // never infer a customized item's old destination from its digest alone.
    private boolean ordinary(LocalPin pin) {
        try {
            List<String> m = pin.metadata;
            AppInfo app = new AppInfo(pin.activity, pin.activity.getUser(), false);
            if (!Objects.equals(m.get(0), AppInfo.makeLaunchIntent(pin.activity).toUri(0))
                    || m.get(2) != null || m.get(3) != null
                    || !"0".equals(m.get(5)) || !"0".equals(m.get(6)) || !"0".equals(m.get(7))
                    || !"-1".equals(m.get(8)) || m.get(9) != null) return false;
            LauncherAppState.getInstance(context).getIconCache().getTitleAndIcon(app, pin.activity, false);
            return (m.get(1) == null || Objects.equals(m.get(1), app.title == null ? null : app.title.toString()))
                    && (m.get(4) == null || (app.iconBitmap != null
                            && m.get(4).equals(iconDigest(Utilities.flattenBitmap(app.iconBitmap)))));
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    /** Match exact positions first across every digest, then only distinct provably safe rows. */
    private Preview assign(DesktopSnapshot desired, Preview current) throws IOException {
        Map<String, Long> assigned = new LinkedHashMap<>();
        Map<String, List<Spot>> requested = new LinkedHashMap<>();
        Map<String, List<LocalPin>> candidates = new LinkedHashMap<>();
        java.util.Set<Long> used = new HashSet<>();
        List<Spot> ordered = new ArrayList<>(desired.spots.values());
        ordered.sort(DesktopSnapshot.SPOT_ORDER);
        for (Spot spot : ordered) {
            LocalPin exact = current.pins.get(spot.key());
            if (exact != null) {
                if (!used.add(exact.id)) throw new IOException("Invalid reviewed pin identity");
                assigned.put(spot.key(), exact.id);
            } else {
                requested.computeIfAbsent(spot.fingerprint, key -> new ArrayList<>()).add(spot);
            }
        }
        for (LocalPin pin : current.pins.values()) {
            if (!used.contains(pin.id)) {
                candidates.computeIfAbsent(pin.spot.fingerprint, key -> new ArrayList<>()).add(pin);
            }
        }
        for (Map.Entry<String, List<Spot>> entry : requested.entrySet()) {
            List<Spot> destinations = entry.getValue();
            List<LocalPin> rows = candidates.get(entry.getKey());
            if (rows == null || rows.isEmpty()) continue;
            rows.sort((left, right) -> {
                int order = DesktopSnapshot.SPOT_ORDER.compare(left.spot, right.spot);
                return order != 0 ? order : Long.compare(left.id, right.id);
            });
            if (rows.size() == 1 && destinations.size() > 1) {
                if (!ordinary(rows.get(0))) throw new IOException("Ambiguous repeated app positions");
            } else if (rows.size() > 1) {
                LocalPin first = rows.get(0);
                for (LocalPin row : rows) {
                    if (!first.interchangeable(row)) throw new IOException("Ambiguous repeated app positions");
                }
            }
            // Exact matches are already reserved. A single residual pair may
            // move even a customized row, preserving its unexported metadata.
            for (int i = 0; i < Math.min(rows.size(), destinations.size()); i++) {
                if (!used.add(rows.get(i).id)) throw new IOException("Invalid reviewed pin identity");
                assigned.put(destinations.get(i).key(), rows.get(i).id);
            }
        }
        return new Preview(current.local, assigned, current.pins, current.pages,
                current.topology, current.gridState, current.gridSource, desired.encode());
    }

    static final class Preview {
        final DesktopSnapshot local;
        final Map<String, Long> matches;
        private final Map<String, LocalPin> pins;
        private final byte[] reviewedWire;
        final List<Long> pages;
        final BackupTopology topology;
        final DesktopGridStore.RestoreState gridState;
        final InvariantDeviceProfile gridSource;

        Preview(DesktopSnapshot local, Map<String, Long> matches, Map<String, LocalPin> pins, List<Long> pages,
                BackupTopology topology, DesktopGridStore.RestoreState gridState,
                InvariantDeviceProfile gridSource, byte[] reviewedWire) {
            this.local = local;
            this.matches = Collections.unmodifiableMap(new LinkedHashMap<>(matches));
            this.pins = Collections.unmodifiableMap(new LinkedHashMap<>(pins));
            this.reviewedWire = reviewedWire == null ? null : reviewedWire.clone();
            this.pages = pages;
            this.topology = topology;
            this.gridState = gridState;
            this.gridSource = gridSource;
        }

        boolean sameTopology(Preview other) {
            if (topology == null || other.topology == null) return topology == other.topology;
            return topology.rolePage == other.topology.rolePage
                    && topology.revision == other.topology.revision;
        }

        void checkDestinations(DesktopSnapshot desired) throws IOException {
            if (topology == null) return; // Keep the explicit legacy placement fallback.
            for (Spot spot : desired.spots.values()) {
                if (spot.page >= pages.size() && matches.containsKey(spot.key())) {
                    throw new IOException("Ordinary backup page is no longer available");
                }
            }
        }

        int count(DesktopSnapshot desired) {
            int result = 0;
            for (String key : desired.spots.keySet()) if (matches.containsKey(key)) result++;
            return result;
        }
    }

    Preview previewRestore(DesktopSnapshot desired) throws IOException {
        Preview result = assign(desired, scan(desired.sections, desired.options.mask,
                desired.gridId != 0, desired.gridId != 0));
        result.checkDestinations(desired);
        if (desired.gridId != 0) checkGridSpots(desired, result.gridSource);

        return result;
    }

    private void checkGridSpots(DesktopSnapshot desired, InvariantDeviceProfile source) throws IOException {
        ClassicGridProfile chosen = ClassicGridProfile.forId(desired.gridId);
        if (chosen == null || source == null) throw new IOException("Unknown desktop grid");
        for (Spot spot : desired.spots.values()) {
            if (spot.page == DesktopSnapshot.DOCK
                    ? spot.x >= source.numHotseatIcons || spot.x == source.getAllAppsButtonRank()
                    : spot.x >= chosen.columns || spot.y >= chosen.rows) {
                throw new IOException("Backup position outside its selected grid");
            }
        }
    }

    Preview scan(int sections) throws IOException {
        return scan(sections, Options.ALL, true, false);
    }

    private Preview scan(int sections, int fields, boolean captureGrid, boolean reviewGrid) throws IOException {
        if (db.inTransaction()) return scanInside(sections, fields, captureGrid, reviewGrid);
        db.beginTransactionNonExclusive();
        try {
            Preview result = scanInside(sections, fields, captureGrid, reviewGrid);
            db.setTransactionSuccessful();
            return result;
        } finally {
            db.endTransaction();
        }
    }

    private Preview scanInside(int sections, int fields, boolean captureGrid, boolean reviewGrid) throws IOException {
        Options options = readOptions((sections & DesktopSnapshot.SETTINGS) != 0 ? fields : 0);
        int flags = (sections & DesktopSnapshot.SETTINGS) != 0 ? readFlags() : 0;
        int gridId = captureGrid && (sections & DesktopSnapshot.SETTINGS) != 0
                ? DesktopGridStore.selected(db) : 0;
        DesktopGridStore.RestoreState gridState = reviewGrid
                ? new DesktopGridStore(context, helper).reviewRestore() : null;
        InvariantDeviceProfile gridSource = reviewGrid ? LauncherAppState.getIDP(context) : null;
        BackupTopology topology = sections != DesktopSnapshot.SETTINGS || reviewGrid
                ? topologyReader.read(db) : null;
        if (reviewGrid && (gridSource.desktopGridId != gridState.selected
                || (gridState.topology == null) != (topology == null)
                || (topology != null && (topology.revision != gridState.topology.revision
                        || !topology.ordinaryPages.equals(gridState.topology.legacyBackupOrder()))))) {
            throw new IOException("Reopen desktop grid preview");
        }
        if (sections == DesktopSnapshot.SETTINGS) {
            return new Preview(new DesktopSnapshot(flags, false, options, gridId).select(sections),
                    Collections.emptyMap(), Collections.emptyMap(), Collections.emptyList(), topology, gridState, gridSource, null);
        }
        if (sections != DesktopSnapshot.HOME && sections != DesktopSnapshot.BOTH) throw new IOException();
        List<Long> pages;
        if (topology != null) {
            pages = topology.ordinaryPages;
        } else {
            // A numeric 1000 without a typed record is an ordinary legacy page.
            List<Long> legacy = new ArrayList<>();
            legacy.add(0L);
            try (Cursor c = db.rawQuery("SELECT _id FROM workspaceScreens WHERE _id>0 ORDER BY screenRank,_id",
                    null)) {
                while (c.moveToNext()) legacy.add(c.getLong(0));
            }
            pages = Collections.unmodifiableList(legacy);
        }
        UserHandle user = Process.myUserHandle();
        UserManager users = context.getSystemService(UserManager.class);
        long owner = helper.getDefaultUserSerial();
        if (users == null || owner < 0 || !user.equals(users.getUserForSerialNumber(owner))
                || !users.isUserUnlocked(user) || users.isQuietModeEnabled(user)) throw new IOException();
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        if (apps == null) throw new IOException();
        Map<String, Long> matches = new LinkedHashMap<>();
        Map<String, LocalPin> pins = new LinkedHashMap<>();
        Set<Long> nativeIds = new HashSet<>();
        boolean widgets = false;
        List<Spot> spots = new ArrayList<>();
        try (Cursor c = db.rawQuery("SELECT _id,itemType,container,screen,cellX,cellY,intent,title,iconPackage,iconResource,"
                + "CASE WHEN icon IS NULL THEN NULL ELSE hex(icon) END,restored,rank,options,appWidgetId,appWidgetProvider "
                + "FROM favorites WHERE profileId=? AND container IN (?,?) AND spanX=1 AND spanY=1 "
                + "AND itemType=? ORDER BY _id", new String[]{String.valueOf(owner),
                String.valueOf(CONTAINER_DESKTOP), String.valueOf(CONTAINER_HOTSEAT),
                String.valueOf(ITEM_TYPE_APPLICATION)})) {
            while (c.moveToNext()) {
                boolean dock = c.getInt(2) == CONTAINER_HOTSEAT;
                if ((!dock && topology != null && c.getLong(3) == topology.rolePage)
                        || c.isNull(6)) continue;
                ComponentName name = Intent.parseUri(c.getString(6), 0).getComponent();
                LauncherActivityInfo activity = name == null ? null : available(apps, user, name);
                if (activity == null) continue;
                int page = dock ? DesktopSnapshot.DOCK : pages.indexOf(c.getLong(3));
                if (!dock && page < 0) throw new IOException();
                Spot spot = new Spot(name.flattenToString(), page, dock ? c.getInt(3) : c.getInt(4),
                        dock ? 0 : c.getInt(5));
                List<String> metadata = new ArrayList<>(10);
                for (int column = 6; column <= 15; column++) {
                    String value = c.isNull(column) ? null : c.getString(column);
                    metadata.add(column == 10 ? digest(value) : value);
                }
                long id = c.getLong(0);
                if (id < 0 || !nativeIds.add(id) || pins.put(spot.key(), new LocalPin(spot,
                        id, owner, c.getLong(3), c.getInt(2), c.getInt(4), c.getInt(5),
                        metadata, activity)) != null) throw new IOException("Invalid desktop pin identity");
                spots.add(spot);
                matches.put(spot.key(), id);
            }
        } catch (URISyntaxException badRow) {
            throw new IOException(badRow);
        }
        String widgetQuery = "SELECT 1 FROM favorites WHERE profileId=? AND itemType=?";
        String[] widgetArgs = {String.valueOf(owner), String.valueOf(ITEM_TYPE_APPWIDGET)};
        if (topology != null) {
            widgetQuery += " AND NOT (container IS ? AND screen IS ?)";
            widgetArgs = new String[]{widgetArgs[0], widgetArgs[1], String.valueOf(CONTAINER_DESKTOP),
                    String.valueOf(topology.rolePage)};
        }
        try (Cursor c = db.rawQuery(widgetQuery + " LIMIT 1", widgetArgs)) {
            widgets = c.moveToFirst();
        }
        DesktopSnapshot local = new DesktopSnapshot(flags, widgets, options, gridId).select(sections);
        for (Spot spot : spots) local.add(spot);
        if (helper.getDefaultUserSerial() != owner || !user.equals(users.getUserForSerialNumber(owner))
                || !users.isUserUnlocked(user) || users.isQuietModeEnabled(user)) {
            throw new IOException("Desktop profile changed during review");
        }
        return new Preview(local, matches, pins, pages, topology, gridState, gridSource, null);
    }

    private LauncherActivityInfo available(LauncherApps apps, UserHandle user, ComponentName name) {
        // Only resolve local pinned targets, never enumerate based on data from a document.
        for (LauncherActivityInfo info : apps.getActivityList(name.getPackageName(), user)) {
            if (user.equals(info.getUser()) && name.equals(info.getComponentName())
                    && apps.isActivityEnabled(name, user)) return info;
        }
        return null;
    }

    enum RestoreChange { NO_CHANGE, REBIND, REINFLATE }

    RestoreChange apply(DesktopSnapshot desired, Preview prior) throws IOException {
        return apply(desired, prior, null);
    }

    /** Only DesktopGridChange supplies a validated, reviewed target profile. */
    RestoreChange apply(DesktopSnapshot desired, Preview prior, InvariantDeviceProfile gridTarget)
            throws IOException {
        int optionsWritten = 0;
        boolean reload = false;
        boolean gridRequested = desired.gridId != 0;
        InvariantDeviceProfile profile = desired.includes(DesktopSnapshot.HOME) || gridRequested
                ? LauncherAppState.getIDP(context) : null;
        ClassicGridProfile chosen = gridRequested ? ClassicGridProfile.forId(desired.gridId) : null;
        if (gridRequested && (gridTarget == null || prior.gridSource != profile
                || chosen == null || gridTarget.desktopGridId != chosen.id
                || gridTarget.numRows != chosen.rows || gridTarget.numColumns != chosen.columns
                || profile.numHotseatIcons != gridTarget.numHotseatIcons
                || profile.getAllAppsButtonRank() != gridTarget.getAllAppsButtonRank())) {
            throw new IOException("Grid restore requires current reviewed profile");
        }
        boolean gridChanged = gridRequested && profile.desktopGridId != chosen.id;
        db.beginTransaction();
        try {
            Preview current = scanInside(desired.sections, desired.options.mask, gridRequested, gridRequested);
            if (prior == null || !Arrays.equals(prior.reviewedWire, desired.encode())
                    || !prior.sameTopology(current) || !Arrays.equals(prior.local.encode(), current.local.encode())
                    || !prior.pins.equals(current.pins) || !prior.pages.equals(current.pages)
                    || (gridRequested && (prior.gridState == null || current.gridSource != profile
                            || !prior.gridState.same(current.gridState)))) {
                throw new IOException("Reopen preview");
            }
            Preview now = assign(desired, current);
            if (!prior.matches.equals(now.matches)) throw new IOException("Reopen preview");
            now.checkDestinations(desired);
            if (gridRequested) checkGridSpots(desired, profile);
            int sections = desired.restorableSections(now.matches.keySet());
            if (sections == 0) throw new IOException("No matching pins");
            DesktopGridStore.RestoreGrid grid = null;
            if (gridRequested) {
                List<Item> restored = (sections & DesktopSnapshot.HOME) == 0
                        ? Collections.emptyList() : DesktopLayout.destinations(desired, now.matches, now.pages);
                try {
                    grid = new DesktopGridStore(context, helper).restoreInCallerTransaction(
                            prior.gridState, profile, chosen, restored);
                } catch (RuntimeException blocked) {
                    throw new IOException("Grid cannot preserve existing layout", blocked);
                }
            }
            if ((sections & DesktopSnapshot.HOME) != 0) {
                if (grid != null) {
                    reload = grid.moved;
                } else {
                    reload = movePins(desired, now, profile);
                }
            }
            if (desired.includes(DesktopSnapshot.SETTINGS)) {
                if (now.local.flags != desired.flags) {
                    write(desired.flags);
                    reload = true;
                }
                optionsWritten = writeOptions(desired.options, now.local.options);
            }
            if (grid != null) {
                grid.finish(gridChanged);
                if (desired.repeatedPins() || now.local.repeatedPins()) verifyRepeatedPins(now, null);
                if (LauncherAppState.getIDP(context) != profile) throw new IOException("Reopen desktop grid preview");
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
        if (desired.includes(DesktopSnapshot.SETTINGS)) {
            current = desired.flags;
            if (optionsWritten != 0) {
                invalidateOptions();
                retireLegacy(optionsWritten);
            }
        }
        if (gridChanged || (optionsWritten & (Options.ICON | Options.LABEL)) != 0) return RestoreChange.REINFLATE;
        return reload || optionsWritten != 0 ? RestoreChange.REBIND : RestoreChange.NO_CHANGE;
    }

    private boolean movePins(DesktopSnapshot desired, Preview now, InvariantDeviceProfile profile) throws IOException {
        WorkspaceStore workspace = new WorkspaceStore(context, helper);
        List<Item> occupied = workspace.readItems();
        if (now.topology != null) {
            // Leave typed role cells/widgets at their exact existing IDs and positions.
            occupied.removeIf(item -> !item.dock && item.page == now.topology.rolePage);
        }
        List<Item> moves = DesktopLayout.plan(desired, occupied, now.matches,
                now.pages,
                profile.numColumns, profile.numRows, profile.numHotseatIcons,
                profile.getAllAppsButtonRank(), () -> {
                    long page = helper.generateNewScreenId();
                    if (now.topology != null && page == now.topology.rolePage) {
                        throw new IllegalStateException("Not an ordinary screen");
                    }
                    ContentValues values = new ContentValues();
                    values.put(WorkspaceScreens._ID, page);
                    values.put(WorkspaceScreens.SCREEN_RANK, android.database.DatabaseUtils
                            .longForQuery(db, "SELECT COALESCE(MAX(screenRank),0)+1 FROM workspaceScreens",
                                    null));
                    db.insertOrThrow(WorkspaceScreens.TABLE_NAME, null, values);
                    return page;
                });
        boolean repeated = desired.repeatedPins() || now.local.repeatedPins();
        boolean changed = false;
        Map<Long, Item> expected = new LinkedHashMap<>();
        for (Item item : moves) {
            if (expected.put(item.id, item) != null) throw new IOException("Invalid reviewed pin identity");
            // Repeated copies may have distinct customization, so exact positions
            // remain fixed without rewriting them. Keep the legacy unique-wire path.
            if (repeated && occupied.stream().anyMatch(previous -> previous.id == item.id
                    && previous.page == item.page && previous.x == item.x && previous.y == item.y
                    && previous.dock == item.dock)) continue;
            ContentValues values = new ContentValues();
            values.put(CONTAINER, item.dock ? CONTAINER_HOTSEAT : CONTAINER_DESKTOP);
            values.put(SCREEN, item.page);
            values.put(CELLX, item.x);
            values.put(CELLY, item.y);
            values.put(MODIFIED, System.currentTimeMillis());
            if (db.update(TABLE_NAME, values, "_id=?", new String[]{String.valueOf(item.id)}) != 1) {
                throw new IOException("Layout changed");
            }
            changed = true;
        }
        if (repeated) verifyRepeatedPins(now, expected);
        return changed;
    }

    /** Verify all ordinary reviewed identities and metadata before the caller commits.
     * A grid restore already verifies every native rectangle/rank in RestoreGrid.finish. */
    private void verifyRepeatedPins(Preview prior, Map<Long, Item> expected) throws IOException {
        Preview stored = scanInside(DesktopSnapshot.HOME, 0, false, false);
        Map<Long, LocalPin> rows = new LinkedHashMap<>();
        for (LocalPin pin : stored.pins.values()) {
            if (rows.put(pin.id, pin) != null) throw new IOException("Repeated pin readback changed");
        }
        if (rows.size() != prior.pins.size()) throw new IOException("Repeated pin count changed");
        for (LocalPin before : prior.pins.values()) {
            LocalPin after = rows.get(before.id);
            if (after == null || !before.interchangeable(after)) throw new IOException("Repeated pin identity changed");
            if (expected == null) continue;
            Item move = expected.get(before.id);
            long page = move == null ? before.screen : move.page;
            int container = move == null ? before.container : move.dock ? CONTAINER_HOTSEAT : CONTAINER_DESKTOP;
            int x = move == null ? before.cellX : move.x;
            int y = move == null ? before.cellY : move.y;
            if (after.screen != page || after.container != container || after.cellX != x || after.cellY != y) {
                throw new IOException("Repeated pin placement changed");
            }
        }
    }
}
