package com.android.launcher3;

import static org.junit.Assert.*;

import org.junit.Test;

public final class PhotoOrientationTest {
    @Test public void directedRowsMatchAllEightExifCases() {
        // A B C
        // D E F
        String[] expected = {"ABCDEF", "CBAFED", "FEDCBA", "DEFABC",
                "ADBECF", "DAEBFC", "FCEBDA", "CFBEAD"};
        for (int tag = 1; tag <= 8; tag++) {
            PhotoOrientation value = PhotoOrientation.fromExif(tag);
            char[] pixels = new char[6];
            int columns = tag < 5 ? 3 : 2;
            int rows = 6 / columns;
            for (int i = 0; i < 6; i++) {
                // Use doubled coordinates about the pixel grid center to avoid rounding.
                int x = 2 * (i % 3) - 2;
                int y = 2 * (i / 3) - 1;
                for (int turn = 0; turn < value.degrees; turn += 90) {
                    int previous = x;
                    x = -y;
                    y = previous;
                }
                if (value.mirrorX) x = -x;
                int column = (x + columns - 1) / 2;
                int row = (y + rows - 1) / 2;
                pixels[row * columns + column] = (char) ('A' + i);
            }
            assertEquals("Orientation " + tag, expected[tag - 1], new String(pixels));
        }
    }

    @Test public void unavailableOrUnknownMetadataCannotMirrorTheImage() {
        for (int tag : new int[] {Integer.MIN_VALUE, -1, 0, 1, 9, 65535, Integer.MAX_VALUE}) {
            assertSame(PhotoOrientation.NORMAL, PhotoOrientation.fromExif(tag));
        }
    }
}
