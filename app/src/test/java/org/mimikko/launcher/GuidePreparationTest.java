package org.mimikko.launcher;

import static org.junit.Assert.*;
import static org.mimikko.launcher.Preparation.State.*;

import org.junit.Test;

public final class GuidePreparationTest {
    private boolean verified = true;
    private int loads;
    private int writes;
    private int renders;
    private final Preparation.Source fixture = new Preparation.Source() {
        @Override public boolean verified() { return verified; }
        @Override public void prepare(Preparation attempt) { attempt.begin(); }
        @Override public void load(Preparation attempt) { loads++; }
    };

    private Preparation start(Preparation.Source source) {
        Preparation attempt = new Preparation(source, () -> writes++, () -> renders++);
        source.prepare(attempt);
        return attempt;
    }

    @Test public void absentInputAndRetryNeverShowLoadingOrWriteVersion() {
        for (int i = 1; i <= 2; i++) {
            Preparation absent = start(Preparation.MISSING);
            assertEquals(UNAVAILABLE, absent.state());
            assertTrue(absent.retryable());
            absent.filesComplete();
            absent.loaded();
            assertEquals(i, renders);
            assertEquals(0, writes);
        }
    }

    @Test public void taskProgressUsesFloatTruncationAndOriginalDenominatorFallback() {
        Preparation task = start(fixture);
        assertEquals(PREPARING, task.state());
        task.prepared();
        assertEquals(PROGRESS, task.state());
        task.progress(2, 3);
        assertEquals(66, task.progress());
        task.progress(29, 100);
        assertEquals(29, task.progress());
        task.progress(-2, 1);
        assertEquals(0, task.progress());
        task.progress(1, 0);
        assertEquals(100, task.progress());
        task.progress(11, 10);
        assertEquals(100, task.progress());
        assertFalse(task.retryable());
        assertEquals(0, loads);
        assertEquals(0, writes);
    }

    @Test public void fileCompletionLoadsOnceAndOnlyVerifiedEntityCompletionCanWrite() {
        Preparation task = start(fixture);
        task.progress(1, 1);
        task.loaded(); // wrong stage
        assertEquals(0, writes);
        task.filesComplete();
        task.filesComplete();
        task.begin();
        task.progress(1, 2);
        assertEquals(1, loads);
        assertEquals(100, task.progress());
        assertEquals(PROGRESS, task.state());
        assertEquals(0, writes);
        assertFalse(task.retryable());
        task.loaded();
        task.loaded();
        task.cancel();
        assertEquals(READY, task.state());
        assertFalse(task.retryable());
        assertEquals(1, writes);
        assertEquals(3, renders);
    }

    @Test public void errorCancelAndInvalidPackagePermitRetryButCannotReopenOldAttempts() {
        Preparation first = start(fixture);
        first.cancel();
        Preparation retry = start(fixture);
        retry.filesComplete();
        retry.error();
        Preparation invalid = start(fixture);
        invalid.filesComplete();
        verified = false;
        invalid.loaded();
        verified = true;
        for (Preparation task : new Preparation[]{first, retry, invalid}) {
            assertTrue(task.retryable());
            task.filesComplete();
            task.loaded();
        }
        assertEquals(CANCELLED, first.state());
        assertEquals(ERROR, retry.state());
        assertEquals(UNAVAILABLE, invalid.state());
        assertEquals(2, loads);
        assertEquals(0, writes);
    }

    @Test public void offlineExitDuringEntityLoadIgnoresLateSuccessAndUiEvents() {
        Preparation first = start(fixture);
        first.filesComplete();
        first.detach();
        first.loaded();
        first.error();
        first.progress(1, 1);
        assertEquals(CANCELLED, first.state());
        assertEquals(1, renders);
        assertEquals(0, writes);
    }
}
