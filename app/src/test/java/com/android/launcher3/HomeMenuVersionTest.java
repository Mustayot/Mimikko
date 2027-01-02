package com.android.launcher3;

import static com.android.launcher3.HomeMenuVersion.QUICK;
import static com.android.launcher3.HomeMenuVersion.SHORTCUT;
import static org.junit.Assert.*;

import org.junit.Test;

public final class HomeMenuVersionTest {
    @Test public void absentDoesNotSeedAndVersionReopensWithinOneStore() throws Exception {
        int field = DesktopSnapshot.Options.MENU_VERSION;
        DesktopSnapshot.Options absent = DesktopSnapshot.Options.EMPTY;
        assertSame(SHORTCUT, HomeMenuVersion.fromValue(absent.value(field, 1)));
        assertEquals(0, absent.mask);
        assertEquals(4, SHORTCUT.columns);
        assertEquals(1, QUICK.columns);

        for (int value : new int[]{0,1}) {
            DesktopSnapshot original = new DesktopSnapshot(0,false,absent.with(field,value))
                    .select(DesktopSnapshot.SETTINGS);
            DesktopSnapshot reopened = DesktopSnapshot.read(new java.io.ByteArrayInputStream(original.encode()));
            assertSame(value == 0 ? QUICK : SHORTCUT, HomeMenuVersion.fromValue(reopened.options.value(field,1)));
            assertEquals(field,reopened.options.mask);
        }
    }

    @Test public void nonOneIntegerIsQuickButWrongStorageTypeCannotCrashHome() {
        assertSame(QUICK,HomeMenuVersion.fromValue(7));
        // An unavailable or malformed typed field is absent from the rendered option projection.
        assertSame(SHORTCUT,HomeMenuVersion.fromValue(DesktopSnapshot.Options.EMPTY.value(
                DesktopSnapshot.Options.MENU_VERSION,1)));
        try {
            DesktopSnapshot.Options.EMPTY.with(DesktopSnapshot.Options.MENU_VERSION,7);
            fail("unsupported wire value admitted");
        } catch (IllegalArgumentException expected) { }
    }
}
