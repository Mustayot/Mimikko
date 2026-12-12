package org.mimikko.launcher.discover;

import static org.junit.Assert.*;
import static org.mimikko.launcher.discover.Catalog.Item.*;

import org.junit.Test;

import java.time.LocalDate;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

import org.mimikko.launcher.discover.Catalog.History;
import org.mimikko.launcher.discover.Catalog.Item;
import org.mimikko.launcher.discover.Catalog.Kind;
import org.mimikko.launcher.discover.Catalog.Page;

public class CatalogTest {
    private static Page[] entries() {
        Page[] pages = new Page[Item.values().length];
        for (Item item : Item.values()) {
            String title = item == HARBOR ? "Quiet Harbor" : item.name();
            pages[item.ordinal()] = new Page(item, title, "夜色 " + item.id, item != HILLS);
        }
        return pages;
    }

    @Test public void allRoutesHaveStableKeysAndSearchUsesLocalizedText() {
        Catalog catalog = new Catalog(1, entries());
        Set<String> ids = new HashSet<>();
        for (Item item : Item.values()) assertTrue(ids.add(item.id));
        for (Kind kind : Kind.values()) assertFalse(catalog.find(kind, "").isEmpty());
        assertEquals(HARBOR, catalog.find(Kind.WALLPAPER, " quiet ").get(0).item);
        assertEquals(2, catalog.find(Kind.WALLPAPER, "夜色").size());
        assertTrue(catalog.find(Kind.WALLPAPER, "help").isEmpty());
    }

    @Test public void malformedCatalogRejectedAsAUnit() {
        assertThrows(IllegalArgumentException.class, () -> new Catalog(2, entries()));
        assertThrows(IllegalArgumentException.class, () -> new Catalog(1));
        Page[] pages = entries();
        pages[1] = pages[0];
        assertThrows(IllegalArgumentException.class, () -> new Catalog(1, pages));
        assertThrows(IllegalArgumentException.class, () -> new Page(TIDE, "Post", " ", true));
    }

    @Test public void previewAndUnavailableChoicesCannotReplaceSavedWallpaper() {
        Catalog catalog = new Catalog(1, entries());
        History saved = History.read(null).apply(catalog.get(HARBOR));
        Page missing = catalog.get(HILLS);
        assertThrows(IllegalArgumentException.class, () -> saved.apply(missing));
        assertThrows(IllegalArgumentException.class, () -> saved.apply(catalog.get(PICK)));
        History draft = saved.apply(new Page(HILLS, "Hills", "Green", true));
        assertEquals("1,sky.harbor,sky.harbor", saved.encode());
        assertEquals(Arrays.asList(HILLS, HARBOR), History.read(draft.encode()).recent);
        History system = draft.apply(catalog.get(HARBOR)).apply(null);
        History restored = History.read(system.encode());
        assertNull(restored.active);
        assertEquals(Arrays.asList(HARBOR, HILLS), restored.recent);
        assertEquals(Collections.emptyList(), History.read(null).recent);
    }

    @Test public void rejectInvalidHistory() {
        for (String entry : new String[] {"", "2,", "1,sky.hills", "1,,post.tide",
                "1,,sky.hills,sky.hills", "1,sky.harbor,sky.hills"}) {
            assertThrows(IllegalArgumentException.class, () -> History.read(entry));
        }
    }

    @Test public void postcardIsExactlyTheDisplayedTextEvenAcrossMidnight() {
        Catalog catalog = new Catalog(1, entries());
        LocalDate day = LocalDate.of(2026, 12, 12);
        Page selected = catalog.daily(day);
        assertNotSame(selected, catalog.daily(day.plusDays(1)));
        assertSame(selected, catalog.daily(day.plusDays(3)));
        assertEquals("夜色 " + selected.item.id, selected.shareText());
        for (Item item : Item.values()) {
            if (item.kind != Kind.DAILY) {
                assertThrows(IllegalStateException.class, catalog.get(item)::shareText);
            }
        }
        assertThrows(IllegalStateException.class, new Page(TIDE, "Post", "Gone", false)::shareText);
    }
}
