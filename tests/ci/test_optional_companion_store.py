"""Verify the optional membership transaction without mutating launcher placement or content."""
import os
from pathlib import Path
import shutil
import sqlite3
import subprocess
import sys
import tempfile
import unittest

from test_workspace_page_removal_store import FIXTURE_FILES, PACKAGE, ROOT


JAVA = r"""package com.android.launcher3;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import static com.android.launcher3.OptionalCompanionStore.Change.*;

public final class OptionalCompanionStoreProbe {
    private static final String TABLE = "desktop_companion_membership_v1";

    private static void require(boolean matches, String label) {
        if (!matches) throw new AssertionError(label);
    }

    private static OptionalCompanionStore.State read(SQLiteDatabase db) {
        return OptionalCompanionStore.readOrThrow(db);
    }

    private static OptionalCompanionStore.Change set(SQLiteDatabase db,
            OptionalCompanionStore.State expected, boolean present) {
        return OptionalCompanionStore.change(db, expected, present);
    }

    public static void main(String[] args) {
        SQLiteDatabase db = new SQLiteDatabase();
        try {
            switch (args[0]) {
                case "remove": {
                    OptionalCompanionStore.State start = read(db);
                    require(start.present && start.revision == 0, "legacy starts present");
                    require(set(db, start, true) == UNCHANGED, "no explicit add on legacy");
                    db.beginTransaction();
                    require(set(db, start, false) == BLOCKED, "no falsely durable nested writes");
                    db.endTransaction();
                    require(set(db, start, false) == APPLIED, "remove");
                    require(set(db, start, false) == STALE, "same old remove cannot repeat");
                    break;
                }
                case "cold-and-add": {
                    OptionalCompanionStore.State absent = read(db);
                    require(!absent.present && absent.revision == 1, "cold absence is durable");
                    require(set(db, absent, false) == UNCHANGED, "same state is not a new epoch");
                    db.execSQL("CREATE TRIGGER reject_add BEFORE UPDATE ON " + TABLE
                            + " BEGIN SELECT RAISE(ABORT, 'synthetic rollback'); END");
                    try {
                        set(db, absent, true);
                        throw new AssertionError("failed update reported success");
                    } catch (SQLiteException expected) {
                        require(absent.sameAs(read(db)), "rollback preserved absence and revision");
                    }
                    db.execSQL("DROP TRIGGER reject_add");
                    require(set(db, absent, true) == APPLIED, "explicit add");
                    require(set(db, absent, true) == STALE, "repeated stale add");
                    require(set(db, absent, false) == STALE, "old absent owner cannot undo re-add");
                    OptionalCompanionStore.State present = read(db);
                    require(present.present && present.revision == 2, "fresh generation");
                    require(set(db, present, true) == UNCHANGED, "no duplicate generation");
                    break;
                }
                case "cold-present":
                    require(read(db).present && read(db).revision == 2, "cold re-add is durable");
                    break;
                case "invalid": {
                    try {
                        read(db);
                        throw new AssertionError("same-name wrong object or rows defaulted present");
                    } catch (SQLiteException expected) {}
                    break;
                }
                case "exhausted": {
                    OptionalCompanionStore.State present = read(db);
                    require(present.revision == Long.MAX_VALUE, "no revision truncation");
                    require(set(db, present, false) == BLOCKED, "must not wrap or reuse generation");
                    require(present.sameAs(read(db)), "exhaustion preserved exact state");
                    break;
                }
                default:
                    throw new AssertionError(args[0]);
            }
        } finally {
            db.close();
        }
    }
}
"""


class OptionalCompanionStoreTest(unittest.TestCase):
    def test_cold_membership_journey(self):
        java = shutil.which("java")
        if java is None and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("JDK required for optional Companion store probe")
        with tempfile.TemporaryDirectory(prefix="companion-membership-") as temp:
            work = Path(temp)
            db_shim = FIXTURE_FILES["src/android/database/sqlite/SQLiteDatabase.java"]
            db_shim = db_shim.replace("private boolean success;", "private boolean success, active;")
            db_shim = db_shim.replace('sql("exec", "BEGIN IMMEDIATE", new String[0]);',
                                      'sql("exec", "BEGIN IMMEDIATE", new String[0]); active = true;')
            db_shim = db_shim.replace('success ? "COMMIT" : "ROLLBACK", new String[0]); }',
                                      'success ? "COMMIT" : "ROLLBACK", new String[0]); active = false; }')
            db_shim = db_shim.replace("    public Cursor rawQuery", """    public boolean inTransaction() { return active; }
    public void execSQL(String query) { sql("exec", query, new String[0]); }
    public void execSQL(String query, Object[] args) {
        sql("exec", query, java.util.Arrays.stream(args).map(Object::toString).toArray(String[]::new));
    }
    public Cursor rawQuery""")
            db_shim = db_shim.replace("            public long getLong",
                "            public String getString(int col) { return values[position].split(\",\")[col]; }\n"
                "            public long getLong")
            files = {
                "bridge.py": FIXTURE_FILES["bridge.py"],
                "src/android/database/sqlite/SQLiteDatabase.java": db_shim,
                "src/android/database/sqlite/SQLiteException.java":
                    FIXTURE_FILES["src/android/database/sqlite/SQLiteException.java"].replace(
                        "    private static final", "    public SQLiteException() {}\n"
                        "    public SQLiteException(String message) { super(message); }\n"
                        "    private static final"),
                "src/android/database/Cursor.java": FIXTURE_FILES["src/android/database/Cursor.java"].replace(
                    "    long getLong", "    String getString(int column);\n    long getLong"),
                "src/android/content/Context.java": """package android.content;
public final class Context { public Resolver getContentResolver() { return new Resolver(); }
public static final class Resolver { public ContentProviderClient acquireContentProviderClient(String s) {
    throw new AssertionError("not a device"); } } }""",
                "src/android/content/ContentProviderClient.java": """package android.content;
public final class ContentProviderClient implements AutoCloseable {
    public Object getLocalContentProvider() { return null; }
    public void close() {}
}""",
                PACKAGE + "LauncherProvider.java": """package com.android.launcher3;
import android.database.sqlite.SQLiteDatabase;
final class LauncherProvider {
    static final String AUTHORITY = "test";
    final Helper mOpenHelper = new Helper();
    void createDbIfNotExists() {}
    static final class Helper { SQLiteDatabase getWritableDatabase() { throw new AssertionError(); } }
}""",
                PACKAGE + "OptionalCompanionStoreProbe.java": JAVA,
                PACKAGE + "OptionalCompanionStore.java": (
                    ROOT / "app/src/main/java/com/android/launcher3/OptionalCompanionStore.java"
                ).read_text(encoding="utf-8"),
            }
            for name, content in files.items():
                path = work / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(content, encoding="utf-8")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8", "-Xlint:all,-options", "-Werror", "-d", "classes",
                            *(str(p) for p in (work / "src").rglob("*.java"))],
                           cwd=work, check=True, timeout=30)
            db_path = work / "workspace.db"

            def scenario(name):
                with self.subTest(name=name):
                    subprocess.run([java, "-cp", "classes", f"-Dtest.sqlite.python={sys.executable}",
                                    f"-Dtest.sqlite.path={db_path}", "-Dtest.sqlite.bridge=bridge.py",
                                    "com.android.launcher3.OptionalCompanionStoreProbe", name],
                                   cwd=work, check=True, timeout=10)

            with sqlite3.connect(db_path) as db:
                db.executescript("""
                    CREATE TABLE workspaceScreens(_id INTEGER PRIMARY KEY, screenRank INTEGER);
                    INSERT INTO workspaceScreens VALUES (0,0), (9,1);
                    CREATE TABLE favorites(_id INTEGER, container INTEGER, screen INTEGER, appWidgetId INTEGER);
                    INSERT INTO favorites VALUES (1,-100,0,719), (2,-100,0,-1), (3,2,0,-1), (4,-100,9,-1);
                    CREATE TABLE service_settings(value TEXT);
                    INSERT INTO service_settings VALUES ('preset');
                """)
                before = "\n".join(db.iterdump())
            for name in ("remove", "cold-and-add", "cold-present"):
                scenario(name)
            with sqlite3.connect(db_path) as db:
                table = "desktop_companion_membership_v1"
                db.execute("DROP TABLE " + table)
                self.assertEqual("\n".join(db.iterdump()), before)
                db.execute(f"CREATE VIEW {table} AS SELECT 1 AS id, 1 AS present, 1 AS revision")
            scenario("invalid")
            with sqlite3.connect(db_path) as db:
                db.execute("DROP VIEW " + table)
                db.execute(f"CREATE TABLE {table}(id,present,revision)")
                db.execute(f"INSERT INTO {table} VALUES (1,1,1),(2,1,2)")
            scenario("invalid")
            with sqlite3.connect(db_path) as db:
                db.execute(f"DELETE FROM {table}")
                db.execute(f"INSERT INTO {table} VALUES (1,1,9223372036854775807)")
            scenario("exhausted")
