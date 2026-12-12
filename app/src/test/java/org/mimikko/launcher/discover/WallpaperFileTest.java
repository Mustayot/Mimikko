package org.mimikko.launcher.discover;

import static org.junit.Assert.*;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;

import org.junit.Rule;
import org.junit.Test;
import org.junit.rules.TemporaryFolder;

import org.mimikko.launcher.discover.Catalog.Item;
import org.mimikko.launcher.discover.Catalog.Page;

public class WallpaperFileTest {
    @Rule public TemporaryFolder privateFiles = new TemporaryFolder();

    @Test public void reopenAndInterruptedWriteRetainLastConfirmedChoice() throws IOException {
        Path root = privateFiles.getRoot().toPath();
        WallpaperFile store = new WallpaperFile(root);
        assertNull(store.read().active);
        store.choose(new Page(Item.HILLS, "Hills", "Green", true));
        Files.write(root.resolve("home-scene.tmp"), new byte[] {1, 2});
        assertEquals(Item.HILLS, new WallpaperFile(root).read().active);
        store.choose(new Page(Item.HARBOR, "Harbor", "Blue", true));
        assertEquals(Arrays.asList(Item.HARBOR, Item.HILLS), new WallpaperFile(root).read().recent);
    }

    @Test public void cannotReplaceRecordOnFailedWrite() throws IOException {
        Path root = privateFiles.getRoot().toPath();
        WallpaperFile store = new WallpaperFile(root);
        store.choose(new Page(Item.HILLS, "Hills", "Green", true));
        Files.createDirectory(root.resolve("home-scene.tmp"));
        assertThrows(IOException.class, () -> store.choose(null));
        assertEquals(Item.HILLS, new WallpaperFile(root).read().active);
    }

    @Test public void directRecommendationCannotOverwriteAnUnreadableSelection() throws IOException {
        Path root = privateFiles.getRoot().toPath();
        Path record = root.resolve("home-scene");
        WallpaperFile store = new WallpaperFile(root);
        Page recommended = new Page(Item.HARBOR, "Harbor", "Blue", true);
        byte[] incomplete = {1, 2};
        Files.write(record, incomplete);
        assertThrows(IllegalArgumentException.class, () -> store.choose(recommended));
        assertThrows(IllegalArgumentException.class, () -> store.choose(null));
        assertArrayEquals(incomplete, Files.readAllBytes(record));
        store.clearHistory();
        assertNull(store.read().active);
        store.choose(recommended);
        assertEquals(Item.HARBOR, store.read().active);
    }

    @Test public void readFailureAfterPreviewDoesNotReplaceTheRecord() throws IOException {
        Path root = privateFiles.getRoot().toPath();
        WallpaperFile store = new WallpaperFile(root);
        assertNull(store.read().active);
        Path record = Files.createDirectory(root.resolve("home-scene"));
        assertThrows(IOException.class,
                () -> store.choose(new Page(Item.HARBOR, "Harbor", "Blue", true)));
        assertTrue(Files.isDirectory(record));
    }
}
