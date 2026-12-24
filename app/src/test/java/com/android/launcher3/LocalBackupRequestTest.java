package com.android.launcher3;

import org.junit.Test;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Calendar;
import java.util.GregorianCalendar;

import static org.junit.Assert.*;

public class LocalBackupRequestTest {
    @Test public void suggestedNameKeepsOriginalLocalTimestampOrder() {
        Calendar local = new GregorianCalendar(2026, Calendar.DECEMBER, 13, 9, 8, 7);
        assertEquals("2026-12-13 09.08.07", LocalBackupRequest.suggestedName(local.getTime()));
    }

    @Test public void validNameAndMaskAreCapturedExactlyOnce() {
        LocalBackupRequest first = new LocalBackupRequest(" 留档 🌿 ", DesktopSnapshot.SETTINGS);
        assertEquals(" 留档 🌿 .mmd", first.documentTitle);
        assertEquals(DesktopSnapshot.SETTINGS, first.sections);
        assertEquals("Family.MMD",
                new LocalBackupRequest("Family.MMD", DesktopSnapshot.BOTH).documentTitle);
        int wallpaper = DesktopSnapshot.WALLPAPER;
        assertEquals(wallpaper, new LocalBackupRequest("Wallpaper", wallpaper).sections);
        for (int valid = 1; valid <= 7; valid++) {
            assertEquals(valid, new LocalBackupRequest("Managed", valid).sections);
        }
        for (int invalid : new int[]{0, 8, 9, 12, 15, 255, -1}) {
            assertThrows(IllegalArgumentException.class, () -> new LocalBackupRequest("Backup", invalid));
        }
    }

    @Test public void rejectUnsafeOrEmptyNamesRatherThanSilentlyRewritingThem() {
        for (String invalid : new String[]{null, "", " \u3000\t", "/", "\\", "line\nfeed",
                ".", "..", "\uD83E", repeat("备", 81)}) {
            assertFalse(invalid, LocalBackupRequest.validName(invalid));
        }
        assertTrue(LocalBackupRequest.validName(repeat("备", 80)));
        assertTrue(LocalBackupRequest.validName("春天 😀"));
    }

    @Test public void writeRequiresClosedVerifiedReadbackWithUnchangedSnapshotBytes() throws Exception {
        DesktopSnapshot src = new DesktopSnapshot(0x11, false).select(DesktopSnapshot.SETTINGS);
        byte[] expected = src.encode();
        ByteArrayOutputStream stored = new ByteArrayOutputStream();
        boolean[] closed = {false};
        LocalBackupRequest.export(src, () -> new OutputStream() {
            @Override public void write(int c) { stored.write(c); }
            @Override public void close() { closed[0] = true; }
        }, () -> {
            assertTrue(closed[0]);
            return new ByteArrayInputStream(stored.toByteArray());
        });
        assertArrayEquals(expected, stored.toByteArray());
        assertEquals(DesktopSnapshot.SETTINGS,
                DesktopSnapshot.read(new ByteArrayInputStream(stored.toByteArray())).sections);
    }

    @Test public void corruptDifferentUnreadableAndInterruptedDocumentsCannotSucceed() throws Exception {
        DesktopSnapshot wanted = new DesktopSnapshot(0x11, false).select(DesktopSnapshot.SETTINGS);
        DesktopSnapshot other = new DesktopSnapshot(0x22, false).select(DesktopSnapshot.SETTINGS);
        byte[] different = other.encode();
        assertThrows(IOException.class, () -> LocalBackupRequest.export(wanted,
                ByteArrayOutputStream::new, () -> new ByteArrayInputStream(different)));
        assertThrows(IOException.class, () -> LocalBackupRequest.export(wanted,
                ByteArrayOutputStream::new, () -> new ByteArrayInputStream(new byte[] {0, 1, 2})));
        assertThrows(IOException.class, () -> LocalBackupRequest.export(wanted, () -> null,
                () -> { throw new AssertionError("Must not read without writing"); }));
        assertThrows(IOException.class, () -> LocalBackupRequest.export(wanted,
                ByteArrayOutputStream::new, () -> null));
        assertThrows(IOException.class, () -> LocalBackupRequest.export(wanted, () -> new OutputStream() {
            @Override public void write(int b) throws IOException { throw new IOException("interrupted"); }
        }, () -> { throw new AssertionError("Must not report success after short write"); }));
        assertThrows(SecurityException.class, () -> LocalBackupRequest.export(wanted,
                ByteArrayOutputStream::new, () -> { throw new SecurityException("revoked"); }));
    }

    private static String repeat(String s, int n) {
        StringBuilder result = new StringBuilder();
        for (int i = 0; i < n; i++) result.append(s);
        return result.toString();
    }
}
