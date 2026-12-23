"""Run ordinary reconnect callbacks, model write and CAS selection with synthetic platform seams."""
import base64
from pathlib import Path
import shutil
import sqlite3
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
HOME = ROOT / "app/src/main/java/com/android/launcher3"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ExistingWidgetReconnectTest(unittest.TestCase):
    def test_real_callbacks_and_durable_same_slot(self):
        source = (HOME / "HostedWidgets.java").read_text()
        slot = (HOME / "WidgetRestoreSlot.java").read_text()
        patch = (ROOT / "app/launcher3.patch").read_text()
        writer = next(part for part in patch.split("diff --git ")
                      if part.startswith("a/src/com/android/launcher3/model/ModelWriter.java "))
        # Keep the closing brace shared with pinned Launcher3, not just newly added lines.
        hunk, = (part for part in writer.split("\n@@ ") if "+    public void rebindHostedWidget(" in part)
        native = "\n".join(line[1:] for line in hunk.splitlines()[1:] if line.startswith(("+", " ")))
        methods = "\n".join(method(source, sig) for sig in (
            "static boolean handles(", "private boolean requestConsent(", "void result(",
            "static Intent snapshotResult(", "void configurePending(",
            "private LauncherAppWidgetProviderInfo reconnectProvider(",
            "private boolean fitsRestoredProvider(", "private boolean beginRebind(",
            "private LauncherAppWidgetInfo originalRebindSlot(", "private void finishRebind(",
            "private void finishRebindWrite(", "private void showReconnectFailure(",
            "private static boolean ownsRebindAllocation(", "private void discardRebindAllocation(",
            "private LauncherAppWidgetProviderInfo configurableProvider(", "void abandon(",
            "private LauncherAppWidgetProviderInfo resolve("))
        probe = (ROOT / "tests/analysis/WidgetExistingReconnectProbe.java.in").read_text()
        probe = probe.replace("// METHODS", methods).replace(
            "// WRITER", method(native, "public void rebindHostedWidget(")).replace(
            "// SLOT", "static " + slot[slot.index("public final class WidgetRestoreSlot"):])
        with tempfile.TemporaryDirectory(prefix="p8-widget-reconnect-") as tmp:
            fixture = Path(tmp) / "WidgetExistingReconnectProbe.java"
            fixture.write_text(probe)
            compile_run = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                 fixture, HOME / "WidgetDrop.java"], text=True, capture_output=True, timeout=30)
            self.assertEqual(compile_run.returncode, 0, compile_run.stderr)
            cmd = ["java", "-cp", tmp, "com.android.launcher3.WidgetExistingReconnectProbe"]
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
