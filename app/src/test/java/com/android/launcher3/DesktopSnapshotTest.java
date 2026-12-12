package com.android.launcher3;

import static org.junit.Assert.*;

import com.android.launcher3.DesktopSnapshot.Spot;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;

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
        for (Spot spot : new Spot[]{new Spot("test.alpha/One", 1, 0, 1),
                new Spot("test.beta/Two", 0, 0, 0), new Spot("other", -1, 2, 0),
                new Spot("other", -1, 1, 1), new Spot("other", 128, 0, 0)}) {
            assertThrows(IOException.class, () -> snapshot.add(spot));
        }
        assertArrayEquals(sample().encode(), snapshot.encode());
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
