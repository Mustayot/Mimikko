"""Carry a newly allocated screen through the native call sites to cold, durable favorites."""
from contextlib import closing
from pathlib import Path
import sqlite3
import subprocess
import sys
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


class WorkspaceOrdinaryAllocationTest(unittest.TestCase):
    def test_full_ordinary_page_allocates_and_publishes_the_favorites_screen(self):
        self.verify()

    def verify(self, native=None):
        patch = (ROOT / "app/launcher3.patch").read_text()
        target, = (part for part in patch.split("diff --git ")
                   if part.startswith("a/src/com/android/launcher3/model/AddWorkspaceItemsTask.java "))
        additions = [line[1:].strip() for line in target.splitlines() if line.startswith("+")]
        select, = (line for line in additions if " = CompanionTopologyRuntime.ordinaryPlacementOrder(" in line)
        # Keep the whole native guard, not just the call behind it.
        publish, = (line for line in additions
                    if line.startswith("if (mManualCell == null) updateScreens(context,"))
        runtime = (APP / "CompanionTopologyRuntime.java").read_text()
        program = (ROOT / "tests/analysis/WorkspaceOrdinaryAllocationProbe.java.in").read_text()
        # The default CI seam exercises the allocator/order contract without fetching Launcher3.
        # For the native lane, execute the entire findSpaceForItem from the materialized pinned source.
        if native:
            materialized = Path(native).read_text()
            self.assertIn(select, materialized)
            self.assertIn(publish, materialized)
            allocate = method(materialized, "protected Pair<Long, int[]> findSpaceForItem(")
        else:
            allocate = """Pair<Long,int[]> findSpaceForItem(LauncherAppState app, BgDataModel data,
                    ArrayList<Long> order, ArrayList<Long> added, int w, int h) {
                if (!order.equals(List.of(0L,999L)) || data.itemsIdMap.get(0).screenId != 999)
                    throw new AssertionError("invalid occupied-page control");
                long id = new CompanionScreenReservation().next(999);
                order.add(id);
                added.add(id);
                return Pair.create(id, new int[]{0,0});
            }"""
        program = program.replace("// PLACEMENT_ORDER", method(runtime,
            "public static ArrayList<Long> ordinaryPlacementOrder(")).replace(
            "// SELECT_ORDER", select).replace("// PUBLISH_ORDER", publish).replace("// FIND_SPACE", allocate)
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            src = work / "WorkspaceOrdinaryAllocationProbe.java"
            src.write_text(program)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work, src, APP / "WorkspaceOrderProjection.java",
                            APP / "CompanionScreenReservation.java", APP / "CompanionPageTopology.java"],
                           check=True, timeout=30)
            lines = subprocess.check_output(["java", "-cp", work,
                "com.android.launcher3.WorkspaceOrdinaryAllocationProbe"], text=True, timeout=15).splitlines()
            favorite, = (int(s.split()[1]) for s in lines if s.startswith("favorite "))
            ranks = [int(s.split()[1]) for s in lines if s.startswith("rank ")]
            dbfile = work / "workspace.db"
            with closing(sqlite3.connect(dbfile)) as db, db:
                db.executescript("CREATE TABLE workspaceScreens(_id INTEGER PRIMARY KEY,screenRank INTEGER);"
                                 "CREATE TABLE favorites(_id INTEGER PRIMARY KEY, screen INTEGER);")
                db.executemany("INSERT INTO workspaceScreens(screenRank,_id) VALUES (?,?)", enumerate((0,999)))
                db.execute("INSERT INTO favorites VALUES (1,999)")
                db.execute("INSERT INTO favorites VALUES (2,?)", (favorite,))
                db.execute("DELETE FROM workspaceScreens")
                db.executemany("INSERT INTO workspaceScreens(screenRank,_id) VALUES (?,?)", enumerate(ranks))
            with closing(sqlite3.connect(dbfile)) as cold:
                self.assertEqual(cold.execute("SELECT f._id,f.screen FROM favorites f JOIN workspaceScreens s"
                                              " ON f.screen=s._id ORDER BY f._id").fetchall(), [(1,999),(2,1000)])
                self.assertEqual(cold.execute("SELECT _id FROM workspaceScreens ORDER BY screenRank").fetchall(),
                                 [(0,), (999,), (1000,)])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Pass the materialized pinned model/AddWorkspaceItemsTask.java")
    WorkspaceOrdinaryAllocationTest().verify(Path(sys.argv[1]))
    print("Native ordinary allocation, cold SQLite ranks and parked typed role: PASS")
