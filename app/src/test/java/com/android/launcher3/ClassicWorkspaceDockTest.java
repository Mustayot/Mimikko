package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.assertEquals;

public class ClassicWorkspaceDockTest {
    @Test public void ordinaryAndUnlaidPagesLeaveDockAtRest() {
        assertEquals(0f, ClassicWorkspaceDock.coverage(50, 100, 300, 450, 750), 0f);
        assertEquals(0f, ClassicWorkspaceDock.coverage(50, 100, 0, 450, 750), 0f);
        assertEquals(0f, ClassicWorkspaceDock.coverage(50, 100, 300, 450, 450), 0f);
    }

    @Test public void leftHandServiceMovesDownAndReturnsProportionally() {
        assertEquals(0f, ClassicWorkspaceDock.coverage(400, 100, 300, 200, 500), 0f);
        assertEquals(.25f, ClassicWorkspaceDock.coverage(325, 100, 300, 200, 500), 0f);
        assertEquals(.75f, ClassicWorkspaceDock.coverage(175, 100, 300, 200, 500), 0f);
        assertEquals(1f, ClassicWorkspaceDock.coverage(100, 100, 300, 200, 500), 0f);
        assertEquals(.25f, ClassicWorkspaceDock.coverage(325, 100, 300, 200, 500), 0f);
    }

    @Test public void rightHandServiceUsesPhysicalBoundsWithoutReversingProgress() {
        assertEquals(0f, ClassicWorkspaceDock.coverage(100, 100, 300, 500, 800), 0f);
        assertEquals(.5f, ClassicWorkspaceDock.coverage(250, 100, 300, 500, 800), 0f);
        assertEquals(1f, ClassicWorkspaceDock.coverage(400, 100, 300, 500, 800), 0f);
    }

    @Test public void retainedInsetsAllowFullCoverageOfAnInsetPage() {
        assertEquals(1f, ClassicWorkspaceDock.coverage(100, 100, 300, 220, 480), 0f);
        assertEquals(.5f, ClassicWorkspaceDock.coverage(250, 100, 300, 220, 480), 0f);
    }
}
