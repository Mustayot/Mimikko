"""Exercise the real first-use workspace/store against disposable file SQLite."""

import os
from pathlib import Path
import shutil
import sqlite3
import subprocess
import sys
import tempfile
import unittest

from test_workspace_page_removal_store import FIXTURE_FILES as SQLITE_FIXTURE


ROOT = Path(__file__).resolve().parents[2]
PACKAGE = "src/com/android/launcher3/"
APP = ROOT / "app/src/main/java/com/android/launcher3"
APP_FILES = ("ClassicGridProfile", "ClassicPresets", "DesktopGridPlan", "DesktopGridStore",
             "StarterLayout", "WorkspaceGrid", "WorkspaceStore", "CompanionPageTopology",
             "CompanionPageTopologyStore")


def bridge_files():
    db = "src/android/database/sqlite/SQLiteDatabase.java"
    cursor = "src/android/database/Cursor.java"
    files = {path: SQLITE_FIXTURE[path] for path in (
        db, cursor, "src/android/database/sqlite/SQLiteException.java", "bridge.py")}
    files[cursor] = files[cursor].replace(
        "    long getLong", "    boolean isNull(int column);\n    String getString(int column);\n    long getLong")
    files["src/android/database/sqlite/SQLiteException.java"] = files[
        "src/android/database/sqlite/SQLiteException.java"].replace(
        "    private static final", "    public SQLiteException() {}\n"
        "    public SQLiteException(String message) { super(message); }\n    private static final")
    files[db] = files[db].replace(
        "            public void close() {}", '            public boolean isNull(int col) {\n'
        '                return "None".equals(values[position].split(",")[col]);\n'
        "            }\n            public void close() {}")
    files[db] = files[db].replace("            public long getLong",
        '            public String getString(int col) { return values[position].split(",")[col]; }\n'
        '            public long getLong')
    files[db] = files[db].replace("private boolean success;", "private boolean success, active;")
    files[db] = files[db].replace('sql("exec", "BEGIN IMMEDIATE", new String[0]);',
                                  'sql("exec", "BEGIN IMMEDIATE", new String[0]); active = true;')
    files[db] = files[db].replace('success ? "COMMIT" : "ROLLBACK", new String[0]); }',
                                  'success ? "COMMIT" : "ROLLBACK", new String[0]); active = false; }')
    files[db] = files[db].replace("    public Cursor rawQuery",
                                  "    public boolean inTransaction() { return active; }\n    public Cursor rawQuery")
    files[db] = files[db].replace("    public int delete", r'''    public Cursor query(String table, String[] columns, String where, String[] args,
                        String group, String having, String order) {
        return rawQuery("SELECT " + String.join(",", columns) + " FROM " + table
                + (order == null ? "" : " ORDER BY " + order), args);
    }
    public void execSQL(String query, Object[] args) {
        sql("exec", query, java.util.Arrays.stream(args).map(Object::toString).toArray(String[]::new));
    }
    public void execSQL(String query) { sql("exec", query, new String[0]); }
    public long insertOrThrow(String table, String empty, android.content.ContentValues values) {
        String columns = String.join(",", values.entries.keySet());
        String marks = String.join(",", java.util.Collections.nCopies(values.entries.size(), "?"));
        return Long.parseLong(sql("exec", "INSERT INTO " + table + " (" + columns + ") VALUES ("
                + marks + ")", values.entries.values().toArray(new String[0])));
    }
    public int update(String table, android.content.ContentValues values, String where, String[] args) {
        String updates = values.entries.keySet().stream().map(n -> n + "=?")
                .collect(java.util.stream.Collectors.joining(","));
        java.util.List<String> packed = new java.util.ArrayList<>(values.entries.values());
        packed.addAll(java.util.Arrays.asList(args));
        return Integer.parseInt(sql("exec", "UPDATE " + table + " SET " + updates + " WHERE " + where,
                packed.toArray(new String[0])));
    }
    public int delete''')
    files.update({
        "src/android/content/ContentValues.java": r'''package android.content;
public final class ContentValues {
    public final java.util.Map<String,String> entries = new java.util.LinkedHashMap<>();
    public void put(String key, long v) { put(key, Long.toString(v)); }
    public void put(String key, String v) { entries.put(key, v); }
}''',
        "src/android/content/ComponentName.java": r'''package android.content;
public final class ComponentName {
    public final String flat;
    private ComponentName(String f) { flat=f; }
    public static ComponentName unflattenFromString(String f) { return new ComponentName(f); }
}''',
        "src/android/content/ContentProviderClient.java": r'''package android.content;
public final class ContentProviderClient implements AutoCloseable {
    public Object getLocalContentProvider() { return com.android.launcher3.LauncherProvider.provider; }
    public void close() {}
}''',
        "src/android/content/Context.java": r'''package android.content;
public final class Context {
    public Resolver getContentResolver() { return new Resolver(); }
    public Resources getResources() { return new Resources(); }
    public static final class Resolver {
        public ContentProviderClient acquireContentProviderClient(String authority) {
            return new ContentProviderClient();
        }
    }
    public static final class Resources {
        public String[] getStringArray(int id) {
            return new String[]{"F0","F1","F2","F3","F4","F5","F6","F7","System apps"};
        }
    }
}''',
        "src/android/database/DatabaseUtils.java": r'''package android.database;
public final class DatabaseUtils {
    public static long queryNumEntries(android.database.sqlite.SQLiteDatabase db, String table) {
        try (Cursor rows = db.rawQuery("SELECT COUNT(*) FROM " + table, null)) {
            return rows.moveToNext() ? rows.getLong(0) : -1;
        }
    }
}''',
        "src/org/mimikko/launcher/companion/HomePages.java": r'''package org.mimikko.launcher.companion;
public final class HomePages { public static final long COMPANION=0; }''',
        PACKAGE + "LauncherSettings.java": r'''package com.android.launcher3;
public final class LauncherSettings {
    public static final class Favorites {
        public static final String TABLE_NAME="favorites", _ID="_id", CONTAINER="container",
            SCREEN="screen", CELLX="cellX", CELLY="cellY", SPANX="spanX", SPANY="spanY", RANK="rank",
            ITEM_TYPE="itemType", PROFILE_ID="profileId", INTENT="intent", TITLE="title",
            MODIFIED="modified";
        public static final int CONTAINER_DESKTOP=-100, CONTAINER_HOTSEAT=-101,
            ITEM_TYPE_APPLICATION=0, ITEM_TYPE_FOLDER=2;
    }
    public static final class WorkspaceScreens {
        public static final String TABLE_NAME="workspaceScreens", _ID="_id", SCREEN_RANK="screenRank";
    }
}''',
        PACKAGE + "LauncherProvider.java": r'''package com.android.launcher3;
import android.database.sqlite.SQLiteDatabase;
public final class LauncherProvider {
    public static LauncherProvider provider;
    public static final String AUTHORITY="fixture", EMPTY_DATABASE_CREATED="created";
    final DatabaseHelper mOpenHelper = new DatabaseHelper();
    void createDbIfNotExists() {}
    static final class DatabaseHelper {
        final SQLiteDatabase db = new SQLiteDatabase();
        long screen=80, item=800;
        long getDefaultUserSerial() { return 19; }
        SQLiteDatabase getWritableDatabase() { return db; }
        long generateNewScreenId() { return ++screen; }
        long generateNewItemId() { return ++item; }
    }
}''',
    })
    return files


class FirstUseDesktopStoreControls(unittest.TestCase):
    def test_real_prepare_and_selection_across_cold_connections(self):
        java = shutil.which("java")
        if java is None and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("First-use workspace/store host probe NOT_RUN: install a JDK 17+")
        self.assertIsNotNone(java)
        with tempfile.TemporaryDirectory(prefix="first-use-workspace-") as tmp:
            work = Path(tmp)
            files = bridge_files()
            for name in APP_FILES:
                files[PACKAGE + name + ".java"] = (APP / (name + ".java")).read_text(encoding="utf-8")
            files[PACKAGE + "FirstUseDesktopStoreProbe.java"] = (
                ROOT / "tests/analysis/FirstUseDesktopStoreProbe.java.in").read_text(encoding="utf-8")
            for name, content in files.items():
                path = work / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(content, encoding="utf-8")
            (work / "classes").mkdir()
            compiled = subprocess.run(
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                 "-Xlint:-options", "-d", "classes",
                 *map(str, sorted((work / "src").rglob("*.java")))],
                cwd=work, capture_output=True, text=True, timeout=30)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            for scenario in ("recovery", "full", "zero", "rollback", "nonclassic", "partner",
                             "populated", "explicit", "defer", "overlap"):
                with self.subTest(scenario=scenario):
                    self.run_scenario(work, java, scenario)

            for scenario in ("parked-incompatible", "overflow", "visible", "no-expansion", "rollback",
                             "untyped-1000", "gate-off", "unchanged", "stale", "max-generation"):
                with self.subTest(grid=scenario):
                    self.exercise_typed_grid(work, java, scenario)

    def exercise_typed_grid(self, work, java, scenario):
        path = work / ("grid-" + scenario + ".sqlite3")
        initial_order = [(0, 0), (5, 1), (1000, 2)]
        if scenario == "visible":
            initial_order = [(1000, 0), (0, 1), (5, 2)]
        with sqlite3.connect(path) as db:
            db.executescript("""
                CREATE TABLE favorites (_id INTEGER PRIMARY KEY, profileId INTEGER, container INTEGER,
                    screen INTEGER, cellX INTEGER, cellY INTEGER, spanX INTEGER, spanY INTEGER,
                    rank INTEGER, itemType INTEGER, intent TEXT, title TEXT, modified INTEGER);
                CREATE TABLE workspaceScreens (_id INTEGER PRIMARY KEY, screenRank INTEGER NOT NULL);
                CREATE TABLE desktop_grid_v1 (id INTEGER PRIMARY KEY, profile INTEGER);
                INSERT INTO desktop_grid_v1 VALUES (1,2);
            """)
            if scenario != "untyped-1000":
                db.execute("CREATE TABLE desktop_companion_topology_v1 (id INTEGER PRIMARY KEY,"
                           "revision INTEGER NOT NULL, present INTEGER NOT NULL, defaultHome INTEGER NOT NULL)")
                db.execute("INSERT INTO desktop_companion_topology_v1 VALUES (1,?,?,?)",
                           (2**63-1 if scenario == "max-generation" else 7,
                            1 if scenario == "visible" else 0, 1000 if scenario == "visible" else 0))
            if scenario == "rollback":
                db.execute("CREATE TRIGGER deny_profile BEFORE INSERT ON desktop_grid_v1 "
                           "BEGIN SELECT RAISE(ABORT, 'after geometry and topology write'); END")
            db.executemany("INSERT INTO workspaceScreens VALUES (?,?)", initial_order)
            n = 0 if scenario == "no-expansion" else 16
            ordinary = [(i+10, 19, -100, 5, i % 4, i // 4, 1, 1, 0, 0, None, None, 44)
                        for i in range(n)]
            overflow = (70, 88, -100, 5, 0, 4, 1, 1, 0, 0, None, None, 44)
            role = (71, 88, -100, 1000, 2, 4 if scenario == "parked-incompatible" else 1,
                    2, 1, 0, 4, None, None, 44)
            dock = (72, 19, -101, 0, 0, 0, 1, 1, 0, 0, None, None, 44)
            child = (73, 88, 74, 0, 0, 0, 1, 1, 0, 0, None, None, 44)
            folder = (74, 19, -100, 0, 1, 2, 1, 1, 0, 2, None, "Fixture", 44)
            db.executemany("INSERT INTO favorites VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)",
                           ordinary + [overflow, role, dock, child, folder])
        args = [java, "-cp", str(work / "classes"), "-Dtest.sqlite.python=" + sys.executable,
                "-Dtest.sqlite.path=" + str(path), "-Dtest.sqlite.bridge=" + str(work / "bridge.py"),
                "com.android.launcher3.FirstUseDesktopStoreProbe", scenario]
        self.run_probe(args, "grid")
        with sqlite3.connect(path) as db:
            changed = scenario not in ("stale", "unchanged", "parked-incompatible",
                                       "rollback", "max-generation")
            self.assertEqual(db.execute("SELECT profile FROM desktop_grid_v1").fetchone(), (1 if changed else 2,))
            if not changed or scenario == "no-expansion":
                target = 5
            else:
                target = 1000 if scenario in ("untyped-1000", "gate-off") else 1001
            self.assertEqual(db.execute("SELECT screen,cellX,cellY FROM favorites WHERE _id=70").fetchone(),
                             (target, 0, 0 if changed else 4))
            stable = db.execute("SELECT * FROM favorites WHERE _id<>70 ORDER BY _id").fetchall()
            self.assertEqual(stable, ordinary + [role, dock, child, folder])
            pages = db.execute("SELECT _id,screenRank FROM workspaceScreens ORDER BY screenRank").fetchall()
            self.assertEqual(pages, initial_order + ([(1001, 3)] if target == 1001 else []))
            if scenario != "untyped-1000":
                self.assertEqual(db.execute("SELECT revision,present,defaultHome FROM "
                                            "desktop_companion_topology_v1").fetchone(),
                                 (2**63-1 if scenario == "max-generation" else
                                  8 if changed and scenario != "gate-off" else 7,
                                  1 if scenario == "visible" else 0,
                                  1000 if scenario == "visible" else 0))
        if changed:
            self.run_probe(args, "grid-cold")

    def run_scenario(self, work, java, scenario):
        path = work / (scenario + ".sqlite3")
        with sqlite3.connect(path) as db:
            db.executescript("""
                CREATE TABLE workspaceScreens (_id INTEGER PRIMARY KEY, screenRank INTEGER NOT NULL);
                CREATE TABLE favorites (_id INTEGER PRIMARY KEY, profileId INTEGER,
                    container INTEGER, screen INTEGER, cellX INTEGER, cellY INTEGER,
                    spanX INTEGER, spanY INTEGER, rank INTEGER, itemType INTEGER,
                    intent TEXT, title TEXT, modified INTEGER);
            """)
            if scenario in ("populated", "explicit"):
                db.execute("INSERT INTO workspaceScreens VALUES (0,0),(20,1),(21,2)")
                db.execute("INSERT INTO favorites VALUES "
                           "(27,88,-100,20,1,0,2,2,0,4,NULL,NULL,NULL)")
            if scenario in ("explicit", "rollback"):
                db.execute("CREATE TABLE desktop_grid_v1 (id INTEGER PRIMARY KEY, profile INTEGER)")
            if scenario == "explicit":
                db.execute("INSERT INTO desktop_grid_v1 VALUES (1,3)")
            if scenario == "rollback":
                db.execute("CREATE TRIGGER deny_marker BEFORE INSERT ON desktop_grid_v1 "
                           "BEGIN SELECT RAISE(ABORT,'synthetic profile write failure'); END")
        args = [java, "-cp", str(work / "classes"), "-Dtest.sqlite.python=" + sys.executable,
                "-Dtest.sqlite.path=" + str(path), "-Dtest.sqlite.bridge=" + str(work / "bridge.py"),
                "com.android.launcher3.FirstUseDesktopStoreProbe", scenario]
        self.run_probe(args, "prepare")
        with sqlite3.connect(path) as db:
            pages = db.execute("SELECT _id, screenRank FROM workspaceScreens ORDER BY screenRank").fetchall()
            items = db.execute("SELECT profileId,container,screen,cellX,cellY,spanX,spanY,rank,intent,title "
                               "FROM favorites ORDER BY _id").fetchall()
            marker = db.execute("SELECT 1 FROM sqlite_master WHERE name='desktop_first_creation_v1'"
                                " AND type='table'").fetchone()
            self.assertEqual(marker, (1,) if scenario in ("rollback", "defer") else None)
            if scenario in ("full", "zero", "overlap"):
                self.assertEqual(db.execute("SELECT * FROM desktop_grid_v1").fetchall(), [(1, 2)])
            elif scenario in ("recovery", "partner"):
                self.assertIsNone(db.execute("SELECT 1 FROM sqlite_master WHERE name='desktop_grid_v1'")
                                  .fetchone())
                self.assertEqual(pages, [(0, 0), (81, 1), (82, 2)])
                self.assertEqual(len([row for row in items if row[1] == -101]), 0)
                self.assertEqual(len([row for row in items if row[1] == -100]), 9)
            if scenario == "full":
                self.assertEqual(pages, [(0, 0), (81, 1)])
                self.assertEqual(items[:4], [
                    (19, -101, rank, rank, 0, 1, 1, rank, "fixture/" + name, None)
                    for rank, name in ((0, "DIAL"), (1, "MESSAGES"), (3, "BROWSER"), (4, "CAMERA"))
                ])
                self.assertEqual([row[:8] for row in items[4:12]], [
                    (19, -100, 81, i % 4, i // 4, 1, 1, 0) for i in range(8)])
                self.assertEqual(items[12], (19, -100, 81, 0, 2, 1, 1, 0, None, "System apps"))
                self.assertEqual(items[13:], [
                    (19, 813, 0, i, 0, 1, 1, i, "fixture/" + name, None)
                    for i, name in enumerate(("EMAIL", "MUSIC", "GALLERY"))
                ])
                db.execute("UPDATE favorites SET cellY=3 WHERE _id=805")
            elif scenario == "overlap":
                self.assertEqual(pages, [(0, 0), (81, 1)])
                self.assertEqual(len(items), 7)
                shared = items[0][8]
                self.assertEqual(items[:2], [
                    (19, -101, rank, rank, 0, 1, 1, rank, shared, None) for rank in (0, 1)])
                self.assertEqual(items[2][:8], (19, -100, 81, 0, 0, 1, 1, 0))
                self.assertEqual(items[3][:9], (19, 803, 0, 0, 0, 1, 1, 0, shared))
                self.assertEqual(items[4][:8], (19, 803, 0, 1, 0, 1, 1, 1))
                self.assertNotEqual(items[4][8], shared)
                self.assertEqual(items[5], (19, -100, 81, 1, 0, 1, 1, 0, None, "System apps"))
                self.assertEqual(items[6], (19, 806, 0, 0, 0, 1, 1, 0, "fixture/RESIDUAL", None))
                db.execute("UPDATE favorites SET cellY=3 WHERE _id=803")
            elif scenario == "zero":
                self.assertEqual(pages, [(0, 0)])
                self.assertEqual(items, [])
            elif scenario in ("populated", "explicit"):
                self.assertEqual(pages, [(0, 0), (20, 1), (21, 2)])
                self.assertEqual(items, [(88, -100, 20, 1, 0, 2, 2, 0, None, None)])
            elif scenario not in ("recovery", "partner"):
                self.assertEqual((pages, items), ([], []))
                if scenario == "rollback":
                    self.assertEqual(db.execute("SELECT * FROM desktop_grid_v1").fetchall(), [])
        self.run_probe(args, "cold")
        if scenario in ("rollback", "defer"):
            if scenario == "rollback":
                with sqlite3.connect(path) as db:
                    db.execute("DROP TRIGGER deny_marker")
            self.run_probe(args, "retry")
            with sqlite3.connect(path) as db:
                self.assertEqual(db.execute("SELECT * FROM desktop_grid_v1").fetchall(), [(1, 2)])
                self.assertEqual(db.execute("SELECT COUNT(*) FROM favorites").fetchone(), (16,))
                self.assertIsNone(db.execute(
                    "SELECT 1 FROM sqlite_master WHERE name='desktop_first_creation_v1'").fetchone())
        if scenario == "overlap":
            self.run_probe(args, "stale")
            with sqlite3.connect(path) as db:
                self.assertEqual(db.execute("SELECT cellY FROM favorites WHERE _id=803").fetchone(), (3,))
                self.assertEqual(db.execute("SELECT COUNT(*), COUNT(DISTINCT _id) FROM favorites").fetchone(), (7, 7))
        if scenario == "full":
            # The workspace commit could outlive the preference clear during process death.
            self.run_probe(args, "stale")
            with sqlite3.connect(path) as db:
                self.assertEqual(db.execute("SELECT cellX,cellY FROM favorites WHERE _id=805")
                                 .fetchone(), (0, 3))
                self.assertEqual(db.execute("SELECT COUNT(*) FROM favorites").fetchone(), (16,))

    def run_probe(self, args, phase):
        result = subprocess.run([*args, phase], capture_output=True, text=True, timeout=20)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.strip(), phase + " PASS")


if __name__ == "__main__":
    unittest.main()
