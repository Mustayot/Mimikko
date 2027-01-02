package com.android.launcher3;

import static org.junit.Assert.*;

import com.android.launcher3.DesktopSnapshot.Spot;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Collections;

import org.junit.Test;

public class DesktopSnapshotTest {
    private DesktopSnapshot sample() throws IOException {
        DesktopSnapshot snapshot = new DesktopSnapshot(205, true);
        snapshot.add(new Spot("test.alpha/One", -1, 2, 0));
        snapshot.add(new Spot("test.beta/Two", 3, 4, 2));
        return snapshot;
    }

    @Test public void fixedRecordsRoundTripWithoutRawIdentifier() throws Exception {
        byte[] data = sample().encode();
        assertFalse(new String(data, StandardCharsets.ISO_8859_1).contains("test.alpha"));
        DesktopSnapshot copy = DesktopSnapshot.read(new ByteArrayInputStream(data));
        assertTrue(copy.needsWidgets);
        assertEquals(205, copy.flags);
        assertEquals(2, copy.spots.size());
        assertArrayEquals(data, copy.encode());
    }

    @Test public void rejectsTruncationCorruptionUnknownVersionAndOversize() throws Exception {
        byte[] data = sample().encode();
        for (int i = 0; i < data.length; i++) reject(Arrays.copyOf(data, i));
        reject(new byte[20000]);
        data[3]++;
        reject(data);
        resign(data);
        reject(data);
        data[3]--;
        data[40] = -2;
        resign(data);
        reject(data);
    }

    @Test public void duplicatesAndInvalidDockRefused() throws Exception {
        DesktopSnapshot snapshot = sample();
        for (Spot spot : new Spot[]{new Spot("test.alpha/One", -1, 2, 0),
                new Spot("test.beta/Two", 3, 4, 2), new Spot("other", -1, 2, 0),
                new Spot("other", -1, 1, 1), new Spot("other", 128, 0, 0)}) {
            assertThrows(IOException.class, () -> snapshot.add(spot));
        }
        assertArrayEquals(sample().encode(), snapshot.encode());
    }

    @Test public void repeatedDigestRequiresTheNewCanonicalWire() throws Exception {
        DesktopSnapshot first = sample();
        DesktopSnapshot.Spot duplicate = new Spot("test.alpha/One", 1, 0, 1);
        first.add(duplicate);
        byte[] bytes = first.encode();
        assertEquals(18, bytes[3]);
        assertEquals(3, DesktopSnapshot.read(new ByteArrayInputStream(bytes)).spots.size());
        DesktopSnapshot second = new DesktopSnapshot(205, true);
        second.add(duplicate);
        for (Spot spot : sample().spots.values()) second.add(spot);
        assertArrayEquals(bytes, second.encode());
        assertEquals(2, first.select(DesktopSnapshot.SETTINGS).encode()[3]);
        byte[] old = sample().encode();
        // Legacy FULL had exactly two entries beginning at byte 8; repeat the digest
        // while preserving the distinct coordinates and recomputing its valid checksum.
        System.arraycopy(old, 8, old, 8 + 35, 32);
        resign(old);
        reject(old);
        // Reorder two valid repeated-wire entries and recompute checksum: noncanonical.
        byte[] sorted = bytes.clone();
        byte[] record = Arrays.copyOfRange(sorted, 12, 47);
        System.arraycopy(sorted, 47, sorted, 12, 35);
        System.arraycopy(record, 0, sorted, 47, 35);
        resign(sorted);
        reject(sorted);
    }

    @Test public void completeV1RemainsByteIdentical() throws Exception {
        byte[] full = sample().select(DesktopSnapshot.BOTH).encode();
        assertEquals(110, full.length);
        assertEquals(1, full[3]);
        StringBuilder digest = new StringBuilder();
        for (int i = full.length - 32; i < full.length; i++) {
            digest.append(String.format("%02x", full[i] & 255));
        }
        assertEquals("8193360322a8b9f5448a8f16cd81a16b74b59b2a20e5e2b65e4e306ea48742fd", digest.toString());
        assertEquals(DesktopSnapshot.BOTH, DesktopSnapshot.read(new ByteArrayInputStream(full)).sections);
    }

    @Test public void projectionOmitsUnselectedContentAndCannotWidenItself() throws Exception {
        DesktopSnapshot full = sample();
        byte[] before = full.encode();
        for (int selected : new int[]{DesktopSnapshot.HOME, DesktopSnapshot.SETTINGS}) {
            byte[] data = full.select(selected).encode();
            assertEquals(2, data[3]);
            assertEquals(selected, data[4]);
            DesktopSnapshot subset = DesktopSnapshot.read(new ByteArrayInputStream(data));
            boolean home = selected == DesktopSnapshot.HOME;
            assertEquals(selected, subset.sections);
            assertEquals(home ? 0 : 205, subset.flags);
            assertEquals(home, subset.needsWidgets);
            assertEquals(home ? 2 : 0, subset.spots.size());
            assertEquals(home ? 111 : 41, data.length);
            assertArrayEquals(data, subset.encode());
            assertThrows(IOException.class, () -> subset.select(DesktopSnapshot.BOTH));
            for (int i = 0; i < data.length; i++) reject(Arrays.copyOf(data, i));
            for (int mask : new int[]{0, 3, 4, 8, 255}) {
                byte[] invalid = data.clone();
                invalid[4] = (byte) mask;
                resign(invalid);
                reject(invalid);
            }
            data[home ? 5 : 6] = 1;
            resign(data);
            reject(data);
        }
        assertArrayEquals(before, full.encode());
        for (int mask : new int[]{0, 4, 7, -1}) assertThrows(IOException.class, () -> full.select(mask));
        DesktopSnapshot settings = full.select(DesktopSnapshot.SETTINGS);
        assertThrows(IOException.class, () -> settings.add(new Spot("other", 0, 0, 0)));
        byte[] smuggled = full.select(DesktopSnapshot.HOME).encode();
        smuggled[4] = DesktopSnapshot.SETTINGS;
        smuggled[6] = 0;
        resign(smuggled);
        reject(smuggled);
    }

    @Test public void anUnmatchedHomeCannotApplyAloneButDoesNotBlockSettings() throws Exception {
        for (boolean widgets : new boolean[]{false, true}) {
            DesktopSnapshot saved = new DesktopSnapshot(37, widgets);
            Spot missing = new Spot("missing/Only", 0, 0, 0);
            saved.add(missing);
            for (int version : new int[]{DesktopSnapshot.BOTH, DesktopSnapshot.HOME}) {
                byte[] data = saved.select(version).encode();
                DesktopSnapshot read = DesktopSnapshot.read(new ByteArrayInputStream(data));
                DesktopSnapshot home = read.select(DesktopSnapshot.HOME);
                assertEquals(0, home.restorableSections(Collections.singleton("different")));
                assertEquals(widgets, home.needsWidgets);
                assertEquals(DesktopSnapshot.HOME,
                        home.restorableSections(Collections.singleton(missing.key())));
                assertEquals(version & DesktopSnapshot.SETTINGS,
                        read.restorableSections(Collections.emptySet()));
            }
        }
    }

    private void reject(byte[] data) {
        assertThrows(IOException.class, () -> DesktopSnapshot.read(new ByteArrayInputStream(data)));
    }

    private void resign(byte[] data) throws Exception {
        int offset = data.length - 32;
        byte[] hash = MessageDigest.getInstance("SHA-256").digest(Arrays.copyOf(data, offset));
        System.arraycopy(hash, 0, data, offset, 32);
    }
}
