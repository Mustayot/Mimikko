package com.android.launcher3;

import static org.junit.Assert.*;

import com.android.launcher3.DockIcons.Icon;

import org.junit.Test;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.Base64;

public class DockIconsTest {
    @Test public void chooserOrderIsNotThePersistedType() {
        assertArrayEquals(new Icon[]{Icon.DEFAULT, Icon.ONE, Icon.TWO, Icon.THREE}, Icon.values());
        int[] types = {0, 1, 2, 4};
        for (int i = 0; i < types.length; i++) {
            assertEquals(types[i], Icon.values()[i].type);
            assertSame(Icon.values()[i], Icon.from(types[i]));
        }
    }

    @Test public void invalidTypeNeverAliasesFourthOption() {
        for (int invalid : new int[]{-1, 3, 5, Integer.MAX_VALUE}) {
            assertSame(Icon.DEFAULT, Icon.from(invalid));
        }
    }

    @Test public void noImageDecodeFromMissingMalformedOrReplacedData() {
        assertNull(DockIcons.restore(""));
        assertNull(DockIcons.restore("!"));
        assertNull(DockIcons.restore(Base64.getEncoder().encodeToString(new byte[14528])));
        assertNull(DockIcons.restore(Base64.getEncoder().encodeToString(new byte[14529])));
    }

    @Test public void comparisonArtRequiresExactLengthAndDigest() throws IOException {
        assertThrows(IOException.class, () ->
                DockIcons.fromBundle(new ByteArrayInputStream(new byte[14527])));
        assertNull(DockIcons.fromBundle(new ByteArrayInputStream(new byte[14528])));
        assertNull(DockIcons.fromBundle(new ByteArrayInputStream(new byte[14529])));
    }

    @Test public void truncatedOrWrongReferenceCannotSupplyArt() {
        assertThrows(IOException.class, () ->
                DockIcons.read(new ByteArrayInputStream(new byte[64])));
        assertThrows(IOException.class, () -> DockIcons.read(new java.io.InputStream() {
            @Override public int read() { return 0; }
            @Override public int read(byte[] b, int off, int len) { return len; }
        }));
    }
}
