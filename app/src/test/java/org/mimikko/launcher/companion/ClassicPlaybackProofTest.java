package org.mimikko.launcher.companion;

import org.junit.Test;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

import static org.junit.Assert.*;

public final class ClassicPlaybackProofTest {
    private static final String HASH = ClassicVerifiedFilesTest.ABC;
    private static final String IDLE = "motions/idle.mimikko.mtn";
    private final ClassicAppearance look = new ClassicAppearance("example", "outfit", "color");
    private final ClassicVoiceProfile profile = new ClassicVoiceProfile("zh", 1, "");
    private final ClassicSession.Order idle = new ClassicSession.Order(1, 930, null, null, IDLE, 40, 60);
    private final ClassicSession.Order tap = new ClassicSession.Order(2, 860, "sounds/tap.mimikko.ogg",
            "lipsync/tap.mimikko.mtn", "motions/tap.mimikko.mtn", 100, 90);
    private final float[] placement = {1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1};
    private final ClassicGaze.View view = new ClassicGaze.View(1, 1, 0, 0);
    private final Map<String, ClassicVerifiedFiles.Pin> pins = samplePins();

    private Map<String, ClassicVerifiedFiles.Pin> samplePins() {
        Map<String, ClassicVerifiedFiles.Pin> result = new LinkedHashMap<>();
        for (String key : new String[] {IDLE, tap.body, tap.lip, tap.voice}) {
            result.put(key, new ClassicVerifiedFiles.Pin(3, HASH));
        }
        return result;
    }

    @Test public void onlyTheReviewedIdentityAndAllMediaTimingAndPlacementCanMatch() throws Exception {
        // A host-only receipt has no original-content authority.
        String fingerprint = ClassicPlaybackProof.fingerprint("test", look, profile, pins, placement, view,
                idle, "tap_face", tap);
        ClassicPlaybackProof receipt = new ClassicPlaybackProof("synthetic-test", fingerprint,
                idle, "tap_face", tap);
        receipt.verify("test", look, profile, pins, placement, view);
        assertThrows(IOException.class, () -> receipt.verify("other", look, profile, pins, placement, view));
        assertThrows(IOException.class, () -> receipt.verify("test", look,
                new ClassicVoiceProfile("zh", 2, ""), pins, placement, view));
        float[] moved = placement.clone();
        moved[12] = .25f;
        assertThrows(IOException.class, () -> receipt.verify("test", look, profile, pins, moved, view));
        assertThrows(IOException.class, () -> receipt.verify("test", look, profile, pins, placement,
                new ClassicGaze.View(1, 1, .25f, 0)));
        Map<String, ClassicVerifiedFiles.Pin> changed = new LinkedHashMap<>(pins);
        changed.put(tap.lip, new ClassicVerifiedFiles.Pin(4, HASH));
        assertThrows(IOException.class, () -> receipt.verify("test", look, profile, changed, placement, view));
        ClassicPlaybackProof unreviewed = new ClassicPlaybackProof("synthetic-test", fingerprint,
                idle, "tap_face", new ClassicSession.Order(2, 861, tap.voice, tap.lip, tap.body, 100, 90));
        assertThrows(IOException.class, () -> unreviewed.verify("test", look, profile, pins, placement, view));
    }

    @Test public void catalogCannotOfferAnUnreviewedVariantOrUseItsBackend() throws Exception {
        String fingerprint = ClassicPlaybackProof.fingerprint("test", look, profile, pins, placement, view,
                idle, "tap_face", tap);
        ClassicPlaybackProof receipt = new ClassicPlaybackProof("synthetic-test", fingerprint,
                idle, "tap_face", tap);
        ClassicExport.Backend never = (pack, name, matrix, dragView) -> {
            throw new AssertionError("Unreviewed variant cannot reach backend");
        };
        assertThrows(NullPointerException.class, () -> new ClassicExport.Variant(look, "Outfit",
                "Color", pins, placement, view, null, never));
        float[] different = placement.clone();
        different[12] = 0.5f;
        ClassicExport.Variant variant = new ClassicExport.Variant(look, "Outfit", "Color", pins,
                different, view, receipt, never);
        // No actual content location: receipt must be rejected before the work area is consulted.
        assertThrows(IOException.class, () -> ClassicExport.catalog(null, "test", look, profile,
                java.util.Collections.singletonList(variant)));
    }
}
