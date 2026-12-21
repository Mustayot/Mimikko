package com.android.launcher3;

import java.util.*;
import org.junit.Test;

import static org.junit.Assert.*;

public class ShortcutProjectionTest {
    private ShortcutProjection.Activity<String> app(long serial, String pkg, String cls,
            boolean current, String value) {
        return new ShortcutProjection.Activity<>(serial + ":" + pkg + "/" + cls, pkg, current, value);
    }

    private ShortcutSelection selection(ShortcutSelection.Pin... pins) {
        return ShortcutSelection.read(null, Arrays.asList(pins));
    }

    @Test public void noInstalledAppsDoesNotInventVendorTiles() {
        ShortcutProjection<String> none = new ShortcutProjection<>(Collections.emptyList());
        ShortcutSelection initial = ShortcutSelection.read(null, ShortcutPresets.defaults());
        List<ShortcutProjection.Item<String>> visible = none.pinned(initial);
        assertEquals(4, visible.size());
        assertEquals("today_bangumi", visible.get(0).preset.id);
        assertEquals(ShortcutPresets.Local.TODAY_BANGUMI, visible.get(0).preset.local);
        assertNull(visible.get(0).activity);
        assertEquals("shouer_broadcast", visible.get(1).preset.id);
        assertEquals(ShortcutPresets.Local.BROADCAST, visible.get(1).preset.local);
        assertNull(visible.get(1).activity);
        assertEquals("wallpaper", visible.get(2).preset.id);
        assertEquals(ShortcutPresets.Local.WALLPAPER, visible.get(2).preset.local);
        assertNull(visible.get(2).activity);
        assertEquals("schedule", visible.get(3).preset.id);
        assertEquals(ShortcutPresets.Local.TASKS, visible.get(3).preset.local);
        assertEquals(ShortcutPresets.Local.BANGUMI, ShortcutPresets.get("bangumi").local);
    }

    @Test public void defaultsUseExactAliasesInRecoveredOrderAndNeverLookalikePackages() {
        String qq = "com.tencent.mobileqq";
        String music = "com.netease.cloudmusic";
        ShortcutProjection<String> projection = new ShortcutProjection<>(Arrays.asList(
                app(1, music, "Player", true, "music"),
                app(4, qq, "OtherProfile", false, "work"),
                app(1, "com.android.settings.clone", "Settings", true, "lookalike"),
                app(1, "com.tencent.qqlite", "Mini", true, "secondary"),
                app(1, qq, "Main", true, "main")));
        List<ShortcutProjection.Item<String>> visible = projection.pinned(
                ShortcutSelection.read(null, ShortcutPresets.defaults()));
        assertEquals(6, visible.size());
        assertEquals("today_bangumi", visible.get(0).preset.id);
        assertEquals("shouer_broadcast", visible.get(1).preset.id);
        assertEquals("wallpaper", visible.get(2).preset.id);
        assertEquals("schedule", visible.get(3).preset.id);
        assertEquals("main", visible.get(4).activity.value);
        assertEquals("music", visible.get(5).activity.value);
    }

    @Test public void ambiguousDefaultMustBeExplicitRatherThanGuessAnotherComponentOrProfile() {
        String qq = "com.tencent.mobileqq";
        ShortcutProjection.Activity<String> first = app(1, qq, "Main", true, "main");
        ShortcutProjection.Activity<String> second = app(1, qq, "Second", true, "second");
        ShortcutProjection.Activity<String> managed = app(2, qq, "Main", false, "work");
        ShortcutProjection<String> projection = new ShortcutProjection<>(Arrays.asList(first, second, managed));
        assertTrue(projection.pinned(selection(ShortcutSelection.Pin.preset("qq"))).isEmpty());
        List<ShortcutProjection.Item<String>> exact = projection.pinned(
                selection(ShortcutSelection.Pin.exact("qq", managed.key)));
        assertEquals(1, exact.size());
        assertEquals("work", exact.get(0).activity.value);
        assertTrue(new ShortcutProjection<>(Collections.singletonList(managed))
                .pinned(selection(ShortcutSelection.Pin.preset("qq"))).isEmpty());
    }

    @Test public void staleOrHiddenSelectionNeverLaunchesReplacementAndCanRecoverExactTarget() {
        String pkg = "com.tencent.mm";
        ShortcutProjection.Activity<String> target = app(1, pkg, "Main", true, "first");
        ShortcutProjection.Activity<String> changed = app(1, pkg, "Other", true, "wrong target");
        ShortcutSelection state = selection(ShortcutSelection.Pin.preset("weixin"));
        ShortcutProjection<String> initial = new ShortcutProjection<>(Collections.singletonList(target));
        ShortcutProjection.Item<String> clicked = initial.pinned(state).get(0);
        ShortcutProjection<String> missing = new ShortcutProjection<>(Collections.emptyList());
        ShortcutProjection<String> replacement = new ShortcutProjection<>(Collections.singletonList(changed));
        assertNull(missing.stillPinned(state, clicked));
        assertNull(replacement.stillPinned(state, clicked));
        assertNull(replacement.stillAvailable(clicked));
        assertTrue(state.pin(clicked.explicitPin()));
        assertTrue(replacement.pinned(state).isEmpty());
        assertEquals("first", initial.stillPinned(state, clicked).activity.value);
    }

    @Test public void forgedIdentityAndExactPinOutsideItsPresetDoNotResolve() {
        ShortcutProjection.Activity<String> forged = new ShortcutProjection.Activity<>(
                "1:com.tencent.mobileqq.clone/Main", "com.tencent.mobileqq", true, "forged");
        ShortcutProjection.Activity<String> other = app(1, "com.tencent.mm", "Main", true, "other");
        ShortcutProjection<String> projection = new ShortcutProjection<>(Arrays.asList(forged, other));
        assertTrue(projection.pinned(selection(ShortcutSelection.Pin.exact("qq", other.key),
                ShortcutSelection.Pin.exact("wallpaper", other.key),
                ShortcutSelection.Pin.exact("schedule", other.key),
                ShortcutSelection.Pin.exact("shouer_broadcast", other.key),
                ShortcutSelection.Pin.preset("unknown")))
                .isEmpty());
        assertTrue(projection.pinned(selection(ShortcutSelection.Pin.preset("qq"))).isEmpty());
    }
}
