package org.mimikko.launcher.assistant;

import static org.junit.Assert.assertEquals;
import org.junit.Test;

public class WelcomeTimeTest {
    @Test public void defaultGreetingUsesTheSixResourcePeriodsInLocalTime() {
        int[] periods = {0, 0, 0, 0, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5};
        for (int hour = 0; hour < periods.length; hour++) {
            assertEquals("hour " + hour, periods[hour], WelcomeTime.period(hour));
        }
    }

    @Test public void welcomeReturnsToTheDateAfterDetachedTime() {
        assertEquals(5000, WelcomeTime.remaining(0));
        assertEquals(1, WelcomeTime.remaining(4999));
        assertEquals(0, WelcomeTime.remaining(5000));
        assertEquals(0, WelcomeTime.remaining(6000));
    }
}
