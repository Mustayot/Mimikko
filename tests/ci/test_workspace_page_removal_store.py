"""Run page removal against synthetic SQLite through a small host Android bridge."""

import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
APP = "app/src/main/java/com/android/launcher3/WorkspacePageRemovalStore.java"
PROBE = "tests/analysis/WorkspacePageRemovalStoreProbe.java.in"
PACKAGE = "src/com/android/launcher3/"
FIXTURE_FILES = {
    "src/android/database/Cursor.java": r'''package android.database;
public interface Cursor extends AutoCloseable {
    boolean moveToNext();
    long getLong(int column);
    default int getInt(int column) { return (int) getLong(column); }
    void close();
}''',
    "src/android/database/sqlite/SQLiteException.java": r'''package android.database.sqlite;
public final class SQLiteException extends RuntimeException {
    private static final long serialVersionUID = 1L;
}''',
    "src/android/database/sqlite/SQLiteDatabase.java": r'''package android.database.sqlite;

import android.database.Cursor;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

public final class SQLiteDatabase {
    private final Process process;
    private final BufferedReader results;
    private final PrintWriter commands;
    private boolean success;

    public SQLiteDatabase() {
        try {
            process = new ProcessBuilder(System.getProperty("test.sqlite.python"), "-u", System.getProperty("test.sqlite.bridge"),
                    System.getProperty("test.sqlite.path")).start();
        } catch (java.io.IOException cause) {
            throw new AssertionError(cause);
        }
        results = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8));
        commands = new PrintWriter(process.getOutputStream(), true, StandardCharsets.UTF_8);
    }

    private String sql(String verb, String sql, String[] args) {
        commands.println(verb + " " + Base64.getEncoder().encodeToString(sql.getBytes(StandardCharsets.UTF_8))
                + " " + String.join(",", args));
        try {
            String row = results.readLine();
            if (row == null || row.equals("!")) throw new SQLiteException();
            return row;
        } catch (java.io.IOException cause) {
            throw new AssertionError(cause);
        }
    }

    public void beginTransaction() {
        success = false;
        sql("exec", "BEGIN IMMEDIATE", new String[0]);
    }
    public void setTransactionSuccessful() { success = true; }
    public void endTransaction() { sql("exec", success ? "COMMIT" : "ROLLBACK", new String[0]); }

    public Cursor rawQuery(String query, String[] args) {
        String rows = sql("read", query, args == null ? new String[0] : args);
        return new Cursor() {
            final String[] values = rows.isEmpty() ? new String[0] : rows.split(";");
            int position = -1;
            public boolean moveToNext() { return ++position < values.length; }
            public long getLong(int col) { return Long.parseLong(values[position].split(",")[col]); }
            public void close() {}
        };
    }

    public int delete(String table, String where, String[] args) {
        return Integer.parseInt(sql("exec", "DELETE FROM " + table + " WHERE " + where, args));
    }
    public void close() {
        commands.close();
        try {
            if (process.waitFor() != 0) throw new AssertionError("SQLite bridge exit");
        } catch (InterruptedException interrupted) {
            Thread.currentThread().interrupt();
            throw new AssertionError(interrupted);
        }
    }
}''',
    "src/com/android/launcher3/LauncherSettings.java": r'''package com.android.launcher3;
public final class LauncherSettings {
    public static final class Favorites {
        public static final String TABLE_NAME = "favorites", _ID = "_id", CONTAINER = "container",
            SCREEN = "screen", ITEM_TYPE = "itemType", APPWIDGET_ID = "appWidgetId";
        public static final int CONTAINER_DESKTOP = -100, ITEM_TYPE_FOLDER = 2, ITEM_TYPE_APPWIDGET = 4;
    }
    public static final class WorkspaceScreens {
        public static final String TABLE_NAME = "workspaceScreens", _ID = "_id", SCREEN_RANK = "screenRank";
    }
}''',
    "bridge.py": r'''import base64
import sqlite3
import sys

with sqlite3.connect(sys.argv[1], isolation_level=None) as db:
    for line in sys.stdin:
        verb, encoded, packed = line.rstrip("\n").split(" ", 2)
        args = packed.split(",") if packed else []
        sql = base64.b64decode(encoded).decode()
        try:
            cursor = db.execute(sql, args)
            if verb == "exec":
                print(cursor.rowcount, flush=True)
            else:
                print(";".join(",".join(map(str, row)) for row in cursor), flush=True)
        except sqlite3.DatabaseError:
            print("!", flush=True)
''',
    "fixture.py": r'''from pathlib import Path
import sqlite3
import subprocess
import sys

root = Path(__file__).resolve().parent
for case in ("occupied", "empty", "selected", "stale", "descendant", "shared", "rollback",
             "prune-delta", "prune-protected", "prune-rollback"):
    path = root / (case + ".sqlite3")
    path.unlink(missing_ok=True)
    with sqlite3.connect(path) as db:
        db.executescript("""
            CREATE TABLE workspaceScreens (_id INTEGER PRIMARY KEY, screenRank INTEGER NOT NULL);
            CREATE TABLE favorites (_id INTEGER PRIMARY KEY, container INTEGER NOT NULL, screen INTEGER NOT NULL,
                                    itemType INTEGER NOT NULL, appWidgetId INTEGER NOT NULL);
            INSERT INTO workspaceScreens VALUES (0,0), (1,1), (2,2), (3,3), (4,4);
            INSERT INTO favorites VALUES
                  (5,-100,1,0,-1), (10,-100,2,2,-1), (11,10,0,0,-1), (12,-100,2,4,701), (15,-100,3,4,702);
        """)
        if case == "stale":
            db.execute("INSERT INTO favorites VALUES (9,10,0,0,-1)")
        if case == "descendant":
            db.execute("INSERT INTO favorites VALUES (9,11,0,0,-1)")
        if case == "shared":
            db.execute("UPDATE favorites SET appWidgetId=701 WHERE _id=15")
        if case == "rollback":
            db.execute("CREATE TRIGGER deny_page BEFORE DELETE ON workspaceScreens "
                       "WHEN old._id=2 BEGIN SELECT RAISE(ABORT, 'synthetic rollback'); END")
        if case in ("prune-delta", "prune-rollback"):
            db.execute("INSERT INTO workspaceScreens VALUES (5,5)")
        if case == "prune-delta":
            db.execute("INSERT INTO favorites VALUES (50,-100,5,0,-1)")
        if case == "prune-rollback":
            db.execute("CREATE TRIGGER deny_prune BEFORE DELETE ON workspaceScreens "
                       "WHEN old._id=5 BEGIN SELECT RAISE(ABORT, 'synthetic rollback'); END")
        before = (db.execute("SELECT * FROM workspaceScreens ORDER BY _id").fetchall(),
                  db.execute("SELECT * FROM favorites ORDER BY _id").fetchall())
    subprocess.run([sys.argv[1], "-cp", str(root / "classes"),
                    "-Dtest.sqlite.python=" + sys.executable,
                    "-Dtest.sqlite.path=" + str(path), "-Dtest.sqlite.bridge=" + str(root / "bridge.py"),
                    "com.android.launcher3.WorkspacePageRemovalStoreProbe", case], check=True)
    with sqlite3.connect(path) as db:
        after = (db.execute("SELECT * FROM workspaceScreens ORDER BY _id").fetchall(),
                 db.execute("SELECT * FROM favorites ORDER BY _id").fetchall())
    if case == "occupied":
        assert after == ([r for r in before[0] if r[0] != 2],
                         [r for r in before[1] if r[0] not in (10, 11, 12)])
    elif case in ("empty", "prune-delta"):
        assert after == ([r for r in before[0] if r[0] != 4], before[1])
    else:
        assert after == before
    print(case + " PASS", flush=True)
''',
}


class WorkspacePageRemovalControls(unittest.TestCase):
    def test_exact_closure_and_atomic_workspace_update(self):
        java = shutil.which("java")
        if java is None and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Workspace page removal host probe NOT_RUN: install a JDK 17+")
        self.assertIsNotNone(java, "JDK required for the workspace page removal probe")
        with tempfile.TemporaryDirectory(prefix="workspace-page-removal-") as tmp:
            work = Path(tmp)
            files = dict(FIXTURE_FILES)
            files[PACKAGE + "WorkspacePageRemovalStore.java"] = (ROOT / APP).read_text(encoding="utf-8")
            files[PACKAGE + "WorkspacePageRemovalStoreProbe.java"] = (ROOT / PROBE).read_text(
                encoding="utf-8")
            for name, content in files.items():
                path = work / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(content, encoding="utf-8")
            (work / "classes").mkdir()
            compiled = subprocess.run(
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                 "-Xlint:all,-options", "-Werror", "-d", "classes",
                 *(str(p) for p in sorted((work / "src").rglob("*.java")))],
                cwd=work, capture_output=True, text=True, timeout=30)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run([sys.executable, "-B", "fixture.py", java],
                                    cwd=work, capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(result.stdout.splitlines(), [
                "occupied PASS", "empty PASS", "selected PASS", "stale PASS",
                "descendant PASS", "shared PASS", "rollback PASS",
                "prune-delta PASS", "prune-protected PASS", "prune-rollback PASS",
            ])
