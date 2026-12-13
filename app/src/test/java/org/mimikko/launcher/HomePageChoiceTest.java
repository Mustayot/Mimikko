package org.mimikko.launcher;

import android.content.SharedPreferences;

import org.junit.Test;
import org.mimikko.launcher.companion.HomePages;

import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

public class HomePageChoiceTest {
    private final List<Long> screens = new ArrayList<>(Arrays.asList(HomePages.SERVICE,
            HomePages.COMPANION, 7L, 19L, -201L));
    private Object stored;
    private int writes;

    @Test public void companionIsDefaultWithoutWriting() {
        HomePageChoice choice = open();
        assertEquals(HomePages.COMPANION, choice.preferred());
        assertEquals(1, choice.defaultIndex(screens::indexOf, 0));
        assertEquals(1, choice.bindIndex(HomePageChoice.NO_RESTORED_SCREEN, screens::indexOf, 0));
        assertFalse(choice.choose(HomePages.COMPANION, screens::indexOf));
        assertEquals(0, writes);
    }

    @Test public void persistedIdentitySurvivesReopeningAndOrderChanges() {
        assertTrue(open().choose(19, screens::indexOf));
        screens.add(1, 31L);
        HomePageChoice reopened = open();
        assertEquals(19, reopened.preferred());
        assertEquals(4, reopened.defaultIndex(screens::indexOf, 0));
        assertEquals(4, reopened.bindIndex(HomePageChoice.NO_RESTORED_SCREEN, screens::indexOf, 0));
        assertFalse(reopened.choose(19, screens::indexOf));
        assertTrue(reopened.choose(HomePages.COMPANION, screens::indexOf));
        assertEquals(2, open().defaultIndex(screens::indexOf, 0));
        assertEquals(2, writes);
    }

    @Test public void oneStableIdDeterminesColdAndWarmBinding() {
        List<Long> bindOrder = Arrays.asList(HomePages.COMPANION, 7L, 19L);
        HomePageChoice choice = open();
        assertEquals(HomePages.COMPANION,
                choice.bindScreenId(HomePageChoice.NO_RESTORED_SCREEN, bindOrder::contains));
        assertTrue(choice.choose(19, screens::indexOf));
        assertEquals(19, choice.bindScreenId(HomePageChoice.NO_RESTORED_SCREEN, bindOrder::contains));
        assertEquals(7, choice.bindScreenId(7, bindOrder::contains));
        assertEquals(19, choice.bindScreenId(39, bindOrder::contains));
        assertEquals(HomePages.COMPANION, choice.bindScreenId(39, id -> false));
        assertEquals(HomePages.SERVICE, choice.bindScreenId(HomePages.SERVICE, screens::contains));
        assertEquals(1, writes);
    }

    @Test public void warmOrdinaryAndServiceRestoreDoNotChangeHome() {
        HomePageChoice choice = open();
        assertTrue(choice.choose(19, screens::indexOf));
        assertEquals(2, choice.bindIndex(7, screens::indexOf, 0));
        assertEquals(0, choice.bindIndex(HomePages.SERVICE, screens::indexOf, 1));
        assertEquals(3, choice.bindIndex(99, screens::indexOf, 0));
        assertEquals(3, choice.bindIndex(-201, screens::indexOf, 0));
        assertEquals(3, choice.defaultIndex(screens::indexOf, 0));
        assertEquals(1, writes);
    }

    @Test public void absentAndTransientPagesCannotBeSelected() {
        HomePageChoice choice = open();
        for (long id : new long[]{HomePages.SERVICE, -201, -1,
                HomePageChoice.NO_RESTORED_SCREEN, 399}) {
            assertFalse(choice.choose(id, screens::indexOf));
        }
        assertEquals(0, writes);
    }

    @Test public void authoritativeBindClearsMissingIdBeforeItCanBeReused() {
        HomePageChoice choice = open();
        assertTrue(choice.choose(19, screens::indexOf));
        choice.forgetMissing(screens::indexOf);
        assertEquals(1, writes);
        screens.remove(Long.valueOf(19));
        assertEquals(1, choice.defaultIndex(screens::indexOf, 0));
        assertEquals(1, writes);
        choice.forgetMissing(screens::indexOf);
        screens.add(19L);
        assertEquals(1, open().defaultIndex(screens::indexOf, 0));
        assertEquals(2, writes);
    }

    @Test public void badValuesAndEarlyUnboundWorkspaceFallBackWithoutMutating() {
        for (Object value : new Object[]{-301L, -201L, "not a long", 89L}) {
            stored = value;
            HomePageChoice choice = open();
            assertEquals(1, choice.defaultIndex(screens::indexOf, 0));
            assertEquals(2, choice.defaultIndex(id -> -1, 2));
        }
        assertEquals(0, writes);
    }

    private HomePageChoice open() {
        ClassLoader loader = getClass().getClassLoader();
        SharedPreferences prefs = (SharedPreferences) Proxy.newProxyInstance(loader,
                new Class<?>[]{SharedPreferences.class}, (proxy, method, args) -> {
                    switch (method.getName()) {
                        case "getLong":
                            assertEquals("sp_key_home_id", args[0]);
                            return stored == null ? args[1] : (Long) stored;
                        case "edit":
                            return Proxy.newProxyInstance(loader,
                                    new Class<?>[]{SharedPreferences.Editor.class},
                                    (editor, write, values) -> {
                                        switch (write.getName()) {
                                            case "putLong":
                                                assertEquals("sp_key_home_id", values[0]);
                                                stored = values[1];
                                                return editor;
                                            case "remove":
                                                assertEquals("sp_key_home_id", values[0]);
                                                stored = null;
                                                return editor;
                                            case "apply":
                                                writes++;
                                                return null;
                                            default:
                                                throw new AssertionError(write.getName());
                                        }
                                    });
                        default:
                            throw new AssertionError(method.getName());
                    }
                });
        return new HomePageChoice(prefs);
    }
}
