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
        HomeMenuPreferences state = new HomeMenuPreferences(prefs);
        assertTrue(state.hasShortcutOptions());
        assertTrue(state.showsLabels());
        assertEquals(0, state.speed());
        assertTrue(data.isEmpty());
    }

    @Test public void oldModeHidesAndCannotMutateNewSettings() {
        HomeMenuPreferences state = new HomeMenuPreferences(prefs);
        state.setLabels(false);
        state.setSpeed(2);
        HomeMenuVersion.QUICK.save(prefs);
        HomeMenuPreferences old = new HomeMenuPreferences(prefs);
        assertFalse(old.hasShortcutOptions());
        assertTrue(old.showsLabels());
        assertEquals(0, old.speed());
        old.setLabels(true);
        old.setSpeed(1);

        HomeMenuVersion.SHORTCUT.save(prefs);
        HomeMenuPreferences reopened = new HomeMenuPreferences(prefs);
        assertTrue(reopened.hasShortcutOptions());
        assertFalse(reopened.showsLabels());
        assertEquals(2, reopened.speed());
    }

    @Test public void outOfRangeAndWrongTypesKeepSafeCurrentDefaults() {
        HomeMenuPreferences state = new HomeMenuPreferences(prefs);
        state.setSpeed(-1);
        state.setSpeed(3);
        assertTrue(data.isEmpty());
        data.put("home.menu.speed.v1", 100);
        assertEquals(0, state.speed());
        data.put("home.menu.speed.v1", "bad");
        data.put("home.menu.labels.v1", "bad");
        data.put("home.menu.version.v1", "bad");
        assertTrue(state.hasShortcutOptions());
        assertTrue(state.showsLabels());
        assertEquals(0, state.speed());
    }

    @Test public void originalCurrentVersionClosesButCurrentSpeedStaysOpen() {
        HomeMenuPreferences state = new HomeMenuPreferences(prefs);
        assertEquals(HomeMenuPreferences.Result.CLOSE,
                state.choose(HomeMenuPreferences.Pick.VERSION, 1, 1));
        assertEquals(HomeMenuPreferences.Result.KEEP,
                state.choose(HomeMenuPreferences.Pick.SPEED, 0, 0));
        assertEquals(0, writes);
        assertTrue(data.isEmpty());
    }

    @Test public void acceptedPicksWriteOnceAndOldPreservesNewValues() {
        HomeMenuPreferences state = new HomeMenuPreferences(prefs);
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
        HomeMenuPreferences state = new HomeMenuPreferences(prefs);
        assertEquals(HomeMenuPreferences.Result.KEEP,
                state.choose(HomeMenuPreferences.Pick.VERSION, 1, 2));
        assertEquals(HomeMenuPreferences.Result.KEEP,
                state.choose(HomeMenuPreferences.Pick.SPEED, 0, -1));
        assertEquals(0, writes);
        state.setSpeed(1);
        assertEquals(HomeMenuPreferences.Result.CLOSE,
                state.choose(HomeMenuPreferences.Pick.SPEED, 0, 2));
        HomeMenuVersion.QUICK.save(prefs);
        assertEquals(HomeMenuPreferences.Result.CLOSE,
                state.choose(HomeMenuPreferences.Pick.VERSION, 1, 1));
        assertEquals(2, writes);
        assertEquals(HomeMenuVersion.QUICK, state.version());
    }
}
