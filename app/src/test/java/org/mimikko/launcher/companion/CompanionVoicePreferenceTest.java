package org.mimikko.launcher.companion;

import android.content.SharedPreferences;

import org.junit.Test;

import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

public final class CompanionVoicePreferenceTest {
    private final Map<String, Boolean> values = new HashMap<>();
    private int writes;

    private SharedPreferences.Editor editor() {
        Map<String, Boolean> changes = new HashMap<>();
        return (SharedPreferences.Editor) Proxy.newProxyInstance(
                getClass().getClassLoader(), new Class<?>[] {SharedPreferences.Editor.class},
                (proxy, method, args) -> {
                    if ("putBoolean".equals(method.getName())) {
                        changes.put((String) args[0], (Boolean) args[1]);
                        return proxy;
                    }
                    if ("apply".equals(method.getName())) {
                        values.putAll(changes);
                        writes++;
                        return null;
                    }
                    throw new AssertionError(method);
                });
    }

    private SharedPreferences store() {
        return (SharedPreferences) Proxy.newProxyInstance(
                getClass().getClassLoader(), new Class<?>[] {SharedPreferences.class},
                (proxy, method, args) -> {
                    if ("getBoolean".equals(method.getName())) {
                        return values.getOrDefault(args[0], (Boolean) args[1]);
                    }
                    if ("edit".equals(method.getName())) return editor();
                    throw new AssertionError(method);
                });
    }

    @Test public void floatingAndHomeActionsUseOnePersistedBitWithoutChangingTouchChoice() {
        SharedPreferences floating = store();
        SharedPreferences home = store();
        values.put("touch_voice", false);

        assertFalse(CompanionVoicePreference.isMuted(home));
        CompanionVoicePreference.toggle(floating);
        assertTrue(CompanionVoicePreference.isMuted(home));
        assertEquals(1, writes);
        CompanionVoicePreference.setMuted(home, true);
        assertEquals(1, writes);
        CompanionVoicePreference.setMuted(home, false);
        assertFalse(CompanionVoicePreference.isMuted(floating));
        assertEquals(2, writes);
        assertFalse(values.get("touch_voice"));
        assertTrue(CompanionVoicePreference.affectsMaster("muted"));
        assertTrue(CompanionVoicePreference.affectsMaster(null));
        assertFalse(CompanionVoicePreference.affectsMaster("touch_voice"));
    }
}
