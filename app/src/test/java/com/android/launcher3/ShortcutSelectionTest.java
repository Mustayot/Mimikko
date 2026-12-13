package com.android.launcher3;

import java.util.*;
import org.junit.Test;

import static org.junit.Assert.*;

public class ShortcutSelectionTest {
    private static final ShortcutSelection.Pin A = ShortcutSelection.Pin.preset("qq");
    private static final ShortcutSelection.Pin B = ShortcutSelection.Pin.preset("schedule");
    private static final ShortcutSelection.Pin C = ShortcutSelection.Pin.preset("bilibili");

    @Test public void absenceUsesDefaultsButExplicitEmptySurvivesReopen() {
        assertEquals(Arrays.asList(A, B), ShortcutSelection.read(null, Arrays.asList(A, B)).pins());
        ShortcutSelection selection = ShortcutSelection.read("", Arrays.asList(A, B));
        assertTrue(selection.pins().isEmpty());
        assertEquals("", selection.encode());
        assertTrue(ShortcutSelection.read(selection.encode(), Arrays.asList(A, B)).pins().isEmpty());
    }

    @Test public void persistReorderAndReplacementWithoutDuplicatePresetIds() {
        ShortcutSelection selection = ShortcutSelection.read(null, Arrays.asList(A, B, C));
        assertTrue(selection.swapVisible(C.id, B.id));
        ShortcutSelection.Pin selected = ShortcutSelection.Pin.exact(A.id, "4:allowed/pkg.First");
        assertTrue(selection.pin(selected));
        assertFalse(selection.pin(selected));
        assertTrue(selection.remove(B.id));
        assertEquals(Arrays.asList(selected, C), ShortcutSelection.read(selection.encode(), null).pins());
    }

    @Test public void capacityRejectsExtraItemButAllowsReplacingKnownSlot() {
        ArrayList<ShortcutSelection.Pin> pins = new ArrayList<>();
        for (int i = 0; i < 16; i++) pins.add(ShortcutSelection.Pin.preset("id" + i));
        ShortcutSelection selection = ShortcutSelection.read(null, pins);
        assertFalse(selection.pin(ShortcutSelection.Pin.preset("extra")));
        assertTrue(selection.pin(ShortcutSelection.Pin.exact("id0", "7:x.pkg/x.pkg.First")));
        assertEquals(16, selection.pins().size());
        assertTrue(selection.remove("id1"));
        assertTrue(selection.pin(ShortcutSelection.Pin.preset("extra")));
    }

    @Test public void inPlaceReplacementPreservesOrderAndRejectsDuplicateIds() {
        ShortcutSelection selection = ShortcutSelection.read(null, Arrays.asList(A, B, C));
        assertFalse(selection.replace(B.id, A));
        ShortcutSelection.Pin desktop = ShortcutSelection.Pin.preset("shouer_settings");
        assertTrue(selection.replace(B.id, desktop));
        assertFalse(selection.replace(B.id, A));
        assertFalse(selection.replace(desktop.id, desktop));
        assertEquals(Arrays.asList(A, desktop, C), selection.pins());
        assertEquals(selection.pins(), ShortcutSelection.read(selection.encode(), null).pins());
    }

    @Test public void boundedCodecRejectsMalformedTokensKeysAndDuplicateIds() {
        String saved = "qq\nqq\nfoo\tbad\nbar\t2:x.pkg/.Main\n" +
                "one\t2:x.pkg/.Main\tbad\n../legacy\n";
        assertEquals(Arrays.asList(A, ShortcutSelection.Pin.exact("bar", "2:x.pkg/.Main")),
                ShortcutSelection.read(saved, null).pins());
        assertFalse(ShortcutSelection.read(saved, null).remove("missing"));
        assertFalse(ShortcutSelection.read(saved, null).swapVisible("qq", "qq"));
        assertFalse(ShortcutSelection.read(saved, null).swapVisible("bar", "missing"));
    }
}
