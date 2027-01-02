"""Run ordinary reconnect callbacks, model write and CAS selection with synthetic platform seams."""
import base64
import re
from pathlib import Path
import shutil
import sqlite3
import subprocess
import sys
import tempfile
import unittest

from test_classic_foreground_input import method
from widget_pin_host_peer import manual_pin_peer

ROOT = Path(__file__).resolve().parents[2]
HOME = ROOT / "app/src/main/java/com/android/launcher3"


SQLITE_DRIVER = r'''
from pathlib import Path
import sqlite3
import sys
import tempfile

case, status, where, *args = sys.argv[1:]
finalizing = case.startswith("configured-")
screen = 17 if case.startswith("typed-ordinary-") or finalizing else 1000
with tempfile.TemporaryDirectory() as tmp:
    dbpath = Path(tmp) / "launcher.db"
    saved = [81, 4, -100, screen, 2, 1, 2, 2, 0, "a/Widget", 15, 1]
    if finalizing:
        saved[10:12] = [88, 4]
    # Another valid widget on the same page must remain untouched.
    other = [82, 4, -100, screen, 5, 1, 1, 1, 0, "a/Other",
             88 if case in ("allocated-id-claimed", "configured-claimed") else 35, 0]
    with sqlite3.connect(dbpath) as db:
        db.execute("""CREATE TABLE favorites (_id INTEGER PRIMARY KEY, itemType INTEGER,
            container INTEGER, screen INTEGER, cellX INTEGER, cellY INTEGER,
            spanX INTEGER, spanY INTEGER, profileId INTEGER, appWidgetProvider TEXT,
            appWidgetId INTEGER, restored INTEGER)""")
        db.execute("CREATE TABLE workspaceScreens (_id INTEGER PRIMARY KEY, screenRank INTEGER)")
        db.executemany("INSERT INTO workspaceScreens VALUES (?,?)", [(0, 0), (17, 1), (1000, 2)])
        db.executemany("INSERT INTO favorites VALUES(?,?,?,?,?,?,?,?,?,?,?,?)", [saved, other])
        if case not in ("legacy-numeric", "assembly-missing"):
            db.execute("CREATE TABLE desktop_companion_topology_v1 (id INTEGER PRIMARY KEY,"
                       "revision INTEGER NOT NULL, present INTEGER NOT NULL, defaultHome INTEGER NOT NULL)")
            db.execute("INSERT INTO desktop_companion_topology_v1 VALUES (1,4,1,0)")
    if case == "typed-ordinary-parked":
        with sqlite3.connect(dbpath) as db:
            db.execute("UPDATE desktop_companion_topology_v1 SET present=0")
    if case in ("same-id-readd", "parked"):
        with sqlite3.connect(dbpath) as db:
            db.execute("UPDATE desktop_companion_topology_v1 SET revision=5,present=0")
    with sqlite3.connect(dbpath) as db:
        if case == "same-id-readd":
            db.execute("UPDATE desktop_companion_topology_v1 SET revision=6,present=1")
        if case == "parked":
            # Negative control: even a receipt at the same revision cannot address a parked page.
            db.execute("UPDATE desktop_companion_topology_v1 SET revision=4")
        if case == "rank-removed":
            db.execute("DELETE FROM workspaceScreens WHERE _id=?", [screen])
        if case == "configured-epoch":
            db.execute("UPDATE desktop_companion_topology_v1 SET revision=5")
        if case in ("durable-slot-moved", "configured-moved"):
            db.execute("UPDATE favorites SET cellX=3 WHERE _id=81")
            saved[4] = 3
    try:
        with sqlite3.connect(dbpath) as db:
            count = db.execute("UPDATE favorites SET appWidgetId=88,restored=? WHERE " + where, [int(status), *args]).rowcount
    except sqlite3.OperationalError as error:
        if case != "assembly-missing" or "no such table" not in str(error):
            raise
        count = "unavailable"
    if count == 1:
        saved[10:12] = [88, int(status)]
    with sqlite3.connect(dbpath) as db:
        assert db.execute("SELECT * FROM favorites ORDER BY _id").fetchall() == [tuple(saved), tuple(other)]
    print(count)
'''


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ExistingWidgetReconnectTest(unittest.TestCase):
    def test_real_callbacks_and_durable_same_slot(self):
        self.verify()

    def verify(self, materialized=None):
        source = (HOME / "HostedWidgets.java").read_text()
        slot = (HOME / "WidgetRestoreSlot.java").read_text()
        store = (HOME / "CompanionPageTopologyStore.java").read_text()
        names = "\n".join(line for line in store.splitlines()
                          if line.startswith(("    static final String TABLE", "    static final String SCREENS")))
        peer = "static class CompanionPageTopologyStore {\n" + names + "\n}\n"
        patch = (ROOT / "app/launcher3.patch").read_text()
        writer = next(part for part in patch.split("diff --git ")
                      if part.startswith("a/src/com/android/launcher3/model/ModelWriter.java "))
        # The original pinned ModelWriter constructor provides the final,
        # unchanged brace after this inserted method. Contextual patches include
        # it; regenerated --unified=0 hunks omit it. Reconstruct only that known
        # boundary, never an absent method or its behavior.
        marker = "public void rebindHostedWidget("
        hunk, = (part for part in writer.split("\n@@ ") if "+    " + marker in part)
        header, *body = hunk.splitlines()
        native = "\n".join(line[1:] for line in body if line.startswith(("+", " ")))
        fragment = native[native.index(marker):]
        if fragment.count("{") == fragment.count("}") + 1:
            # Exact pure-insertion hunk and complete closing worker callback.
            self.assertRegex(header, r"^-\d+,0 \+\d+,\d+ @@")
            self.assertTrue(fragment.endswith("        });"))
            native += "\n    }"
        extracted = method(native, marker)
        if materialized is not None:
            self.assertEqual(extracted, method(Path(materialized).read_text(), marker))
        methods = "\n".join(method(source, sig) for sig in (
            "static boolean handles(", "private boolean requestConsent(", "void result(",
            "static Intent snapshotResult(", "void configurePending(",
            "private LauncherAppWidgetProviderInfo reconnectProvider(",
            "private boolean fitsRestoredProvider(", "private boolean beginRebind(",
            "private LauncherAppWidgetInfo originalRebindSlot(", "private void finishRebind(",
            "private boolean tryConfigureReconnected(", "private void finishExisting(", "private void finishRebindWrite(", "private void showReconnectFailure(",
            "private static boolean ownsRebindAllocation(", "private void discardRebindAllocation(",
            "private LauncherAppWidgetProviderInfo configurableProvider(", "void abandon(",
            "private LauncherAppWidgetProviderInfo resolve("))
        probe = (ROOT / "tests/analysis/WidgetExistingReconnectProbe.java.in").read_text()
        manual = manual_pin_peer((HOME / "ManualWidgetPinConsent.java").read_text(),
                                 "WidgetExistingReconnectProbe")
        probe = probe.replace("// METHODS", manual + "\n" + methods).replace(
            "// WRITER", extracted).replace(
            "// SLOT", peer + "static " + slot[slot.index("public final class WidgetRestoreSlot"):])
        with tempfile.TemporaryDirectory(prefix="p8-widget-reconnect-") as tmp:
            fixture = Path(tmp) / "WidgetExistingReconnectProbe.java"
            fixture.write_text(probe)
            driver = Path(tmp) / "widget_slot_sql.py"
            driver.write_text(SQLITE_DRIVER)
            compile_run = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                 fixture, HOME / "WidgetDrop.java", HOME / "CompanionPageTopology.java"], text=True, capture_output=True, timeout=30)
            self.assertEqual(compile_run.returncode, 0, compile_run.stderr)
            cmd = ["java", f"-Dsqlite.python={sys.executable}", f"-Dsqlite.driver={driver}",
                   "-cp", tmp, "com.android.launcher3.WidgetExistingReconnectProbe"]
            runtime = subprocess.run(cmd, text=True, capture_output=True, timeout=15)
            self.assertEqual(runtime.returncode, 0, runtime.stderr)
            print(runtime.stdout.strip())
            sql_run = subprocess.run(cmd + ["sql"], text=True, capture_output=True, timeout=15)
            self.assertEqual(sql_run.returncode, 0, sql_run.stderr)
        sql, *args = [base64.b64decode(line.split()[1]).decode() for line in
                      sql_run.stdout.splitlines() if line.startswith(("SQL ", "ARG "))]
        self.exercise_sql(sql, args)

    def exercise_sql(self, where, args):
        for scenario in ("exact", "moved", "profile", "status", "foreign-component", "claimed", "gone"):
            with self.subTest(scenario=scenario), tempfile.TemporaryDirectory() as tmp:
                with sqlite3.connect(Path(tmp) / "launcher.db") as db:
                    db.execute("""CREATE TABLE favorites (_id INTEGER PRIMARY KEY, itemType INTEGER,
                        container INTEGER, screen INTEGER, cellX INTEGER, cellY INTEGER,
                        spanX INTEGER, spanY INTEGER, profileId INTEGER, appWidgetProvider TEXT,
                        appWidgetId INTEGER, restored INTEGER)""")
                    saved = [81, 4, -100, 17, 2, 1, 2, 2, 0, "a/Widget", 15, 1]
                    other = [82, 4, -100, 19, 1, 1, 2, 2, 0, "a/Other", 35, 0]
                    if scenario == "moved":
                        saved[4] = 3
                    elif scenario == "profile":
                        saved[8] = 5
                    elif scenario == "status":
                        saved[11] = 2
                    elif scenario == "foreign-component":
                        saved[9] = "a/Other"
                    elif scenario == "claimed":
                        other[10] = 88
                    db.executemany("INSERT INTO favorites VALUES(?,?,?,?,?,?,?,?,?,?,?,?)",
                                   [saved, other] if scenario != "gone" else [other])
                    cursor = db.execute("UPDATE favorites SET appWidgetId=88, restored=0 WHERE " + where, args)
                    self.assertEqual(cursor.rowcount, 1 if scenario == "exact" else 0)
                if scenario == "exact":
                    saved[10:12] = [88, 0]
                with sqlite3.connect(Path(tmp) / "launcher.db") as reopened:
                    self.assertEqual(reopened.execute("SELECT * FROM favorites ORDER BY _id").fetchall(),
                                     [tuple(saved), tuple(other)] if scenario != "gone" else [tuple(other)])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Pass the materialized pinned model/ModelWriter.java")
    ExistingWidgetReconnectTest().verify(Path(sys.argv[1]))
    print("Native rebind method, durable exact-slot callback and SQLite: PASS")
