package com.android.launcher3;

import static com.android.launcher3.DrawerCatalog.key;
import static org.junit.Assert.*;

import java.util.Arrays;
import java.util.Collections;
import java.util.Set;

import org.junit.Test;

public class DrawerCatalogTest {
    @Test public void exactComponentAndSerialSurviveRefreshAndRemoval() {
        String owner = key(0, "app/.Main");
        String other = key(0, "app/.Camera");
        String work = key(9, "app/.Main");
        DrawerCatalog<String> apps = new DrawerCatalog<>(Collections.emptySet());
        apps.update(owner, "Personal");
        apps.update(other, "Camera");
        apps.update(work, "Work");
        apps.update(key(-1, "app/.Main"), "Missing");
        apps.hide(work, true);
        apps.update(work, "Work version 2");
        assertEquals(Arrays.asList("Personal", "Camera"), apps.visible());
        assertEquals(3, apps.editable().size());
        apps.update(work, null);
        assertEquals(2, apps.editable().size());
        DrawerCatalog<String> reload = new DrawerCatalog<>(apps.snapshot());
        reload.update(work, "Reinstalled");
        reload.update(key(10, "app/.Main"), "Different profile");
        assertEquals(Arrays.asList("Different profile"), reload.visible());
        reload.hide(work, false);
        assertEquals(Arrays.asList("Reinstalled", "Different profile"), reload.visible());
    }

    @Test public void explicitCopyRequiresExactVisibleIdentity() {
        DrawerCatalog<String> apps = new DrawerCatalog<>(Collections.emptySet());
        String personal = key(0, "one/.Main"), work = key(9, "one/.Main");
        String first = new String("Same title"), second = new String("Same title");
        apps.update(personal, first);
        apps.update(work, second);
        assertTrue(apps.ownsVisible(personal, first));
        assertFalse(apps.ownsVisible(personal, second));
        assertFalse(apps.ownsVisible(work, first));
        apps.hide(personal, true);
        assertFalse(apps.ownsVisible(personal, first));
        apps.hide(personal, false);
        apps.update(personal, second);
        assertFalse(apps.ownsVisible(personal, first));
        assertTrue(apps.ownsVisible(personal, second));
        apps.update(personal, null);
        assertFalse(apps.ownsVisible(personal, second));
        assertFalse(apps.ownsVisible(null, first));
    }

    @Test public void detachedChoicesAndClearedActivitiesCannotResurrectEntries() {
        DrawerCatalog<String> apps = new DrawerCatalog<>(Collections.emptySet());
        String key = key(0, "one/.Main");
        apps.update(key, "First");
        apps.update(key, "Second");
        assertEquals(Arrays.asList("Second"), apps.visible());
        Set<String> before = apps.snapshot();
        apps.hide(key, true);
        assertTrue(before.isEmpty());
        apps.clear();
        apps.hide(key, false);
        assertTrue(apps.editable().isEmpty());
        assertEquals(Collections.singleton(key), apps.snapshot());
    }
}
