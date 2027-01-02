package com.android.launcher3;

import android.content.SharedPreferences;

import org.junit.Test;

import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

import static org.junit.Assert.*;

public class HomeMenuPreferencesTest {
    private final Map<String, Object> data = new HashMap<>();
    private int writes;
    private DesktopSnapshot.Options options = DesktopSnapshot.Options.EMPTY;
    private static final int VERSION = DesktopSnapshot.Options.MENU_VERSION;
    private static final int SPEED = DesktopSnapshot.Options.MENU_SPEED;
    private static final int LABELS = DesktopSnapshot.Options.MENU_LABELS;

    private HomeMenuPreferences open() {
        return new HomeMenuPreferences(prefs, () -> options, (field, before, value) -> {
            int fallback = field == SPEED ? 0 : 1;
            if (options.value(field, fallback) != before || value == before
                    || (field != VERSION && options.value(VERSION, 1) != 1)) return false;
            options=options.with(field,value);
            writes++;
            return true;
        });
    }

    private final SharedPreferences prefs = (SharedPreferences) Proxy.newProxyInstance(
            SharedPreferences.class.getClassLoader(), new Class<?>[]{SharedPreferences.class},
            (proxy, method, args) -> {
                switch (method.getName()) {
                    case "getInt":
                        return (Integer) data.getOrDefault(args[0], args[1]);
                    case "getBoolean":
                        return (Boolean) data.getOrDefault(args[0], args[1]);
                    case "edit":
                        return Proxy.newProxyInstance(SharedPreferences.Editor.class.getClassLoader(),
                                new Class<?>[]{SharedPreferences.Editor.class}, (editor, write, values) -> {
                                    switch (write.getName()) {
                                        case "putInt":
                                        case "putBoolean":
                                            data.put((String) values[0], values[1]);
                                            return editor;
                                        case "apply":
                                            writes++;
                                            return null;
                                        default:
                                            throw new AssertionError(write.getName());
                                    }
                                });
                    default:
                        throw new AssertionError(method.getName());
                }
            });

    @Test public void newMenuDefaultsToVisibleLabelsAndNormalSpeed() {
        HomeMenuPreferences state = open();
        assertTrue(state.hasShortcutOptions());
        assertTrue(state.showsLabels());
        assertEquals(0, state.speed());
        assertTrue(data.isEmpty());
        assertEquals(0, options.mask);
    }

    @Test public void oldModeHidesAndCannotMutateNewSettings() {
        HomeMenuPreferences state = open();
        state.setLabels(false);
        state.choose(HomeMenuPreferences.Pick.SPEED,0,2);
        state.choose(HomeMenuPreferences.Pick.VERSION,1,0);
        HomeMenuPreferences old = open();
        assertFalse(old.hasShortcutOptions());
        assertTrue(old.showsLabels());
        assertEquals(0, old.speed());
        old.setLabels(true);
        old.choose(HomeMenuPreferences.Pick.SPEED,0,1);

        old.choose(HomeMenuPreferences.Pick.VERSION,0,1);
        HomeMenuPreferences reopened = open();
        assertTrue(reopened.hasShortcutOptions());
        assertFalse(reopened.showsLabels());
        assertEquals(2, reopened.speed());
    }

    @Test public void outOfRangeAndWrongTypesKeepSafeCurrentDefaults() {
        HomeMenuPreferences state = open();
        state.choose(HomeMenuPreferences.Pick.SPEED,0,-1);
        state.choose(HomeMenuPreferences.Pick.SPEED,0,3);
        assertEquals(0, options.mask);
        // Invalid or unreadable native fields are omitted from the visual option projection.
        options=DesktopSnapshot.Options.EMPTY;
        assertTrue(state.hasShortcutOptions());
        assertTrue(state.showsLabels());
        assertEquals(0, state.speed());
    }

    @Test public void originalCurrentVersionClosesButCurrentSpeedStaysOpen() {
        HomeMenuPreferences state = open();
        assertEquals(HomeMenuPreferences.Result.CLOSE,
                state.choose(HomeMenuPreferences.Pick.VERSION, 1, 1));
        assertEquals(HomeMenuPreferences.Result.KEEP,
                state.choose(HomeMenuPreferences.Pick.SPEED, 0, 0));
        assertEquals(0, writes);
        assertTrue(data.isEmpty());
    }

    @Test public void acceptedPicksWriteOnceAndOldPreservesNewValues() {
        HomeMenuPreferences state = open();
        assertEquals(HomeMenuPreferences.Result.CHANGED,
                state.choose(HomeMenuPreferences.Pick.SPEED, 0, 2));
        state.setLabels(false);
        assertEquals(HomeMenuPreferences.Result.CHANGED,
                state.choose(HomeMenuPreferences.Pick.VERSION, 1, 0));
        assertFalse(state.hasShortcutOptions());
        assertEquals(HomeMenuPreferences.Result.CLOSE,
                state.choose(HomeMenuPreferences.Pick.SPEED, 2, 1));
        assertEquals(3, writes);
        assertEquals(HomeMenuPreferences.Result.CHANGED,
                state.choose(HomeMenuPreferences.Pick.VERSION, 0, 1));
        assertEquals(2, state.speed());
        assertFalse(state.showsLabels());
        assertEquals(4, writes);
    }

    @Test public void rejectedOrSupersededRowsNeverPublish() {
        HomeMenuPreferences state = open();
        assertEquals(HomeMenuPreferences.Result.KEEP,
                state.choose(HomeMenuPreferences.Pick.VERSION, 1, 2));
        assertEquals(HomeMenuPreferences.Result.KEEP,
                state.choose(HomeMenuPreferences.Pick.SPEED, 0, -1));
        assertEquals(0, writes);
        state.choose(HomeMenuPreferences.Pick.SPEED,0,1);
        assertEquals(HomeMenuPreferences.Result.CLOSE,
                state.choose(HomeMenuPreferences.Pick.SPEED, 0, 2));
        state.choose(HomeMenuPreferences.Pick.VERSION,1,0);
        assertEquals(HomeMenuPreferences.Result.CLOSE,
                state.choose(HomeMenuPreferences.Pick.VERSION, 1, 1));
        assertEquals(2, writes);
        assertEquals(HomeMenuVersion.QUICK, state.version());
    }
}
