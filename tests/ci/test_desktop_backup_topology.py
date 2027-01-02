"""Production DesktopStore and layout paths against disposable file SQLite and host Android peers."""
import os
from pathlib import Path
import shutil
import sqlite3
import subprocess
import sys
import tempfile
import unittest

from test_workspace_page_removal_store import FIXTURE_FILES, PACKAGE, ROOT


APP = ROOT / "app/src/main/java/com/android/launcher3"
PEERS = {
    "android/content/SharedPreferences.java": """package android.content;
public interface SharedPreferences {
    boolean contains(String key);
    boolean getBoolean(String key, boolean fallback);
    int getInt(String key, int fallback);
    Editor edit();
    interface Editor { Editor remove(String key); Editor putInt(String key,int value); void apply(); }
}""",
    "android/content/ContentProviderClient.java": """package android.content;
public final class ContentProviderClient implements AutoCloseable {
    private final Object owner;
    ContentProviderClient(Object owner) { this.owner = owner; }
    public Object getLocalContentProvider() { return owner; }
    public void close() {}
}""",
    "android/content/ContentValues.java": """package android.content;
public final class ContentValues extends java.util.LinkedHashMap<String,Object> {
    private static final long serialVersionUID = 1L;
}""",
    "android/content/Context.java": """package android.content;
import android.database.sqlite.SQLiteDatabase;
import android.content.pm.LauncherApps;
import android.os.UserManager;
import com.android.launcher3.LauncherProvider;
public final class Context {
    private final LauncherProvider provider;
    public Context(SQLiteDatabase db) { provider = new LauncherProvider(db); }
    public Context getApplicationContext() { return this; }
    public Context getContentResolver() { return this; }
    public ContentProviderClient acquireContentProviderClient(String name) {
        return new ContentProviderClient(provider);
    }
    public <T> T getSystemService(Class<T> type) {
        return type.cast(type == LauncherApps.class ? new LauncherApps() : new UserManager());
    }
}""",
    "android/content/ComponentName.java": """package android.content;
public final class ComponentName {
    private final String flat;
    public ComponentName(String flat) { this.flat = flat; }
    public String flattenToString() { return flat; }
    public String getPackageName() { return flat.substring(0,flat.indexOf('/')); }
    @Override public boolean equals(Object x) {
        return x instanceof ComponentName && flat.equals(((ComponentName)x).flat);
    }
    @Override public int hashCode() { return flat.hashCode(); }
}""",
    "android/content/Intent.java": """package android.content;
public final class Intent {
    private final ComponentName name;
    private Intent(ComponentName name) { this.name = name; }
    public String toUri(int flags) { return name.flattenToString(); }
    public static Intent fromComponent(ComponentName name) { return new Intent(name); }
    public ComponentName getComponent() { return name; }
    public static Intent parseUri(String value, int flags) throws java.net.URISyntaxException {
        if (!value.contains("/")) throw new java.net.URISyntaxException(value, "fixture component");
        return new Intent(new ComponentName(value));
    }
}""",
    "android/content/pm/LauncherApps.java": """package android.content.pm;
import android.content.ComponentName;
import android.os.UserHandle;
public final class LauncherApps {
    public java.util.List<LauncherActivityInfo> getActivityList(String name, UserHandle user) {
        return java.util.Collections.singletonList(new LauncherActivityInfo(name + "/Main", user));
    }
    public boolean isActivityEnabled(ComponentName name, UserHandle user) { return true; }
}""",
    "android/content/pm/LauncherActivityInfo.java": """package android.content.pm;
import android.content.ComponentName;
import android.os.UserHandle;
public final class LauncherActivityInfo {
    private final String name;
    private final UserHandle user;
    LauncherActivityInfo(String name, UserHandle user) { this.name = name; this.user = user; }
    public ComponentName getComponentName() { return new ComponentName(name); }
    public UserHandle getUser() { return user; }
}""",
    "android/os/UserHandle.java": "package android.os; public final class UserHandle {}",
    "android/os/Process.java": """package android.os;
public final class Process {
    private static final UserHandle USER = new UserHandle();
    public static UserHandle myUserHandle() { return USER; }
}""",
    "android/os/UserManager.java": """package android.os;
public final class UserManager {
    public UserHandle getUserForSerialNumber(long owner) { return owner == 7 ? Process.myUserHandle() : null; }
    public boolean isUserUnlocked(UserHandle user) { return true; }
    public boolean isQuietModeEnabled(UserHandle user) { return false; }
}""",
    "android/database/DatabaseUtils.java": """package android.database;
public final class DatabaseUtils {
    public static long longForQuery(android.database.sqlite.SQLiteDatabase db, String sql, String[] args) {
        try (Cursor c = db.rawQuery(sql, args)) {
            if (!c.moveToFirst()) throw new AssertionError("missing scalar");
            return c.getLong(0);
        }
    }
}""",
    "com/android/launcher3/LauncherProvider.java": """package com.android.launcher3;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
public final class LauncherProvider {
    static final String AUTHORITY = "fixture", EMPTY_DATABASE_CREATED="empty";
    final DatabaseHelper mOpenHelper;
    public LauncherProvider(SQLiteDatabase db) { mOpenHelper = new DatabaseHelper(db); }
    void createDbIfNotExists() {}
    static final class DatabaseHelper {
        private final SQLiteDatabase db;
        DatabaseHelper(SQLiteDatabase db) { this.db = db; }
        SQLiteDatabase getWritableDatabase() { return db; }
        long getDefaultUserSerial() { return 7; }
        long generateNewScreenId() {
            return Long.getLong("test.new.page", DatabaseUtils.longForQuery(db,
                    "SELECT COALESCE(MAX(_id),0)+1 FROM workspaceScreens", null));
        }
    }
}""",
    "com/android/launcher3/LauncherAppState.java": """package com.android.launcher3;
class LauncherAppState {
    static LauncherAppState getInstance(android.content.Context c) { return new LauncherAppState(); }
    IconCache getIconCache() { return new IconCache(); }
    static InvariantDeviceProfile profile = new InvariantDeviceProfile(0,4,4);
    static InvariantDeviceProfile getIDP(android.content.Context c) { return profile; }
}""",
    "com/android/launcher3/AppInfo.java": """package com.android.launcher3;
import android.content.Intent;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
final class AppInfo {
    String title; byte[] iconBitmap;
    AppInfo(LauncherActivityInfo info, UserHandle user, boolean quiet){}
    static Intent makeLaunchIntent(LauncherActivityInfo info){return Intent.fromComponent(info.getComponentName());}
}
""",
    "com/android/launcher3/IconCache.java": """package com.android.launcher3;
final class IconCache {
    void getTitleAndIcon(AppInfo app,android.content.pm.LauncherActivityInfo info,boolean low){
        app.title=info.getComponentName().getPackageName();app.iconBitmap=new byte[]{1,2,3};
    }
}
""",
    "com/android/launcher3/InvariantDeviceProfile.java": """package com.android.launcher3;
class InvariantDeviceProfile {
    final int desktopGridId, numColumns, numRows; int numHotseatIcons = 5;
    InvariantDeviceProfile(int id,int rows,int columns){desktopGridId=id;numRows=rows;numColumns=columns;}
    int getAllAppsButtonRank() { return 1; }
}""",
    "com/android/launcher3/Utilities.java": """package com.android.launcher3;
class Utilities implements android.content.SharedPreferences {
    static byte[] flattenBitmap(byte[] icon){return icon;}
    static final java.util.Map<String,Object> legacy = new java.util.HashMap<>();
    static Utilities getPrefs(android.content.Context c) { return new Utilities(); }
    public boolean contains(String key) { return legacy.containsKey(key); }
    public int getInt(String key, int fallback) { return (int) legacy.getOrDefault(key, fallback); }
    public boolean getBoolean(String key, boolean fallback) { return (boolean) legacy.getOrDefault(key, fallback); }
    public Editor edit() {
        return new Editor() {
            final java.util.Set<String> keys = new java.util.HashSet<>();
            public Editor putInt(String key,int value) { legacy.put(key,value); return this; }
            public Editor remove(String k) { keys.add(k); return this; }
            public void apply() { for (String k : keys) legacy.remove(k); }
        };
    }
}""",
    "org/mimikko/launcher/companion/HomePages.java": """package org.mimikko.launcher.companion;
public final class HomePages { public static final long COMPANION=0; }""",
}


def sources():
    files = dict(PEERS)
    files["bridge.py"] = FIXTURE_FILES["bridge.py"].replace(
        "isolation_level=None", "isolation_level=None, timeout=0.1")
    cursor = FIXTURE_FILES["src/android/database/Cursor.java"]
    files["android/database/Cursor.java"] = cursor.replace("    long getLong", """    boolean moveToFirst();
    boolean isNull(int column);
    String getString(int column);
    long getLong""")
    files["android/database/sqlite/SQLiteException.java"] = FIXTURE_FILES[
        "src/android/database/sqlite/SQLiteException.java"].replace(
            "    private static final", "    public SQLiteException() {}\n"
            "    public SQLiteException(String message) { super(message); }\n"
            "    private static final")
    shim = FIXTURE_FILES["src/android/database/sqlite/SQLiteDatabase.java"]
    shim = shim.replace("private boolean success;", "private boolean success, active;")
    shim = shim.replace('sql("exec", "BEGIN IMMEDIATE", new String[0]);',
                        'sql("exec", "BEGIN IMMEDIATE", new String[0]); active = true;')
    shim = shim.replace('success ? "COMMIT" : "ROLLBACK", new String[0]); }',
                        'success ? "COMMIT" : "ROLLBACK", new String[0]); active = false; }')
    shim = shim.replace("    public Cursor rawQuery", """    public boolean inTransaction() { return active; }
    public void beginTransactionNonExclusive() { beginTransaction(); }
    public void execSQL(String query) { sql("exec", query, new String[0]); }
    public void execSQL(String query, Object[] args) {
        sql("exec", query, java.util.Arrays.stream(args).map(Object::toString).toArray(String[]::new));
    }
    public long insertOrThrow(String table, String ignored, android.content.ContentValues values) {
        sql("exec", "INSERT INTO " + table + "(" + String.join(",",values.keySet()) + ") VALUES ("
                + String.join(",", java.util.Collections.nCopies(values.size(), "?")) + ")",
                values.values().stream().map(Object::toString).toArray(String[]::new));
        return 1;
    }
    public int update(String table, android.content.ContentValues values, String where, String[] args) {
        String set = values.keySet().stream().map(k -> k + "=?")
                .collect(java.util.stream.Collectors.joining(","));
        String[] bind = java.util.stream.Stream.concat(values.values().stream().map(Object::toString),
                java.util.Arrays.stream(args)).toArray(String[]::new);
        return Integer.parseInt(sql("exec", "UPDATE " + table + " SET " + set + " WHERE " + where, bind));
    }
    public Cursor rawQuery""")
    shim = shim.replace("            public long getLong", """            public boolean moveToFirst() { position = 0; return values.length != 0; }
            public String getString(int c) { return values[position].split(",")[c]; }
            public boolean isNull(int c) { return "None".equals(getString(c)); }
            public long getLong""")
    files["android/database/sqlite/SQLiteDatabase.java"] = shim
    package = "com/android/launcher3/"
    settings = FIXTURE_FILES[PACKAGE + "LauncherSettings.java"].replace(
        'SCREEN = "screen",', 'SCREEN = "screen", CELLX = "cellX", CELLY = "cellY", MODIFIED = "modified",')
    settings = settings.replace("CONTAINER_DESKTOP = -100,", "CONTAINER_DESKTOP=-100, CONTAINER_HOTSEAT=-101, ITEM_TYPE_APPLICATION=0,")
    files[package + "LauncherSettings.java"] = settings
    files[package + "R.java"] = """package com.android.launcher3;
final class R { static final class string { static final int home_menu_old=1, home_menu_new=2; } }"""
    for name in ("DesktopGridStore.java", "DesktopGridPlan.java", "ClassicGridProfile.java", "HomeMenuPreferences.java", "HomeMenuVersion.java", "DesktopStore.java", "DesktopIconSizing.java", "DesktopIconPreferences.java", "WallpaperImageFormat.java", "DesktopSnapshot.java", "DesktopLayout.java", "WorkspaceGrid.java",
                 "CompanionBackupTopology.java", "CompanionTopologyActivation.java",
                 "CompanionPageTopology.java", "CompanionPageTopologyStore.java"):
        files[package + name] = (APP / name).read_text()
    files[package + "CompanionTopologyActivation.java"] = files[
        package + "CompanionTopologyActivation.java"].replace("ENABLED = false",
        'ENABLED = Boolean.getBoolean("test.grid.typed")')
    workspace = (APP / "WorkspaceStore.java").read_text()
    read = workspace.index("    List<Item> readItems()")
    body = workspace[read:workspace.index("\n    }", read) + len("\n    }")]
    files[package + "WorkspaceStore.java"] = """package com.android.launcher3;
import static com.android.launcher3.LauncherSettings.Favorites.*;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import java.util.ArrayList;
import java.util.List;
import com.android.launcher3.WorkspaceGrid.Item;
final class WorkspaceStore {
    private final SQLiteDatabase db;
    boolean isEmpty(){return android.database.DatabaseUtils.longForQuery(db,"SELECT count(*) FROM workspaceScreens",null)==0
            && android.database.DatabaseUtils.longForQuery(db,"SELECT count(*) FROM favorites",null)==0;}
    WorkspaceStore(android.content.Context c, LauncherProvider.DatabaseHelper helper) {
        db = helper.getWritableDatabase();
    }
""" + body + "\n}\n"
    files[package + "DesktopBackupTopologyProbe.java"] = (
        ROOT / "tests/analysis/DesktopBackupTopologyProbe.java.in").read_text()
    return files


def initialize(db, role=None):
    db.executescript("""
        CREATE TABLE workspaceScreens(_id INTEGER PRIMARY KEY, screenRank INTEGER NOT NULL);
        CREATE TABLE favorites(_id INTEGER PRIMARY KEY, itemType INTEGER, container INTEGER,
             screen INTEGER, cellX INTEGER, cellY INTEGER, spanX INTEGER, spanY INTEGER,
             profileId INTEGER, intent TEXT, appWidgetId INTEGER, modified INTEGER,
             title TEXT, iconPackage TEXT, iconResource TEXT, icon BLOB,
             restored INTEGER NOT NULL DEFAULT 0, rank INTEGER NOT NULL DEFAULT 0,
             options INTEGER NOT NULL DEFAULT 0, appWidgetProvider TEXT);
        CREATE TABLE desktop_v1(id INTEGER PRIMARY KEY, flags INTEGER NOT NULL);
        INSERT INTO desktop_v1 VALUES (1,37);
        INSERT INTO workspaceScreens VALUES (0,0),(8,1),(13,2);
        INSERT INTO favorites(_id,itemType,container,screen,cellX,cellY,spanX,spanY,profileId,intent,appWidgetId,modified) VALUES
          (1,0,-100,8,0,0,1,1,7,'alpha/Main',-1,0),
          (2,0,-100,13,2,1,1,1,7,'beta/Main',-1,0),
          (3,0,-101,2,2,0,1,1,7,'dock/Main',-1,0),
          (20,4,-100,13,0,0,2,1,7,NULL,703,0),
          (21,1,-100,8,3,3,1,1,7,'shortcut/Main',-1,0);
    """)
    if role == "legacy":
        db.executescript("""
            UPDATE workspaceScreens SET _id=1000 WHERE _id=8;
            UPDATE favorites SET screen=1000 WHERE screen=8;
        """)
    elif role is not None:
        add_role(db, role)


def add_role(db, role):
    db.executescript("""
        UPDATE workspaceScreens SET screenRank=screenRank+1;
        INSERT INTO workspaceScreens VALUES (1000,0);
        CREATE TABLE desktop_companion_topology_v1(id INTEGER PRIMARY KEY, revision INTEGER, present INTEGER, defaultHome INTEGER);
        INSERT INTO desktop_companion_topology_v1 VALUES (1,1,1,1000);
        INSERT INTO favorites(_id,itemType,container,screen,cellX,cellY,spanX,spanY,profileId,intent,appWidgetId,modified) VALUES
          (30,0,-100,1000,0,0,1,1,7,'alpha/Main',-1,0),
          (31,4,-100,1000,1,0,7,2,7,NULL,704,0),
          (32,0,-100,1000,0,3,1,1,7,'not-an-ordinary-component',-1,0);
    """)
    if role == "parked":
        db.execute("UPDATE desktop_companion_topology_v1 SET revision=2,present=0,defaultHome=0")


class DesktopBackupTopologyTest(unittest.TestCase):
    def test_dormant_sqlite_home_compatibility(self):
        java = shutil.which("java")
        if java is None and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Desktop backup topology host probe NOT_RUN: JDK required")
        self.assertIsNotNone(java)
        with tempfile.TemporaryDirectory(prefix="desktop-topology-backup-") as tmp:
            work = Path(tmp)
            for name, source in sources().items():
                path = work / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(source)
            compile_result = subprocess.run(
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                 "-Xlint:all,-options", "-Werror", "-d", "classes",
                 *(str(src) for src in sorted(work.rglob("*.java")))],
                cwd=work, capture_output=True, text=True, timeout=30)
            self.assertEqual(compile_result.returncode, 0, compile_result.stderr)

            def case(name, path, new_page=None, typed=False):
                # The joined candidate runs the adapter against the real typed SQLite marker.
                props = ["-Dtest.real.companion.adapter=true"]
                if typed:
                    props.append("-Dtest.grid.typed=true")
                if new_page is not None:
                    props.append(f"-Dtest.new.page={new_page}")
                run = subprocess.run(
                    [java, "-cp", "classes", f"-Dtest.sqlite.python={sys.executable}",
                     f"-Dtest.sqlite.path={path}", "-Dtest.sqlite.bridge=bridge.py", *props,
                     "com.android.launcher3.DesktopBackupTopologyProbe", name],
                    cwd=work, capture_output=True, text=True, timeout=15)
                self.assertEqual(run.returncode, 0, f"{name}: {run.stdout}\n{run.stderr}")
                self.assertIn(name + " PASS", run.stdout)

            def opened(name, role=None):
                p = work / (name + ".sqlite")
                with sqlite3.connect(p) as db:
                    initialize(db, role)
                return p

            def rows(path):
                with sqlite3.connect(path) as db:
                    return (db.execute("SELECT * FROM workspaceScreens ORDER BY _id").fetchall(),
                            db.execute("SELECT * FROM favorites ORDER BY _id").fetchall(),
                            db.execute("SELECT * FROM desktop_v1 ORDER BY id").fetchall())

            case("repeat-save", opened("repeat-save"))
            case("repeat-old-preview", opened("repeat-old-preview"))
            repeat_roundtrip = opened("repeat-roundtrip")
            case("repeat-roundtrip", repeat_roundtrip)
            case("repeat-cold", repeat_roundtrip)
            for repeated in ("repeat-custom","repeat-ambiguous","repeat-fewer","repeat-extra",
                             "repeat-stale-metadata","repeat-stale-id","repeat-rollback","repeat-readback",
                             "repeat-grid"):
                case(repeated, opened(repeated))
            case("repeat-typed", opened("repeat-typed", "parked"))
            grid_settings = opened("grid-settings")
            grid_both = opened("grid-both")
            case("grid-settings", grid_settings)
            case("grid-both", grid_both)
            case("grid-cold-settings", grid_settings)
            case("grid-cold-both", grid_both)
            for fixed in (False, True):
                name = "grid-claim-fixed" if fixed else "grid-claim-priority"
                claim = opened(name)
                case(name, claim)
                case("grid-claim-cold", claim)
                with sqlite3.connect(claim) as db:
                    placed = db.execute("SELECT _id,screen,cellX,cellY FROM favorites WHERE _id IN(1,2,21) ORDER BY _id").fetchall()
                    self.assertEqual(placed, ([(1,8,3,0),(2,8,2,1),(21,8,2,0)] if fixed else
                                              [(1,8,0,0),(2,13,2,1),(21,8,1,0)]))
                    if fixed:
                        self.assertEqual(db.execute("SELECT screen,cellX,cellY,spanX,spanY,appWidgetId FROM favorites WHERE _id=20").fetchone(),(8,0,0,2,2,703))
                        self.assertEqual(db.execute("SELECT screen,cellX,cellY FROM favorites WHERE _id=25").fetchone(),(13,2,1))
            for extra in ("multi", "dock", "append"):
                name = "grid-claim-" + extra
                claim = opened(name)
                case(name, claim)
                case("grid-claim-cold", claim)
                with sqlite3.connect(claim) as db:
                    placed = db.execute("SELECT _id,screen,cellX,cellY FROM favorites WHERE _id IN(1,2) ORDER BY _id").fetchall()
                    self.assertEqual(placed, [(1,8,0,0),(2,8,1,0)] if extra == "multi" else [(1,8,0,0),(2,13,2,1)])
                    if extra == "multi":
                        self.assertEqual(db.execute("SELECT screen,cellX,cellY FROM favorites WHERE _id=21").fetchone(),(8,2,0))
                    elif extra == "dock":
                        self.assertEqual(db.execute("SELECT container,screen FROM favorites WHERE _id IN(1,3) ORDER BY _id").fetchall(),[(-100,8),(-101,2)])
                    else:
                        self.assertEqual(db.execute("SELECT _id,screenRank FROM workspaceScreens ORDER BY screenRank").fetchall(),[(0,0),(8,1),(13,2),(14,3)])
                        self.assertGreater(db.execute("SELECT count(*) FROM favorites WHERE screen=14").fetchone()[0],0)
            case("grid-shrink-append", opened("grid-shrink-append"))
            case("grid-shrink-rollback-append", opened("grid-shrink-rollback-append"))
            case("grid-stale-layout", opened("grid-stale-layout"))
            case("grid-stale-widget-identity", opened("grid-stale-widget-identity"))
            case("grid-readback", opened("grid-readback"))
            case("grid-stale-profile", opened("grid-stale-profile"))
            case("grid-blocked-widget", opened("grid-blocked-widget"))
            case("grid-rollback", opened("grid-rollback"))
            grid_typed = opened("grid-typed", "parked")
            with sqlite3.connect(grid_typed) as db:
                db.execute("UPDATE favorites SET spanX=2 WHERE _id=31")
            case("grid-typed", grid_typed, typed=True)
            with sqlite3.connect(grid_typed) as db:
                self.assertEqual(db.execute("SELECT revision,present,defaultHome FROM desktop_companion_topology_v1").fetchall(), [(3,0,0)])
                self.assertEqual(db.execute("SELECT screen,cellX,cellY,appWidgetId FROM favorites WHERE _id=31").fetchone(), (1000,1,0,704))
            grid_present = opened("grid-typed-present", "present")
            with sqlite3.connect(grid_present) as db:
                db.execute("UPDATE favorites SET spanX=2 WHERE _id=31")
            case("grid-typed-present", grid_present, typed=True)
            with sqlite3.connect(grid_present) as db:
                self.assertEqual(db.execute("SELECT revision,present,defaultHome FROM desktop_companion_topology_v1").fetchall(), [(2,1,1000)])
            case("grid-legacy-1000", opened("grid-legacy", "legacy"))
            src, target = opened("visual-src"), opened("visual-target", "parked")
            before = rows(target)
            for path, profile in ((src, 1), (target, 6)):  # 4x4 to a retained 6x5
                with sqlite3.connect(path) as db:
                    db.execute("CREATE TABLE desktop_grid_v1(id,profile)")
                    db.execute("INSERT INTO desktop_grid_v1 VALUES(1,?)", (profile,))
            case("visual-capture", src)
            case("menu-absent", opened("menu-absent"))
            case("menu-malformed", opened("menu-malformed"))
            menu_source = opened("menu-source")
            menu_target = opened("menu-target", "parked")
            menu_failed = opened("menu-failed", "parked")
            before_menu = rows(menu_target)
            case("menu-capture", menu_source)
            case("menu-restore", menu_target)
            case("menu-cold", menu_target)
            self.assertEqual(rows(menu_target)[:2], before_menu[:2])
            with sqlite3.connect(menu_failed) as db:
                db.executescript("""
                    CREATE TABLE desktop_options_v1(field INTEGER PRIMARY KEY, value INTEGER NOT NULL);
                    CREATE TRIGGER fail_menu BEFORE INSERT ON desktop_options_v1
                        WHEN NEW.field=512 BEGIN SELECT RAISE(ABORT,'last menu option'); END;
                """)
            before_menu_failure = rows(menu_failed)
            case("menu-rollback", menu_failed)
            self.assertEqual(rows(menu_failed), before_menu_failure)
            with sqlite3.connect(menu_failed) as db:
                self.assertEqual(db.execute("SELECT * FROM desktop_options_v1").fetchall(), [])
            lab_source = opened("lab-source")
            lab_target = opened("lab-target", "parked")
            lab_failed = opened("lab-failed", "parked")
            before_lab = rows(lab_target)
            case("lab-capture", lab_source)
            case("lab-restore", lab_target)
            case("lab-cold", lab_target)
            self.assertEqual(rows(lab_target)[:2], before_lab[:2])
            with sqlite3.connect(lab_failed) as db:
                db.executescript("""
                    CREATE TABLE desktop_options_v1(field INTEGER PRIMARY KEY, value INTEGER NOT NULL);
                    CREATE TRIGGER fail_lab BEFORE INSERT ON desktop_options_v1
                        WHEN NEW.field=64 BEGIN SELECT RAISE(ABORT,'second Lab option'); END;
                """)
            before_lab_failure = rows(lab_failed)
            case("lab-rollback", lab_failed)
            self.assertEqual(rows(lab_failed), before_lab_failure)
            with sqlite3.connect(lab_failed) as db:
                self.assertEqual(db.execute("SELECT * FROM desktop_options_v1").fetchall(), [])
            case("visual-restore", target)
            case("visual-cold", target)
            after = rows(target)
            self.assertEqual(before[:2], after[:2])  # no pin, rank, widget or role writes
            with sqlite3.connect(target) as db:
                self.assertEqual(db.execute("SELECT * FROM desktop_grid_v1").fetchall(), [(1, 6)])
                db.executescript("""
                    CREATE TRIGGER no_opt BEFORE INSERT ON desktop_options_v1 BEGIN SELECT RAISE(ABORT,'noop'); END;
                    CREATE TRIGGER no_flags BEFORE INSERT ON desktop_v1 BEGIN SELECT RAISE(ABORT,'noop'); END;
                """)
            case("visual-noop", target)
            failed = opened("visual-failure")
            before = rows(failed)
            with sqlite3.connect(failed) as db:
                db.executescript("""
                    CREATE TABLE desktop_options_v1(field INTEGER PRIMARY KEY,value INTEGER NOT NULL);
                    CREATE TRIGGER deny_column BEFORE INSERT ON desktop_options_v1 WHEN new.field=4
                    BEGIN SELECT RAISE(ABORT,'failed placement option'); END;
                """)
            case("visual-rollback", failed)
            self.assertEqual(rows(failed), before)
            with sqlite3.connect(failed) as db:
                self.assertEqual(db.execute("SELECT * FROM desktop_options_v1").fetchall(), [])
            case("visual-absent", opened("visual-absent"))

            journey = opened("journey")
            case("legacy-capture", journey)
            with sqlite3.connect(journey) as db:
                add_role(db, "present")
            self.assertEqual(rows(journey)[0], [(0, 1), (8, 2), (13, 3), (1000, 0)])
            case("typed-capture", journey)
            with sqlite3.connect(journey) as db:
                db.executescript("""
                    UPDATE desktop_companion_topology_v1 SET revision=2,present=0,defaultHome=0;
                    UPDATE favorites SET screen=13,cellX=3,cellY=3 WHERE _id=1;
                    UPDATE favorites SET screen=8,cellX=2,cellY=1 WHERE _id=2;
                """)
            before = rows(journey)
            case("cold-restore-v1", journey)
            after = rows(journey)
            self.assertEqual(after[0], before[0])
            self.assertEqual(after[1][3:], before[1][3:])
            self.assertEqual(after[2], before[2])
            self.assertEqual([(r[0], r[3], r[4], r[5]) for r in after[1][:3]],
                             [(1, 8, 0, 0), (2, 13, 2, 1), (3, 2, 2, 0)])
            with sqlite3.connect(journey) as db:
                db.executescript("""
                    UPDATE desktop_companion_topology_v1 SET revision=3,present=1;
                    UPDATE workspaceScreens SET screenRank=4 WHERE _id=1000;
                    UPDATE favorites SET screen=13,cellX=3,cellY=3 WHERE _id=1;
                """)
            before = rows(journey)
            case("cold-restore-v2", journey)
            after = rows(journey)
            self.assertEqual(after[0], before[0])
            self.assertEqual(after[1][3:], before[1][3:])
            self.assertEqual(after[2], before[2])
            case("typed-capture", journey)

            legacy = opened("numeric-role-without-marker", "legacy")
            before = rows(legacy)
            case("legacy-numeric-1000", legacy)
            self.assertEqual(rows(legacy)[1][3:], before[1][3:])
            case("legacy-missing-fallback", legacy)

            parked = opened("widget-reminder", "parked")
            with sqlite3.connect(parked) as db:
                db.execute("DELETE FROM favorites WHERE _id=20")
            case("parked-widget-not-exported", parked)

            same_snapshot = opened("same-snapshot", "present")
            before = rows(same_snapshot)
            case("same-snapshot", same_snapshot)
            case("invalid-projection", same_snapshot)
            self.assertEqual(rows(same_snapshot), before)

            missing = opened("missing", "parked")
            before = rows(missing)
            case("typed-missing", missing)
            self.assertEqual(rows(missing), before)

            stale = opened("stale", "parked")
            before = rows(stale)
            case("typed-stale", stale)
            self.assertEqual(rows(stale), before)

            rollback = opened("rollback", "parked")
            with sqlite3.connect(rollback) as db:
                db.executescript("""
                    UPDATE favorites SET screen=13,cellX=3,cellY=3 WHERE _id=1;
                    CREATE TRIGGER deny_second BEFORE UPDATE ON favorites WHEN old._id=2
                    BEGIN SELECT RAISE(ABORT, 'ordinary restore fixture'); END;
                """)
            before = rows(rollback)
            case("typed-rollback", rollback)
            self.assertEqual(rows(rollback), before)

            malformed = opened("malformed", "parked")
            with sqlite3.connect(malformed) as db:
                db.execute("DELETE FROM desktop_companion_topology_v1")
            before = rows(malformed)
            case("malformed-vs-settings", malformed)
            self.assertEqual(rows(malformed)[0:2], before[0:2])
            self.assertEqual(rows(malformed)[2], [(1, 204)])

            overflow = opened("overflow", "parked")
            with sqlite3.connect(overflow) as db:
                db.executescript("""
                    UPDATE favorites SET itemType=1 WHERE _id IN (1,2,21);
                    DELETE FROM favorites WHERE _id IN (1,2,20,21);
                    INSERT INTO favorites(_id,itemType,container,screen,cellX,cellY,spanX,spanY,profileId,intent,appWidgetId,modified) VALUES
                      (40,4,-100,8,0,0,4,4,7,NULL,707,0),
                      (41,4,-100,13,0,0,4,4,7,NULL,708,0);
                """)
            before = rows(overflow)
            case("typed-refuse-role-allocator", overflow, 1000)
            self.assertEqual(rows(overflow), before)
            case("typed-ordinary-allocator", overflow, 1001)
            after = rows(overflow)
            self.assertEqual(after[0], before[0] + [(1001, 4)])
            self.assertEqual(after[1][0][3], 1001)
            self.assertEqual(after[1][1:], before[1][1:])


if __name__ == "__main__":
    unittest.main()
