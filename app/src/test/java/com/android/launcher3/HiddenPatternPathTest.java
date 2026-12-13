package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.*;

public class HiddenPatternPathTest {
    @Test public void sparseAndDenseInputsMatchInBothDirectionsOnEveryLine() {
        for (String dense : new String[]{"123", "456", "789", "147", "258", "369", "159", "357"}) {
            String reverse = new StringBuilder(dense).reverse().toString();
            for (String expected : new String[]{dense, reverse}) {
                char[] sparse = {expected.charAt(0), expected.charAt(2)};
                char[] canonical = HiddenPatternPath.canonical(sparse);
                assertArrayEquals(expected.toCharArray(), canonical);
                assertArrayEquals(canonical, HiddenPatternPath.canonical(expected.toCharArray()));
            }
        }
    }

    @Test public void alreadyUsedMidpointAndEndpointsAreNotRepeated() {
        assertArrayEquals("213".toCharArray(), HiddenPatternPath.canonical("2132".toCharArray()));
        assertArrayEquals("519".toCharArray(), HiddenPatternPath.canonical("51915".toCharArray()));
        assertArrayEquals("18".toCharArray(), HiddenPatternPath.canonical("18".toCharArray()));
        assertArrayEquals(new char[0], HiddenPatternPath.canonical("1!3".toCharArray()));
    }
}
