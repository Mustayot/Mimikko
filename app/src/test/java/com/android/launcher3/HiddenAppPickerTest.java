package com.android.launcher3;

import org.junit.Test;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

import static org.junit.Assert.*;

public final class HiddenAppPickerTest {
    @Test public void acceptsOnlyTheExactOfferedComponentAndProfile() {
        HiddenAppPicker picker = new HiddenAppPicker(Set.of("0:pkg/.Demo", "2:pkg/.Demo"));
        assertFalse(picker.canConfirm());
        picker.choose("0:pkg/.Other", true);
        picker.choose("1:pkg/.Demo", true);
        assertFalse(picker.canConfirm());
        picker.choose("2:pkg/.Demo", true);
        picker.choose("0:pkg/.Demo", true);
        assertEquals(Arrays.asList("2:pkg/.Demo", "0:pkg/.Demo"),
                Arrays.asList(picker.selection().toArray()));
        picker.choose("2:pkg/.Demo", false);
        assertEquals(Set.of("0:pkg/.Demo"), picker.selection());
    }

    @Test public void backOrCloseDiscardsSelectionsAndInertOldRows() {
        HiddenAppPicker picker = new HiddenAppPicker(Set.of("0:pkg/.Demo"));
        picker.choose("0:pkg/.Demo", true);
        Set<String> snapshot = picker.selection();
        picker.cancel();
        picker.choose("0:pkg/.Demo", true);
        assertFalse(picker.canConfirm());
        assertTrue(picker.selection().isEmpty());
        assertEquals(Set.of("0:pkg/.Demo"), snapshot);
        assertFalse(new HiddenAppPicker(Set.of("0:pkg/.Demo")).canConfirm());
    }

    @Test public void laterCatalogOrCallbackCannotMutateThePickerSnapshot() {
        Set<String> offered = new HashSet<>();
        offered.add("0:pkg/.Demo");
        HiddenAppPicker picker = new HiddenAppPicker(offered);
        offered.add("0:pkg/.Later");
        picker.choose("0:pkg/.Later", true);
        picker.choose("0:pkg/.Demo", true);
        picker.selection().clear();
        assertEquals(Set.of("0:pkg/.Demo"), picker.selection());
    }
}
