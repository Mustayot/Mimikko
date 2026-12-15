package org.mimikko.launcher.companion;

import org.junit.Test;

import java.util.Arrays;
import java.util.Random;

import static org.junit.Assert.*;

public final class ClassicExportTest {
    @Test public void samplesEligibleIdleAndVoicedTapWithoutAdvancingRandomOrJoiningRows() {
        ClassicSession.Order idle = new ClassicSession.Order(1, 500, null, null, "idle", 1, 1);
        ClassicSession.Order complete = new ClassicSession.Order(2, 500, "voice", "lip", "tap", 1, 1);
        ClassicSession.Order noLip = new ClassicSession.Order(2, 500, "voice", null, "tap", 1, 1);
        ClassicSession.Order noVoice = new ClassicSession.Order(2, 500, null, "lip", "tap", 1, 1);
        Random untouched = new Random() {
            @Override public int nextInt(int bound) { throw new AssertionError("Owner evidence must not consume a choice"); }
        };
        ClassicActions selected = new ClassicActions(Arrays.asList(
                row("idle", "zh", "name", idle), row("tap_face", "zh", "name", noLip),
                row("tap_face", "zh", "name", noVoice), row("tap_face", "ja", "name", complete),
                row("tap_face", "zh", "", complete), row("tap_hand", "zh", "name", complete)),
                "export", "zh", 1, "name", untouched);
        assertFalse(selected.matchesPlaybackProof(proof(idle, "tap_face", complete)));
        assertTrue(selected.matchesPlaybackProof(proof(idle, "tap_hand", complete)));
        assertFalse(selected.matchesPlaybackProof(proof(idle, "tap_missing", complete)));
        assertFalse(selected.matchesPlaybackProof(proof(idle, "tap_hand",
                new ClassicSession.Order(2, 501, "voice", "lip", "tap", 1, 1))));
        ClassicActions noIdle = new ClassicActions(Arrays.asList(row("tap_hand", "zh", "name", complete)),
                "export", "zh", 1, "name", untouched);
        assertFalse(noIdle.matchesPlaybackProof(proof(idle, "tap_hand", complete)));
    }

    private static ClassicPlaybackProof proof(ClassicSession.Order idle, String tap,
            ClassicSession.Order witnessed) {
        return new ClassicPlaybackProof("synthetic-record", ClassicVerifiedFilesTest.ABC, idle, tap, witnessed);
    }

    private static ClassicActions.Row row(String action, String language, String salutation,
            ClassicSession.Order tracks) {
        return new ClassicActions.Row(action, "export", language, 1, salutation, tracks);
    }
}
