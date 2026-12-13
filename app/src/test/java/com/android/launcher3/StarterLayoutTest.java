package com.android.launcher3;

import static org.junit.Assert.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

import org.junit.Test;

public class StarterLayoutTest {
    @Test public void componentIdentityAndOrderWinOverPackageAndListingOrder() {
        Map<String, Boolean> visible = new LinkedHashMap<>();
        visible.put("com.tencent.mm/different.Launcher", false);
        visible.put("com.tencent.mobileqq/other.Activity", false);
        visible.put("new.pkg/com.tencent.mm.ui.LauncherUI", false);
        visible.put("tv.danmaku.bili/tv.danmaku.bili.ui.splash.SplashActivity", false);
        StarterLayout layout = StarterLayout.resolve(42, 5, 2, visible, role -> null,
                pkg -> pkg.equals("com.tencent.mm") ? "new.pkg" : null);
        assertEquals(2, layout.groups.size());
        assertEquals(0, layout.groups.get(0).position);
        assertEquals(2, layout.groups.get(1).position);
        assertEquals(Arrays.asList("new.pkg/com.tencent.mm.ui.LauncherUI"),
                layout.groups.get(1).members);
        assertFalse(layout.groups.get(1).needsFolder());
    }

    @Test public void presetsRetainOriginalTitlesAndSystemAppsWaitForPlacement() {
        Map<String, Boolean> visible = new LinkedHashMap<>();
        visible.put("system/a", true);
        visible.put("other/b", false);
        visible.put("system/c", true);
        for (String[] group : ClassicPresets.GROUPS) {
            for (int i = group.length - 1; i >= 0; i--) visible.put(group[i], true);
        }
        assertEquals(119 + 3, visible.size());
        StarterLayout layout = StarterLayout.resolve(0, 5, 2, visible, role -> null, pkg -> null);
        int[] sizes = {21, 27, 8, 2, 13, 20, 17, 11};
        assertEquals(sizes.length, layout.groups.size());
        for (int i = 0; i < sizes.length; i++) {
            StarterLayout.Group group = layout.groups.get(i);
            assertEquals(sizes[i], group.members.size());
            assertEquals(i, group.position);
            assertTrue(group.needsFolder());
            assertEquals(Arrays.asList(ClassicPresets.GROUPS[i]), group.members);
        }
        assertEquals(8, layout.system.position);
        assertEquals(Arrays.asList("system/a", "system/c"), layout.system.members);
    }

    @Test public void onlyTheSystemSingletonStartsAsAFolder() {
        Map<String, Boolean> visible = new LinkedHashMap<>();
        visible.put(ClassicPresets.GROUPS[2][0], true);
        visible.put("system/a", true);
        StarterLayout layout = StarterLayout.resolve(0, 5, 2, visible, role -> null, pkg -> null);
        assertEquals(1, layout.groups.size());
        assertFalse(layout.groups.get(0).needsFolder());
        assertEquals(Arrays.asList("system/a"), layout.system.members);
        assertTrue(layout.system.needsFolder());
    }

    private static StarterLayout dock(int slots, int drawer, String missing) {
        Map<String, Boolean> visible = new LinkedHashMap<>();
        for (StarterLayout.Role role : StarterLayout.Role.values()) {
            if (!role.name().equals(missing)) visible.put(role.name(), true);
        }
        return StarterLayout.resolve(0, slots, drawer, visible, Enum::name, pkg -> null);
    }

    @Test public void phoneAndTabletDockReserveDrawerAndKeepGaps() {
        StarterLayout phone = dock(5, 2, "MESSAGES");
        assertEquals(Arrays.asList(0, 3, 4), new ArrayList<>(phone.dock.keySet()));
        assertEquals(Arrays.asList("DIAL", "BROWSER", "CAMERA"), new ArrayList<>(phone.dock.values()));
        assertEquals(Arrays.asList("EMAIL", "MUSIC", "GALLERY"), phone.system.members);
        StarterLayout tablet = dock(7, 3, null);
        assertEquals(Arrays.asList(0, 1, 2, 4, 5, 6), new ArrayList<>(tablet.dock.keySet()));
        assertEquals(Arrays.asList("MESSAGES", "EMAIL", "BROWSER", "MUSIC", "GALLERY", "CAMERA"),
                new ArrayList<>(tablet.dock.values()));
        assertTrue(dock(3, 1, null).dock.isEmpty());
        assertTrue(dock(5, 1, null).dock.isEmpty());
    }

    @Test public void preferResolvedActivityOtherwiseRequireExactlyOneSystemHandler() {
        Map<String, Boolean> candidates = new LinkedHashMap<>();
        candidates.put("a", false);
        assertNull(StarterLayout.chooseHandler(null, candidates));
        candidates.put("b", true);
        assertEquals("b", StarterLayout.chooseHandler("chooser", candidates));
        candidates.put("c", true);
        assertNull(StarterLayout.chooseHandler("chooser", candidates));
        assertEquals("a", StarterLayout.chooseHandler("a", candidates));
    }
}
