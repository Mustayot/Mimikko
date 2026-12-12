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
        store.save(store.read().apply(new Page(Item.HILLS, "Hills", "Green", true)));
        Files.write(root.resolve("home-scene.tmp"), new byte[] {1, 2});
        assertEquals(Item.HILLS, new WallpaperFile(root).read().active);
        store.save(store.read().apply(new Page(Item.HARBOR, "Harbor", "Blue", true)));
        assertEquals(Arrays.asList(Item.HARBOR, Item.HILLS), new WallpaperFile(root).read().recent);
    }

    @Test public void cannotReplaceRecordOnFailedWrite() throws IOException {
        Path root = privateFiles.getRoot().toPath();
        WallpaperFile store = new WallpaperFile(root);
        store.save(store.read().apply(new Page(Item.HILLS, "Hills", "Green", true)));
        Files.createDirectory(root.resolve("home-scene.tmp"));
        assertThrows(IOException.class, () -> store.save(store.read().apply(null)));
        assertEquals(Item.HILLS, new WallpaperFile(root).read().active);
    }
}
