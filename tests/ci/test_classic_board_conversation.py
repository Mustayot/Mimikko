"""Private, visible-owner-scoped Board content and in-memory history."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
BOARD = ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicBoardConversation.java"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicBoardConversationTest(unittest.TestCase):
    def test_visible_owner_lease_deadline_and_history(self):
        self.assertTrue(BOARD.exists(), "No owner-bound, attached Board conversation on this baseline")
        with tempfile.TemporaryDirectory(prefix="board-conversation-") as scratch:
            probe = Path(scratch) / "ClassicBoardConversationProbe.java"
            probe.write_text("""package org.mimikko.launcher.companion;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;
class ClassicBoardConversationProbe {
  public static void main(String[] args) {
    var board = new ClassicBoardConversation();
    var role = new Object();
    var landing = new Object();
    var other = new Object();
    check(!board.offer(role, landing, "synthetic 1", null, 20, 10000, 40), "unmounted");
    board.bind(role, landing);
    check(!board.offer(role, other, "synthetic 1", null, 20, 10000, 40), "wrong Board");
    check(!board.offer(other, landing, "synthetic 1", null, 20, 10000, 40), "different role");
    check(!board.offer(role, landing, "synthetic 1", null, -1, 10000, 40), "invalid duration");
    check(board.offer(role, landing, "synthetic 1", "tap", 20, 10000, 40), "first line");
    var first = board.current(role, landing, 11519);
    check(first.text.equals("synthetic 1") && first.icon.equals("tap"), "original text and icon");
    check(first.wallTime == 40, "original capture timestamp");
    check(board.current(role, landing, 11520) == null, "deadline + 1500ms");
    check(board.offer(role, landing, "synthetic 2", null, 60, 10100, 50), "replacement line");
    check(board.current(role, landing, 11520).text.equals("synthetic 2"), "replacement deadline");
    check(board.recent(role, landing).size() == 2, "private same-owner history");
    check(board.recent(role, other).isEmpty(), "other owner cannot read history");
    for (int i = 0; i < 64; i++)
      check(board.offer(role, landing, "synthetic repeated", null, 0, 11000+i, 60+i), "synthetic item");
    check(board.recent(role, landing).size() == 32 && board.recent(role, landing).get(0).wallTime == 123,
        "bounded newest-first");
    check(!board.offer(role, landing, "X".repeat(2049), null, 80, 11065, 190), "size bound");
    board.bind(role, landing);
    check(board.recent(role, landing).size() == 32, "same visible mount did not erase");
    board.bind(other, landing);
    check(board.current(other, landing, 11067) == null && board.recent(other, landing).isEmpty(),
        "role switch wipes the previous role lines");
    board.bind(null, null);
    check(board.recent(other, landing).isEmpty()
        && !board.offer(other, landing, "synthetic replay", null, 0, 11068, 193), "detached");
    board.bind(role, other);
    check(board.recent(role, other).isEmpty()
        && !board.offer(role, landing, "synthetic late", null, 0, 11069, 195), "replacement mount");
    System.out.println("Board conversation ownership controls PASS");
  }
  private static void check(boolean ok, String reason) {
    if (!ok) throw new AssertionError(reason);
  }
}
""" + "final class" + BOARD.read_text(encoding="utf-8").split("final class", 1)[1],
                             encoding="utf-8")
            run = subprocess.run(["java", str(probe)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
        self.assertEqual(run.stdout.strip(), "Board conversation ownership controls PASS")
