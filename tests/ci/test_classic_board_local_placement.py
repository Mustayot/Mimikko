"""Source-backed controls for a first-party board's typed local placement fence."""
from pathlib import Path
import re
import shutil
import sqlite3
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
APPNS = "{http://schemas.android.com/apk/res-auto}"


class ClassicBoardLocalPlacementTest(unittest.TestCase):
    def test_original_picker_owns_a_full_single_row(self):
        plugin = ElementTree.parse(ROOT / "archived/decoded/res/xml/r.xml").getroot()
        [board] = [entry for entry in plugin if entry.get(APPNS + "pc") == "8215"]
        self.assertTrue(board.get(APPNS + "oz").endswith(".ServantBoardContainer"))
        self.assertEqual([board.get(APPNS + key) for key in ("p1", "p4", "p5", "p9", "p_")],
                         ["true", "4", "1", "4", "1"])
        known = (APP / "ClassicBoardSlot.java")
        self.assertTrue(known.exists(), "No typed local board row/placement boundary on the checkpoint")
        self.assertIn("MIN_COLUMNS = 4", known.read_text(encoding="utf-8"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_row_lease_and_sqlite_compare_and_insert(self):
        policy = APP / "ClassicBoardSlot.java"
        if not policy.exists():
            self.fail("Baseline lacks the original board's typed recovery and atomic local vacancy guard")
        fixture = (ROOT / "tests/analysis/ClassicBoardLocalPlacementProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory(prefix="board-placement-") as scratch:
            java = Path(scratch) / "ClassicBoardLocalPlacementProbe.java"
            favorite = (APP / "ClassicBoardFavorite.java").read_text(encoding="utf-8")
            favorite = re.sub(r"^(package|import) .*;\n", "", favorite, flags=re.M)
            java.write_text(fixture + "\n" + policy.read_text(encoding="utf-8").split("\n", 1)[1]
                            .replace("public final class", "final class", 1)
                            + "\n" + favorite.replace("public final class", "final class", 1), encoding="utf-8")
            run = subprocess.run(["java", str(java)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
        receipt, screen, occupied = run.stdout.splitlines()
        self.assertEqual(receipt, "typed local board slot controls PASS")

        with sqlite3.connect(":memory:", isolation_level=None) as db:
            db.executescript("CREATE TABLE workspaceScreens(_id INTEGER PRIMARY KEY);"
                             "CREATE TABLE favorites(_id INTEGER PRIMARY KEY, container INTEGER,"
                             "screen INTEGER, cellX INTEGER, cellY INTEGER, spanX INTEGER, spanY INTEGER);"
                             "INSERT INTO workspaceScreens VALUES(1000), (7);")
            def place(screen_id, line, slot):
                db.execute("BEGIN")
                screen_present = db.execute("SELECT count(*) FROM workspaceScreens WHERE " + screen,
                                            (screen_id,)).fetchone()[0] == 1
                cell_clear = db.execute("SELECT count(*) FROM favorites WHERE " + occupied,
                                        (screen_id, 4, 0, line + 1, line)).fetchone()[0] == 0
                if screen_present and cell_clear:
                    db.execute("INSERT INTO favorites VALUES(?, -100, ?, 0, ?, 4, 1)",
                               (slot, screen_id, line))
                db.execute("COMMIT")
                return screen_present and cell_clear

            self.assertTrue(place(1000, 1, 1))
            self.assertFalse(place(1000, 1, 2))
            self.assertTrue(place(1000, 2, 3))
            self.assertTrue(place(7, 1, 4))
            db.execute("DELETE FROM workspaceScreens WHERE _id=7")
            self.assertFalse(place(7, 2, 5))
            self.assertFalse(place(-301, 2, 6))
            db.execute("INSERT INTO favorites VALUES(8, -101, 1000, 0, 3, 4, 1)")
            self.assertTrue(place(1000, 3, 7))  # Hotseat rank is not a desktop cell.
            db.execute("INSERT INTO favorites VALUES(9, -100, 1000, 0, 0, NULL, 1)")
            self.assertFalse(place(1000, 0, 10))  # Unreadable occupancy does not authorize a drop.
            self.assertEqual([1, 3, 4, 7, 8, 9],
                             [row[0] for row in db.execute("SELECT _id FROM favorites ORDER BY _id")])


    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_mount_accepts_only_one_current_committed_local_row(self):
        widget = (APP / "ClassicBoardWidget.java").read_text(encoding="utf-8")
        bind = widget[widget.index("    static boolean bind("):
                      widget.index("    /** Exact mounted objects")]
        slot = (APP / "ClassicBoardSlot.java").read_text(encoding="utf-8").split("\n", 1)[1]
        fixture = (ROOT / "tests/analysis/ClassicBoardMountProbe.java.in").read_text(encoding="utf-8")
        adapter = ("final class ClassicBoardWidget {\n"
                   "    static boolean available(Launcher home) { return home.art; }\n"
                   "    static int layout(Launcher home) { return 41; }\n" + bind + "}\n")
        with tempfile.TemporaryDirectory(prefix="board-mount-") as scratch:
            java = Path(scratch) / "ClassicBoardMountProbe.java"
            java.write_text(fixture + "\n" + adapter
                            + slot.replace("public final class", "final class", 1), encoding="utf-8")
            run = subprocess.run(["java", str(java)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
            self.assertEqual(run.stdout.strip(), "Exact Board bind mounted only one current row")
