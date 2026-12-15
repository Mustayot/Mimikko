package com.android.launcher3;

import org.junit.Test;

import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import static org.junit.Assert.*;

public class DrawerFolderJourneyTest {
    @Test public void tenOrderedChildrenUseOneVacancyWithoutChangingTheRegularMode() {
        Map<String, Integer> visible = new LinkedHashMap<>();
        for (int i = 0; i < 10; i++) visible.put("0:pkg/.App" + i, i);
        DrawerBatchSelection selection = DrawerBatchSelection.folder(1, visible.size());
        for (String key : visible.keySet()) assertTrue(selection.toggle(key));
        assertTrue(selection.toggle("0:pkg/.App0"));
        assertTrue(selection.toggle("0:pkg/.App0"));
        assertEquals(Arrays.asList(1, 2, 3, 4, 5, 6, 7, 8, 9, 0),
                DrawerBatchPlan.resolveFolder(selection.ordered(), visible, 1));
        assertTrue(DrawerBatchPlan.resolve(selection.ordered(), visible, 1).isEmpty());
    }

    @Test public void aFullPageOrChangedCatalogRejectsTheWholeSelection() {
        assertFalse(DrawerBatchSelection.folder(0, 2).toggle("0:pkg/.A"));
        Map<String, Integer> visible = new LinkedHashMap<>();
        visible.put("0:pkg/.A", 0);
        visible.put("12:pkg/.A", 12);
        List<String> both = Arrays.asList("12:pkg/.A", "0:pkg/.A");
        assertEquals(Arrays.asList(12, 0), DrawerBatchPlan.resolveFolder(both, visible, 1));
        assertTrue(DrawerBatchPlan.resolveFolder(both, visible, 0).isEmpty());
        assertTrue(DrawerBatchPlan.resolveFolder(Arrays.asList("0:pkg/.A", "0:pkg/.A"),
                visible, 2).isEmpty());
        visible.remove("12:pkg/.A");
        visible.put("13:pkg/.A", 13);
        assertTrue(DrawerBatchPlan.resolveFolder(both, visible, 1).isEmpty());
    }

    @Test public void cancelAndReopenDoNotReuseTitleOrSelection() {
        DrawerBatchSelection folder = DrawerBatchSelection.folder(1, 2);
        assertFalse(folder.hasSelection());
        assertEquals("Default", folder.folderTitle("", "Default"));
        assertEquals("  Name ", folder.folderTitle("  Name ", "Default"));
        assertTrue(folder.toggle("0:pkg/.A"));
        assertTrue(folder.hasSelection());
        DrawerBatchSelection apps = new DrawerBatchSelection(1);
        assertFalse(apps.hasSelection());
        assertNull(apps.folderTitle("Name", "Default"));
    }
}
