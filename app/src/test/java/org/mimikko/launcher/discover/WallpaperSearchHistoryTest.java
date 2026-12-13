package org.mimikko.launcher.discover;

import org.junit.Rule;
import org.junit.Test;
import org.junit.rules.TemporaryFolder;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

import static org.junit.Assert.*;

public class WallpaperSearchHistoryTest {
    @Rule public TemporaryFolder folder = new TemporaryFolder();

    @Test public void storesOnlySubmittedNonblankTermsAndRetainsCase() throws Exception {
        Path local = folder.newFolder().toPath();
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        assertNull(history.submit(" \n "));
        assertEquals(Collections.emptyList(), history.read());
        assertEquals("Sky", history.submit("  Sky "));
        history.submit("sky");
        assertEquals(Arrays.asList("sky", "Sky"), history.read());
    }

    @Test public void replaysFromDiskAndKeepsOnlyEightExactTerms() throws Exception {
        Path local = folder.newFolder().toPath();
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        for (int i = 0; i < 9; i++) history.submit("sample" + i);
        assertEquals(Arrays.asList("sample8", "sample7", "sample6", "sample5", "sample4",
                "sample3", "sample2", "sample1"), new WallpaperSearchHistory(local).read());
        new WallpaperSearchHistory(local).submit("sample3");
        assertEquals(Arrays.asList("sample3", "sample8", "sample7", "sample6", "sample5", "sample4",
                "sample2", "sample1"), new WallpaperSearchHistory(local).read());
    }

    @Test public void deleteAndClearDoNotChangeAppliedWallpaper() throws Exception {
        Path local = folder.newFolder().toPath();
        Path wallpaper = Files.write(local.resolve("home-scene"), new byte[] {66});
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        history.submit("first");
        history.submit("second");
        history.remove("first");
        history.remove("missing");
        assertEquals(Collections.singletonList("second"), new WallpaperSearchHistory(local).read());
        history.clear();
        assertEquals(Collections.emptyList(), new WallpaperSearchHistory(local).read());
        assertArrayEquals(new byte[] {66}, Files.readAllBytes(wallpaper));
    }

    @Test public void clearRemovesOnlyTheKnownIncompleteWriteWithOrWithoutARecord()
            throws Exception {
        Path local = folder.newFolder().toPath();
        Path pending = local.resolve("wallpaper-search.pending");
        Path separate = Files.write(local.resolve("wallpaper-search.unrelated"), new byte[]{7});
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        Files.write(pending, new byte[]{0});
        history.clear();
        assertFalse(Files.exists(pending));
        assertTrue(Files.exists(separate));
        history.submit("complete");
        Files.write(pending, new byte[]{1});
        history.clear();
        assertFalse(Files.exists(pending));
        assertTrue(history.read().isEmpty());
        assertTrue(Files.exists(separate));
    }

    @Test public void openingRecoversAnIncompleteWriteEvenWithNoVisibleHistory() throws Exception {
        Path local = folder.newFolder().toPath();
        Path stale = Files.write(local.resolve("wallpaper-search.pending"), new byte[]{1, 2});
        Path other = Files.write(local.resolve("wallpaper-search.other"), new byte[]{3});
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        assertTrue(history.read().isEmpty());
        assertFalse(Files.exists(stale));
        assertTrue(Files.exists(other));

        history.submit("retained");
        Files.write(stale, new byte[]{5});
        assertEquals(Collections.singletonList("retained"),
                new WallpaperSearchHistory(local).read());
        assertFalse(Files.exists(stale));
        assertTrue(Files.exists(other));
    }

    @Test public void committingAfterAnInterruptedWriteNeverReadsTheIncompleteFile()
            throws Exception {
        Path local = folder.newFolder().toPath();
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        history.submit("complete");
        Path pending = Files.write(local.resolve("wallpaper-search.pending"), new byte[]{1, 2});
        assertEquals("next", history.submit("next"));
        assertFalse(Files.exists(pending));
        assertEquals(Arrays.asList("next", "complete"), new WallpaperSearchHistory(local).read());
    }

    @Test public void concurrentOwnersWithinOneProcessDoNotLoseAWrite() throws Exception {
        Path local = folder.newFolder().toPath();
        ExecutorService pool = Executors.newFixedThreadPool(4);
        try {
            List<Future<String>> writes = new ArrayList<>();
            for (int i = 0; i < 8; i++) {
                String term = "test-" + i;
                writes.add(pool.submit(() -> new WallpaperSearchHistory(local).submit(term)));
            }
            Set<String> expected = new HashSet<>();
            for (Future<String> write : writes) expected.add(write.get());
            assertEquals(expected, new HashSet<>(new WallpaperSearchHistory(local).read()));
            assertFalse(Files.exists(local.resolve("wallpaper-search.pending")));
        } finally {
            pool.shutdownNow();
        }
    }

    @Test public void malformedPriorStateIsNotOverwrittenWithoutAnExplicitClear() throws Exception {
        Path local = folder.newFolder().toPath();
        byte[] broken = {0, 1, 2};
        Path record = Files.write(local.resolve("wallpaper-search"), broken);
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        try {
            history.submit("replacement");
            fail("must not overwrite malformed history");
        } catch (IOException expected) {
            assertArrayEquals(broken, Files.readAllBytes(record));
        }
        history.clear();
        assertEquals("replacement", history.submit("replacement"));
    }

    @Test public void boundsRecordAndRoundTripsNonAscii() throws Exception {
        Path local = folder.newFolder().toPath();
        WallpaperSearchHistory history = new WallpaperSearchHistory(local);
        String term = "淡蓝 云 💫";
        assertEquals(term, history.submit(term));
        assertEquals(Collections.singletonList(term), new WallpaperSearchHistory(local).read());
        try {
            history.submit(String.join("", Collections.nCopies(161, "x")));
            fail("overlong query");
        } catch (IllegalArgumentException expected) {
            assertEquals(Collections.singletonList(term), history.read());
        }
    }
}
