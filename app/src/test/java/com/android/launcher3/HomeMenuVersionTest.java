package com.android.launcher3;

import static com.android.launcher3.HomeMenuVersion.QUICK;
import static com.android.launcher3.HomeMenuVersion.SHORTCUT;
import static org.junit.Assert.*;

import android.content.SharedPreferences;

import org.junit.Test;

import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

public final class HomeMenuVersionTest {
    @Test public void absentDoesNotSeedAndVersionReopensWithinOneStore() {
        Map<String, Object> disk = new HashMap<>();
        assertSame(SHORTCUT, HomeMenuVersion.read(open(disk)));
        assertTrue(disk.isEmpty());
        assertEquals(4, SHORTCUT.columns);
        assertEquals(1, QUICK.columns);

        QUICK.save(open(disk));
        assertSame(QUICK, HomeMenuVersion.read(open(new HashMap<>(disk))));
        assertSame(SHORTCUT, HomeMenuVersion.read(open(new HashMap<>())));
        assertEquals(1, disk.size());
        assertTrue(disk.containsValue(0));
        SHORTCUT.save(open(disk));
        assertSame(SHORTCUT, HomeMenuVersion.read(open(new HashMap<>(disk))));
        assertEquals(1, disk.size());
        assertTrue(disk.containsValue(1));
    }

    @Test public void nonOneIntegerIsQuickButWrongStorageTypeCannotCrashHome() {
        Map<String, Object> disk = new HashMap<>();
        QUICK.save(open(disk));
        disk.replaceAll((key, old) -> 7);
        assertSame(QUICK, HomeMenuVersion.read(open(disk)));
        disk.replaceAll((key, old) -> "bad");
        assertSame(SHORTCUT, HomeMenuVersion.read(open(disk)));
        assertTrue(disk.containsValue("bad"));
    }

    // Rebuild both interfaces each time. Only apply writes through to the fake disk.
    private static SharedPreferences open(Map<String, Object> disk) {
        Map<String, Object> changes = new HashMap<>();
        ClassLoader loader = HomeMenuVersionTest.class.getClassLoader();
        return (SharedPreferences) Proxy.newProxyInstance(loader, new Class<?>[]{SharedPreferences.class},
                (prefs, method, args) -> {
                    if ("getInt".equals(method.getName())) {
                        return (int) disk.getOrDefault(args[0], args[1]);
                    }
                    if (!"edit".equals(method.getName())) throw new AssertionError(method);
                    return Proxy.newProxyInstance(loader, new Class<?>[]{SharedPreferences.Editor.class},
                            (editor, call, values) -> {
                                if ("putInt".equals(call.getName())) {
                                    changes.put((String) values[0], values[1]);
                                    return editor;
                                }
                                if (!"apply".equals(call.getName())) throw new AssertionError(call);
                                disk.putAll(changes);
                                return null;
                            });
                });
    }
}
