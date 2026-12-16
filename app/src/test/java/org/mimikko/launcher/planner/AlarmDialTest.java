package org.mimikko.launcher.planner;

import static org.junit.Assert.*;
import org.junit.Test;

public class AlarmDialTest {
    @Test public void oneLinearTurnPerMinuteWithContinuousWrap() {
        AlarmDial dial = new AlarmDial();
        assertEquals(480, dial.lines.length);
        for (int quarter = 0; quarter <= 4; quarter++) {
            dial.frame(quarter * 15000L);
            double angle = quarter * Math.PI / 2;
            assertEquals(92.5 * Math.sin(angle), dial.dotX, .001);
            assertEquals(-92.5 * Math.cos(angle), dial.dotY, .001);
            int peak = (quarter % 4) * 30;
            for (int tick = 0; tick < 120; tick++) {
                int i = 4 * tick;
                double radius = Math.hypot(dial.lines[i], dial.lines[i + 1]);
                double end = Math.hypot(dial.lines[i + 2], dial.lines[i + 3]);
                assertEquals(104.5, radius, .001);
                assertTrue(end >= 118.49 && end <= 129.01);
                int distance = Math.abs(peak - tick);
                if (distance == 0) assertEquals(129, end, .001);
                if (Math.min(distance, 120 - distance) >= 7) assertEquals(118.5, end, .001);
            }
        }
        dial.frame(59750L);
        assertEquals(104.5 + 14 * (1.75 + 1.6827) / 2, -dial.lines[3], .001);
    }

    @Test public void timeKeepsPriorityOverDecoration() {
        assertTrue(AlarmDial.fits(150, 65, 1));
        assertFalse(AlarmDial.fits(190, 60, 1));
        assertFalse(AlarmDial.fits(150, 65, .8f));
        assertTrue(AlarmDial.fits(300, 130, 2));
    }
}
