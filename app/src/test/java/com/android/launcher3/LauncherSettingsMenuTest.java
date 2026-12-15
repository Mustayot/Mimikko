package com.android.launcher3;

import org.junit.Test;

import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

import static com.android.launcher3.LauncherSettingsMenu.Action.*;
import static com.android.launcher3.LauncherSettingsMenu.Section.*;
import static com.android.launcher3.LauncherSettingsMenu.actionsIn;
import static org.junit.Assert.*;

public class LauncherSettingsMenuTest {
    @Test public void supportedHomeRowsKeepTheirRelativeOrderFromM150() {
        assertEquals(Arrays.asList(ICON_PACK, ICON_CACHE, ICONS, DOCK, DRAWER, SCROLL, SHORTCUTS,
                EYE_COMFORT), actionsIn(HOME));
    }

    @Test public void systemAndApplicationAreSeparateFromMaintainedUtilityFooter() {
        assertEquals(Arrays.asList(DEFAULT_HOME, BACKUPS, LAB), actionsIn(SYSTEM));
        assertEquals(Arrays.asList(APP_INFO, ABOUT), actionsIn(APP));
        assertEquals(Collections.singletonList(TOOLS), actionsIn(FOOTER));
        assertEquals(0, FOOTER.title);
    }

    @Test public void originalRowsHaveDistinctSummariesAndArtworkButTheLocalFooterDoesNot() {
        Set<Integer> summaries = new HashSet<>();
        Set<Integer> icons = new HashSet<>();
        for (LauncherSettingsMenu.Action action : LauncherSettingsMenu.Action.values()) {
            if (action == TOOLS) continue;
            assertNotEquals(0, action.summary);
            assertNotEquals(0, action.icon);
            assertTrue(summaries.add(action.summary));
            assertTrue(icons.add(action.icon));
        }
        assertEquals(0, TOOLS.summary);
        assertEquals(0, TOOLS.icon);
    }

    @Test public void everyFocusableDestinationHasDistinctStableIdAndANamedLabel() {
        Set<Integer> ids = new HashSet<>();
        for (LauncherSettingsMenu.Action action : LauncherSettingsMenu.Action.values()) {
            assertNotEquals(0, action.viewId);
            assertTrue(ids.add(action.viewId));
            assertNotEquals(0, action.label);
        }
        assertFalse(ids.contains(R.id.launcher_settings_scroll_area));
    }
}
