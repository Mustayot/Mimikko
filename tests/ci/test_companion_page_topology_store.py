"""Real disposable SQLite rehearsal of parking without reassigning user cell records."""
from pathlib import Path
import sqlite3
import subprocess
import sys
import tempfile
import unittest

from test_workspace_page_removal_store import FIXTURE_FILES, PACKAGE, ROOT


JAVA = r"""
package com.android.launcher3;

import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

public final class TopologyStoreProbe {
    private static final List<Long> ORDINARY = Arrays.asList(0L, 7L, 5L);

    private static void check(boolean result, String message) {
        if (!result) throw new AssertionError(message);
    }

    private static WorkspacePageRemovalStore removal(SQLiteDatabase db, CompanionPageTopologyStore topology,
            CompanionPageTopology.Snapshot scope) {
        return new WorkspacePageRemovalStore(db, new WorkspacePageRemovalStore.Fence() {
            public boolean permit(long screen) { return topology.canRemoveInCallerTransaction(scope, screen); }
            public long reveal(long candidate, List<Long> order) {
                return scope.visibleDesktop().contains(candidate) ? candidate : scope.defaultHome;
            }
            public void beforeCommit(List<Long> removed) {
                topology.recordOrdinaryRemovalInCallerTransaction(scope, removed);
            }
        });
    }

    public static void main(String[] args) {
        SQLiteDatabase db = new SQLiteDatabase();
        try {
            CompanionPageTopologyStore store = new CompanionPageTopologyStore(db);
            switch (args[0]) {
                case "claim": {
                    check(store.claim(ORDINARY, Collections.singleton(1000L), true, true, 0, 0) == null,
                            "pending allocator collision");
                    check(store.claim(Arrays.asList(0L, 5L, 7L), Collections.emptySet(),
                            true, true, 0, 0) == null, "order changed before write");
                    check(store.read(0) == null, "no record from mere data");
                    db.execSQL("CREATE TRIGGER deny_claim BEFORE INSERT ON workspaceScreens "
                            + "WHEN new._id=1000 BEGIN SELECT RAISE(ABORT, 'synthetic reserve failure'); END");
                    try {
                        store.claim(ORDINARY, Collections.emptySet(), true, true, 0, 0);
                        throw new AssertionError("reserve failure should remove the new marker table");
                    } catch (SQLiteException expected) {
                        check(store.read(0) == null, "claim and role descriptor roll back together");
                    }
                    db.execSQL("DROP TRIGGER deny_claim");
                    CompanionPageTopology.Snapshot first = store.claim(ORDINARY,
                            Collections.emptySet(), true, true, 0, 0);
                    check(first != null && first.defaultHome == 1000 && first.reveal == 1000
                            && first.durableOrder.equals(Arrays.asList(1000L, 0L, 7L, 5L)),
                            "stable initial role rank");
                    check(store.claim(ORDINARY, Collections.emptySet(), true, true, 0, 0) == null,
                            "never claim twice");
                    break;
                }
                case "remove": {
                    CompanionPageTopology.Snapshot first = store.read(1000);
                    check(first.present && first.revision == 1 && first.defaultHome == 1000, "cold present");
                    db.beginTransaction();
                    check(store.change(first, false) == null, "nested write cannot promise commit");
                    check(store.read(1000) == null, "nested read cannot publish uncommitted state");
                    db.endTransaction();
                    CompanionPageTopology.Snapshot parked = store.change(first, false);
                    check(!parked.present && parked.defaultHome == 0 && parked.reveal == 0
                            && parked.visibleDesktop().equals(ORDINARY)
                            && parked.durableOrder.contains(1000L), "safe fallback and parked existing role");
                    check(store.change(first, false) == null, "duplicate stale remove");
                    break;
                }
                case "failed-add": {
                    CompanionPageTopology.Snapshot parked = store.read(-301);
                    check(!parked.present && parked.reveal == -301 && parked.revision == 2,
                            "cold absent and Services");
                    db.execSQL("CREATE TRIGGER deny_rank BEFORE UPDATE ON workspaceScreens WHEN old._id=5 "
                            + "BEGIN SELECT RAISE(ABORT, 'synthetic transaction failure'); END");
                    try {
                        store.change(parked, true);
                        throw new AssertionError("rank failure should roll back the membership write");
                    } catch (SQLiteException expected) {
                        check(parked.matches(store.read(-301)), "rollback of rank changes and generation");
                    }
                    db.execSQL("DROP TRIGGER deny_rank");
                    break;
                }
                case "add": {
                    CompanionPageTopology.Snapshot parked = store.read(-301);
                    CompanionPageTopology.Snapshot added = store.change(parked, true);
                    check(added.revision == 3 && added.present && added.defaultHome == 0 && added.reveal == -301
                            && added.durableOrder.equals(Arrays.asList(0L, 7L, 5L, 1000L))
                            && added.legacyBackupOrder().equals(ORDINARY), "add at final desktop rank");
                    check(store.change(parked, true) == null, "duplicate stale add");
                    break;
                }
                case "cold-reorder": {
                    CompanionPageTopology.Snapshot old = store.read(7);
                    check(old.present && old.revision == 3, "cold present again");
                    SQLiteDatabase stillOrdinary = new SQLiteDatabase();
                    try {
                        stillOrdinary.execSQL("UPDATE workspaceScreens SET screenRank=4 WHERE _id=7");
                        check(store.change(old, false) == null, "external rank mutation denies stale remove");
                        stillOrdinary.execSQL("UPDATE workspaceScreens SET screenRank=1 WHERE _id=7");
                    } finally {
                        stillOrdinary.close();
                    }
                    List<Long> order = Arrays.asList(5L, 0L, 7L);
                    CompanionPageTopology.Snapshot moved = store.reorder(old, order);
                    check(moved.durableOrder.equals(Arrays.asList(5L, 0L, 7L, 1000L)),
                            "reorder ordinary screens without changing optional rank or ID");
                    check(store.reorder(old, ORDINARY) == null, "older queued positive order refused");
                    check(moved.legacyBackupOrder().equals(Arrays.asList(0L, 5L, 7L)),
                            "legacy backup retains structural-zero-first ordinal rules");
                    break;
                }
                case "select-home": {
                    CompanionPageTopology.Snapshot old = store.read(7);
                    CompanionPageTopology.Snapshot selected = store.selectHome(old, 7);
                    check(selected.defaultHome == 7 && selected.revision == old.revision + 1
                            && selected.durableOrder.equals(old.durableOrder), "selected ordinary Home persists atomically");
                    check(store.selectHome(old, 1000) == null, "stale selection cannot change default");
                    CompanionPageTopology.Snapshot hidden = store.change(selected, false);
                    check(hidden.defaultHome == 7 && hidden.visibleDesktop().contains(7L)
                            && !hidden.visibleDesktop().contains(1000L), "removal preserves user-selected ordinary Home");
                    check(store.selectHome(hidden, 1000) == null, "parked role cannot become default");
                    db.beginTransaction();
                    check(hidden.matches(store.readInCallerTransaction(7)),
                            "backup sees exact durable roles inside its own transaction");
                    db.endTransaction();
                    try {
                        store.readInCallerTransaction(7);
                        throw new AssertionError("transactional backup reader accepted split transaction");
                    } catch (IllegalStateException expected) {}
                    break;
                }
                case "ordinary-mutators": {
                    CompanionPageTopology.Snapshot before = store.read(7);
                    java.util.ArrayList<Long> withNew = new java.util.ArrayList<>(before.durableOrder);
                    withNew.add(1001L);
                    db.execSQL("CREATE TRIGGER reject_ordinary_item BEFORE INSERT ON favorites"
                            + " WHEN new.screen=1001 BEGIN SELECT RAISE(ABORT, 'ordinary item rollback'); END");
                    try {
                        store.placeOrdinary(before, 1001, withNew, Collections.singleton(1001L),
                                0, 0, 1, 1, () -> {
                                    db.execSQL("INSERT INTO favorites VALUES (50,-100,1001,0,0,-1,1,1,0)");
                                    return true;
                                });
                        throw new AssertionError("failed item write cannot leave a new rank or marker revision");
                    } catch (SQLiteException expected) {
                        check(before.matches(store.read(7)), "reserve-and-item rollback");
                    }
                    db.execSQL("DROP TRIGGER reject_ordinary_item");
                    CompanionPageTopology.Snapshot next = store.placeOrdinary(before, 1001, withNew,
                            Collections.singleton(1001L), 0, 0, 1, 1, () -> {
                                db.execSQL("INSERT INTO favorites VALUES (50,-100,1001,0,0,-1,1,1,0)");
                                return true;
                            });
                    check(next != null && next.durableOrder.contains(1001L)
                            && next.revision == before.revision + 1, "ordinary page and item commit together");
                    check(store.placeOrdinary(next, 1001, next.durableOrder,
                            Collections.emptySet(), 0, 0, 1, 1, () -> {
                                throw new AssertionError("colliding item writer must not run");
                            }) == null, "real durable vacancy guard");
                    check(store.writeOrdinaryOrder(before, before.durableOrder, Collections.emptySet()) == null,
                            "queued old rank snapshot cannot overwrite an item-admitted page");
                    CompanionPageTopology.Snapshot reordered = store.writeOrdinaryOrder(next,
                            Arrays.asList(7L, 0L, 5L, 1001L), Collections.emptySet());
                    check(reordered.revision == next.revision + 1
                            && reordered.durableOrder.equals(Arrays.asList(7L, 0L, 5L, 1000L, 1001L)),
                            "ordinary order update preserves parked role boundary and all screens");
                    CompanionPageTopology.Snapshot selected = store.selectHome(reordered, 5);
                    WorkspacePageRemovalStore queued = removal(db, store, reordered);
                    WorkspacePageRemovalStore current = removal(db, store, selected);
                    check(queued.remove(5, 0, Collections.emptyMap()) == null
                            && current.remove(5, 0, Collections.emptyMap()) == null,
                            "newly selected ordinary Home rejects both queued and fresh removal");
                    check(current.remove(1000, 0, Collections.emptyMap()) == null,
                            "generic removal cannot delete the parked owner");
                    check(current.remove(7, 0, Collections.singletonMap(2L,
                            new WorkspacePageRemovalStore.Row(2L, -100, 4, 600))) != null,
                            "real removal closure can delete an exact ordinary non-Home");
                    CompanionPageTopology.Snapshot after = store.read(5);
                    check(after.revision == selected.revision + 1 && after.defaultHome == 5
                            && after.durableOrder.equals(Arrays.asList(0L, 5L, 1000L, 1001L)),
                            "removal advances typed epoch in the same transaction");
                    break;
                }
                case "orphan":
                    check(store.claim(ORDINARY, Collections.emptySet(), true, true, 0, 0) == null,
                            "existing orphaned cell belongs to user");
                    check(store.read(0) == null, "no ownership inferred from orphan");
                    break;
                default:
                    throw new AssertionError(args[0]);
            }
        } finally {
            db.close();
        }
    }
}
"""


class CompanionTopologyStoreTest(unittest.TestCase):
    def test_atomic_rank_membership_and_home(self):
        with tempfile.TemporaryDirectory(prefix="companion-topology-store-") as temp:
            work = Path(temp)
            db_source = FIXTURE_FILES["src/android/database/sqlite/SQLiteDatabase.java"]
            db_source = db_source.replace("private boolean success;", "private boolean success, active;")
            db_source = db_source.replace('sql("exec", "BEGIN IMMEDIATE", new String[0]);',
                                          'sql("exec", "BEGIN IMMEDIATE", new String[0]); active = true;')
            db_source = db_source.replace('success ? "COMMIT" : "ROLLBACK", new String[0]); }',
                                          'success ? "COMMIT" : "ROLLBACK", new String[0]); active = false; }')
            db_source = db_source.replace("    public Cursor rawQuery", """    public boolean inTransaction() { return active; }
    public void execSQL(String query) { sql("exec", query, new String[0]); }
    public void execSQL(String query, Object[] args) {
        sql("exec", query, java.util.Arrays.stream(args).map(Object::toString).toArray(String[]::new));
    }
    public Cursor rawQuery""")
            db_source = db_source.replace("            public long getLong",
                "            public String getString(int col) { return values[position].split(\",\")[col]; }\n"
                "            public long getLong")
            files = {
                "bridge.py": FIXTURE_FILES["bridge.py"],
                PACKAGE + "LauncherSettings.java": FIXTURE_FILES[PACKAGE + "LauncherSettings.java"],
                "src/android/database/sqlite/SQLiteDatabase.java": db_source,
                "src/android/database/sqlite/SQLiteException.java":
                    FIXTURE_FILES["src/android/database/sqlite/SQLiteException.java"].replace(
                        "    private static final", "    public SQLiteException() {}\n"
                        "    public SQLiteException(String message) { super(message); }\n"
                        "    private static final"),
                "src/android/database/Cursor.java": FIXTURE_FILES["src/android/database/Cursor.java"].replace(
                    "    long getLong", "    String getString(int column);\n    long getLong"),
                PACKAGE + "TopologyStoreProbe.java": JAVA,
            }
            for source in ("CompanionPageTopology.java", "CompanionPageTopologyStore.java",
                           "WorkspacePageRemovalStore.java"):
                path = PACKAGE + source
                files[path] = (ROOT / "app/src/main/java/com/android/launcher3" / source).read_text()
            for name, content in files.items():
                path = work / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(content, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                            "-Xlint:all,-options", "-Werror", "-d", "classes",
                            *(str(p) for p in (work / "src").rglob("*.java"))],
                           cwd=work, check=True, timeout=30)
            db_path = work / "workspace.db"

            def scenario(name):
                subprocess.run(["java", "-cp", "classes", f"-Dtest.sqlite.python={sys.executable}",
                                f"-Dtest.sqlite.path={db_path}", "-Dtest.sqlite.bridge=bridge.py",
                                "com.android.launcher3.TopologyStoreProbe", name], cwd=work, check=True, timeout=10)

            with sqlite3.connect(db_path) as db:
                db.executescript("""
                    CREATE TABLE workspaceScreens(_id INTEGER PRIMARY KEY, screenRank INTEGER);
                    INSERT INTO workspaceScreens VALUES (0,0), (7,1), (5,2);
                    CREATE TABLE favorites(_id INTEGER PRIMARY KEY, container INTEGER, screen INTEGER,
                                           cellX INTEGER, cellY INTEGER, appWidgetId INTEGER,
                                           spanX INTEGER, spanY INTEGER, itemType INTEGER DEFAULT 0);
                    INSERT INTO favorites VALUES (1,-100,0,1,2,-1,1,1,0), (2,-100,7,1,0,600,1,1,4),
                                                 (3,-100,5,0,2,-1,1,1,0);
                    CREATE TABLE services_state(s TEXT);
                    INSERT INTO services_state VALUES ('preserved');
                    INSERT INTO favorites VALUES (99,-100,1000,3,3,-1,1,1,0);
                """)
            scenario("orphan")
            with sqlite3.connect(db_path) as db:
                self.assertEqual(db.execute("SELECT screen FROM favorites WHERE _id=99").fetchone(), (1000,))
                db.execute("DELETE FROM favorites WHERE _id=99")
            scenario("claim")
            with sqlite3.connect(db_path) as db:
                db.executemany("INSERT INTO favorites VALUES (?,?,?,?,?,?,?,?,?)",
                               [(11,-100,1000,1,1,719,1,1,4), (12,-100,1000,0,0,-1,1,1,2),
                                (13,12,0,2,0,-1,1,1,0)])
                data = db.execute("SELECT * FROM favorites ORDER BY _id").fetchall()
            for name in ("remove", "failed-add", "add", "cold-reorder", "select-home"):
                scenario(name)
                with sqlite3.connect(db_path) as db:
                    self.assertEqual(db.execute("SELECT * FROM favorites ORDER BY _id").fetchall(), data)
                    self.assertEqual(db.execute("SELECT * FROM services_state").fetchall(), [("preserved",)])
            with sqlite3.connect(db_path) as db:
                self.assertEqual(db.execute("SELECT _id,screenRank FROM workspaceScreens ORDER BY screenRank").fetchall(),
                                 [(5, 0), (0, 1), (7, 2), (1000, 3)])
            scenario("ordinary-mutators")
            with sqlite3.connect(db_path) as db:
                self.assertEqual(db.execute("SELECT * FROM favorites WHERE _id NOT IN (2,50)"
                                            " ORDER BY _id").fetchall(), [r for r in data if r[0] != 2])
                self.assertEqual(db.execute("SELECT screen FROM favorites WHERE _id=50").fetchall(), [(1001,)])
                self.assertEqual(db.execute("SELECT * FROM services_state").fetchall(), [("preserved",)])
