"""Exercise the distinct optional page transition without opening actual user data."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3/CompanionPageTopology.java"

PROBE = r"""
package com.android.launcher3;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

public final class TopologyProbe {
    private static void check(boolean result, String description) {
        if (!result) throw new AssertionError(description);
    }

    public static void main(String[] args) {
        List<Long> ordinary = Arrays.asList(0L, 5L, 9L);
        check(CompanionPageTopology.claim(Arrays.asList(0L, 1000L),
                Collections.emptySet(), true, false, 0, 0) == null,
                "occupied positive ID already belongs to an ordinary page");
        check(CompanionPageTopology.claim(ordinary, Collections.singleton(1000L),
                true, false, 0, 0) == null, "orphan cell or reserved allocation collision");
        check(CompanionPageTopology.claim(Arrays.asList(0L, 0L), Collections.emptySet(),
                true, false, 0, 0) == null, "duplicate structural page");
        check(CompanionPageTopology.claim(Arrays.asList(0L, -200L, 9L), Collections.emptySet(),
                true, false, 0, 0) == null, "transient Add card must not enter durable storage");

        CompanionPageTopology.Snapshot first = CompanionPageTopology.claim(ordinary,
                Collections.emptySet(), true, true, 0, 0);
        check(first.visibleDesktop().equals(Arrays.asList(1000L, 0L, 5L, 9L))
                && first.defaultHome == 1000 && first.reveal == 1000, "donor first placement");
        check(first.legacyBackupOrder().equals(ordinary), "first role does not shift old backup indexes");
        CompanionPageTopology.Snapshot established = CompanionPageTopology.claim(ordinary,
                Collections.emptySet(), true, false, 5, -301);
        check(established.visibleDesktop().equals(Arrays.asList(0L, 5L, 9L, 1000L))
                && established.defaultHome == 5 && established.reveal == -301,
                "migration preserves existing ordinary Home and an open Services");
        CompanionPageTopology.Snapshot migratedAbsent = CompanionPageTopology.claim(ordinary,
                Collections.emptySet(), false, false, 0, -301);
        check(migratedAbsent.visibleDesktop().equals(ordinary)
                && migratedAbsent.durableOrder.contains(1000L) && migratedAbsent.reveal == -301,
                "existing absent profile remains absent and Services remains selected");

        Map<Long, List<String>> cells = new HashMap<>();
        cells.put(0L, Collections.singletonList("shortcut:owner-cell"));
        cells.put(5L, Collections.singletonList("folder:owner-cell"));
        cells.put(1000L, Arrays.asList("shortcut:0,1", "widget:701@2,2"));
        Map<Long, List<String>> before = new HashMap<>(cells);
        CompanionPageTopology.Snapshot removed = CompanionPageTopology.changeVisibility(first, first, false);
        check(!removed.present && removed.visibleDesktop().equals(ordinary)
                && removed.defaultHome == 0 && removed.reveal == 0 && removed.durableOrder.contains(1000L),
                "selected optional page falls back to ordinary structural Home while row stays parked");
        CompanionPageTopology.Snapshot cold = CompanionPageTopology.Snapshot.fromRecord(removed.revision,
                false, removed.defaultHome, removed.reveal, removed.durableOrder);
        check(removed.matches(cold) && !cold.visibleDesktop().contains(1000L), "cold absence");
        check(CompanionPageTopology.Snapshot.fromRecord(2, false, 1000, 0, cold.durableOrder) == null,
                "cold record will not bind a deleted default");
        check(CompanionPageTopology.Snapshot.fromRecord(2, false, 0, 0, ordinary) == null,
                "cannot accept a lost parking row");
        check(CompanionPageTopology.changeVisibility(cold, first, true) == null, "stale add");

        CompanionPageTopology.Snapshot added = CompanionPageTopology.changeVisibility(cold, cold, true);
        check(added.visibleDesktop().equals(Arrays.asList(0L, 5L, 9L, 1000L))
                && added.defaultHome == 0 && added.reveal == 0 && added.legacyBackupOrder().equals(ordinary),
                "explicit add goes just before the omitted Add tile, without resetting default Home");
        check(CompanionPageTopology.changeVisibility(added, cold, true) == null, "duplicate old add");
        check(CompanionPageTopology.changeVisibility(added, added, true) == null, "duplicate current add");
        check(cells.equals(before), "this planner never renames or deletes durable cell owners");

        Object oldOwner = new Object(), newOwner = new Object();
        check(!CompanionPageTopology.acceptsBind(added, first, newOwner, newOwner), "stale old generation");
        check(!CompanionPageTopology.acceptsBind(added, added, newOwner, oldOwner), "retired exact bind ticket");
        check(CompanionPageTopology.acceptsBind(added, added, newOwner, newOwner), "fresh exact bind ticket");

        CompanionPageTopology.Snapshot rearranged = CompanionPageTopology.reorderOrdinary(added, added,
                Arrays.asList(9L, 0L, 5L));
        check(rearranged.visibleDesktop().equals(Arrays.asList(9L, 0L, 5L, 1000L))
                && rearranged.legacyBackupOrder().equals(Arrays.asList(0L, 9L, 5L)),
                "reorder preserves parked role position and structural-first historic backup order");
        check(CompanionPageTopology.reorderOrdinary(rearranged, added, ordinary) == null,
                "stale positive generation cannot overwrite new rank");
        check(CompanionPageTopology.reorderOrdinary(rearranged, rearranged, Arrays.asList(0L, 5L, 6L)) == null,
                "order change cannot lose or invent an ordinary screen");
        CompanionPageTopology.Snapshot exhausted = CompanionPageTopology.Snapshot.fromRecord(
                Long.MAX_VALUE, true, 0, 0, added.durableOrder);
        check(CompanionPageTopology.changeVisibility(exhausted, exhausted, false) == null,
                "generation may not wrap");
        System.out.println("Companion topology: stable optional ID, role parking, fallback, backup ordinals and stale bind PASS");
    }
}
"""


class CompanionTopologyTest(unittest.TestCase):
    def test_donor_order_and_desktop_safety(self):
        with tempfile.TemporaryDirectory(prefix="companion-topology-") as temp:
            work = Path(temp)
            probe = work / "TopologyProbe.java"
            probe.write_text(PROBE, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                            "-target", "8", "-Xlint:all,-options", "-Werror", "-d", str(work),
                            str(SOURCE), str(probe)], check=True)
            subprocess.run(["java", "-cp", str(work), "com.android.launcher3.TopologyProbe"], check=True)


if __name__ == "__main__":
    unittest.main()
