package org.mimikko.launcher;

import org.junit.Test;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static org.junit.Assert.*;

public final class HomeChoiceTest {
    @Test public void successfulRoleLaunchExpectsOwnResultAndSkipsSettings() {
        List<Integer> launches = new ArrayList<>();
        assertTrue(HomeChoice.launchForResult(code -> {
            launches.add(code);
            return true;
        }, code -> fail("A successful role launch must not open Settings")));
        assertEquals(Arrays.asList(46), launches);
        assertTrue(HomeChoice.handles(launches.get(0)));
        // None of Launcher3's shortcut, widget, wallpaper or permission codes belong here.
        for (int code : new int[]{-1, 0, 1, 5, 10, 11, 14, 45, 47, 100}) {
            assertFalse(HomeChoice.handles(code));
        }
    }

    @Test public void ineligibleOrRejectedRoleLaunchFallsBackWithSameResultCode() {
        for (boolean rejected : new boolean[]{false, true}) {
            List<Integer> launches = new ArrayList<>();
            assertTrue(HomeChoice.launchForResult(code -> {
                launches.add(code);
                if (rejected) throw new SecurityException("Unavailable role UI");
                return false;
            }, launches::add));
            assertEquals(Arrays.asList(46, 46), launches);
        }
    }

    @Test public void neitherLaunchAvailableReportsFailure() {
        assertFalse(HomeChoice.launchForResult(code -> false, code -> {
            throw new SecurityException("Unavailable Settings");
        }));
    }
}
