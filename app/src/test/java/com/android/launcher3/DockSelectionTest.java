package com.android.launcher3;

import static com.android.launcher3.DockIcons.Icon.*;
import static org.junit.Assert.*;

import com.android.launcher3.DockIcons.Icon;

import org.junit.Test;

import java.util.ArrayList;
import java.util.List;

public class DockSelectionTest {
    @Test public void cancelDiscardsAnUnconfirmedSelectionEvenWithLateCallbacks() {
        DockSelection chooser = new DockSelection(ONE);
        chooser.select(THREE);
        assertSame(THREE, chooser.current());
        chooser.cancel();
        chooser.confirm(icon -> fail("canceled choice was written"));
    }

    @Test public void confirmWritesTheLastChoiceOnceAndReopensByTypeNotOrdinal() {
        List<Integer> writes = new ArrayList<>();
        DockSelection chooser = new DockSelection(TWO);
        chooser.select(DEFAULT);
        chooser.select(THREE);
        chooser.select(THREE);
        assertTrue(writes.isEmpty());
        chooser.confirm(icon -> writes.add(icon.type));
        chooser.select(ONE);
        chooser.confirm(icon -> fail("duplicate write"));
        assertEquals(1, writes.size());
        assertEquals(4, writes.get(0).intValue());
        DockSelection reopened = new DockSelection(Icon.from(writes.get(0)));
        assertSame(THREE, reopened.current());
    }

    @Test public void confirmWithoutTouchCanProvisionDefault() {
        DockSelection chooser = new DockSelection(Icon.from(0));
        List<Icon> writes = new ArrayList<>();
        chooser.confirm(writes::add);
        chooser.cancel();
        assertEquals(java.util.Collections.singletonList(DEFAULT), writes);
    }
}
