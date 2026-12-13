package org.mimikko.launcher;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public final class GuideFormTest {
    @Test public void centerTheControlNotTheCombinedBlock() {
        // et: 3 x 29 dp with only two gaps. ey: 2 x 29 dp with one gap.
        assertEquals(221, GuideForm.controlTop(560, 3 * 29 + 2 * 15, 20, 15));
        assertEquals(246, GuideForm.controlTop(560, 2 * 29 + 10, 42, 15));
        assertEquals(220, GuideForm.controlTop(560, 120, 20, 10));
        assertEquals(267, GuideForm.controlTop(560, 25, 20, 15));
    }

    @Test public void titleAlignsWithFieldButRuleAlignsWithConfirmationPanel() {
        assertEquals(109, GuideForm.titleLeft(360, 128, 115, 6));
        assertEquals(70, GuideForm.titleLeft(360, 128, 70, 0));
        assertEquals(12, GuideForm.titleLeft(240, 228, 55, 6));
        assertEquals(0, GuideForm.titleLeft(180, 180, 25, 6));
    }

    @Test public void measuredTitleStaysAboveControlWhenViewportIsShort() {
        for (int title : new int[]{18, 40, 72, 125}) {
            for (int control : new int[]{25, 68, 117, 120, 162}) {
                int minimum = title + 15 + control;
                for (int height = minimum; height < minimum + 500; height++) {
                    int top = GuideForm.controlTop(height, control, title, 15);
                    assertTrue(top - title - 15 >= 0);
                    assertTrue(top + control <= height);
                    if (height >= minimum + title + 15) {
                        assertEquals((height - control) / 2, top);
                    }
                }
            }
        }
    }
}
