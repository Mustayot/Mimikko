"""Test the production Workspace scroll-to-marker projection with JDK host doubles."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3/pageindicators/WorkspaceMarkerTravel.java"

PROBE = r"""
package com.android.launcher3.pageindicators;

final class MarkerTravelProbe {
    static int tested;
    static void run(float expected, int current, boolean rdf, boolean ready,
            int scroll, int[] offsets, long... ids) {
        float actual = WorkspaceMarkerTravel.sample(ids.length, current, rdf, ready, scroll,
                i -> ids[i], i -> offsets[i]);
        if (actual != expected) {
            throw new AssertionError("case " + (tested + 1) + ": " + actual + " != " + expected);
        }
        tested++;
    }

    public static void main(String[] args) {
        int[] ltr = {0, 300, 700, 1200};
        long[] mapped = {-301, 0, 4, 7};
        run(-1,1,false,true,0,ltr,mapped);
        run(-1,1,false,true,150,ltr,mapped);
        run(-1,1,false,true,270,ltr,mapped);
        run(0,1,false,true,271,ltr,mapped);
        run(0,1,false,true,300,ltr,mapped);
        run(0,1,false,true,339,ltr,mapped);
        run(.5f,1,false,true,340,ltr,mapped);
        run(.5f,1,false,true,660,ltr,mapped);
        run(1,1,false,true,661,ltr,mapped);
        run(1,1,false,true,700,ltr,mapped);
        run(1.5f,1,false,true,950,ltr,mapped); // unequal span on a live multi-page move
        run(2,1,false,true,1200,ltr,mapped);
        run(2,1,false,true,1300,ltr,mapped);
        run(.5f,2,false,true,450,ltr,mapped); // reversed from the far page
        run(0,2,false,true,300,ltr,mapped); // returned to actual first desktop
        run(-1,2,false,true,-1,ltr,mapped);
        int[] rtl = {1200, 900, 500, 0};
        run(-1,1,true,true,1000,rtl,mapped);
        run(0,1,true,true,900,rtl,mapped);
        run(.5f,1,true,true,700,rtl,mapped);
        run(1,1,true,true,500,rtl,mapped);
        run(0,0,false,true,0,new int[]{0,250},0,9); // no Services
        run(-1,0,false,true,0,new int[]{0},-301); // Services only
        run(0,0,false,true,0,new int[]{0},42);
        run(-1,0,false,true,0,new int[]{});
        run(-1,1,false,true,300,new int[]{0,250,500},42,-200,96);
        run(-1,0,false,true,475,new int[]{0,250,500},42,-200,96);
        run(1,0,false,true,476,new int[]{0,250,500},42,-200,96);
        run(1,2,false,false,150,ltr,mapped);
        run(1,2,false,true,150,new int[]{0,300,300,1200},mapped);
        run(1,2,true,true,150,ltr,mapped);
        run(.5f,0,false,true,0,new int[]{Integer.MIN_VALUE,Integer.MAX_VALUE},800,801);
        System.out.println(tested + " exact page-travel controls passed");
    }
}
"""


class WorkspaceMarkerTravelTest(unittest.TestCase):
    def test_native_scroll_phases(self):
        with tempfile.TemporaryDirectory() as out:
            path = Path(out) / "MarkerTravelProbe.java"
            path.write_text(PROBE, encoding="utf-8")
            subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", out,
                 str(JAVA), str(path)], check=True, timeout=30,
            )
            result = subprocess.check_output(
                ["java", "-cp", out, "com.android.launcher3.pageindicators.MarkerTravelProbe"],
                text=True, timeout=30,
            )
            self.assertIn("31 exact page-travel controls passed", result)
