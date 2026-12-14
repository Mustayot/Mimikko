package com.android.launcher3;

import org.junit.Test;

import java.util.Arrays;
import java.util.List;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

public class ShortcutDragOrderTest {
    private static final List<String> FIRST = Arrays.asList("a", "b", "c", "d", "e");

    @Test public void bothDirectionsShiftTraversedTilesWithoutSavingPreview() {
        ShortcutDragOrder<String> drag = new ShortcutDragOrder<>(FIRST, 0);
        assertTrue(drag.move(0, 4));
        assertEquals(Arrays.asList("b", "c", "d", "e", "a"), drag.preview());
        assertTrue(drag.move(4, 1));
        assertEquals(Arrays.asList("b", "a", "c", "d", "e"), drag.preview());
        assertEquals(Arrays.asList("a", "b", "c", "d", "e"), FIRST);
        assertEquals(Arrays.asList("b", "a", "c", "d", "e"), drag.finish(true));
        assertNull(drag.finish(true));
    }

    @Test public void wrongHolderAndNoPositionCannotMoveAnyTile() {
        ShortcutDragOrder<String> drag = new ShortcutDragOrder<>(FIRST, 3);
        assertFalse(drag.move(2, 1));
        assertFalse(drag.move(3, -1));
        assertFalse(drag.move(3, 5));
        assertFalse(drag.move(3, 3));
        assertEquals(FIRST, drag.preview());
        assertNull(drag.finish(true));
    }

    @Test public void cancelDetachOrBacktrackDoesNotCreateAnEditableOrder() {
        ShortcutDragOrder<String> canceled = new ShortcutDragOrder<>(FIRST, 3);
        assertTrue(canceled.move(3, 0));
        assertNull(canceled.finish(false));
        assertNull(canceled.finish(true));
        assertFalse(canceled.move(0, 2));
        ShortcutDragOrder<String> backtracked = new ShortcutDragOrder<>(FIRST, 3);
        assertTrue(backtracked.move(3, 0));
        assertTrue(backtracked.move(0, 3));
        assertNull(backtracked.finish(true));
    }

    @Test public void fixedUnavailablePositionsAndExactProfilesArePreserved() {
        ShortcutSelection.Pin a = ShortcutSelection.Pin.exact("a", "0:x.app/x.app.First");
        ShortcutSelection.Pin b = ShortcutSelection.Pin.exact("b", "11:y.app/y.app.First");
        ShortcutSelection.Pin c = ShortcutSelection.Pin.preset("c");
        ShortcutSelection.Pin fixed = ShortcutSelection.Pin.exact("fixed", "2:x.app/x.app.Hidden");
        ShortcutSelection state = ShortcutSelection.read(null, Arrays.asList(a, fixed, b, c));
        assertTrue(state.reorderVisible(Arrays.asList("a", "b", "c"), Arrays.asList("c", "a", "b")));
        assertEquals(Arrays.asList(c, fixed, a, b), state.pins());
        assertEquals(state.pins(), ShortcutSelection.read(state.encode(), null).pins());
        assertFalse(state.reorderVisible(Arrays.asList("c", "a", "b"), Arrays.asList("c", "a", "b")));
        assertFalse(state.reorderVisible(Arrays.asList("a", "b", "c"), Arrays.asList("c", "b", "a")));
        assertFalse(state.reorderVisible(Arrays.asList("c", "a", "b"), Arrays.asList("a", "fixed", "b")));
        assertFalse(state.reorderVisible(Arrays.asList("c", "a", "b"), Arrays.asList("a", "a", "b")));
        assertEquals(Arrays.asList(c, fixed, a, b), state.pins());
    }
}
