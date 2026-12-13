package com.android.launcher3;

import static org.junit.Assert.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.Arrays;

import org.junit.Rule;
import org.junit.Test;
import org.junit.rules.TemporaryFolder;

public final class CaptureFileTest {
    @Rule public final TemporaryFolder folder = new TemporaryFolder();

    @Test public void onlyExistingPrivateRandomCapturesCanBeRestored() throws Exception {
        File cache = folder.getRoot().getCanonicalFile();
        File one = CaptureFile.create(cache);
        File two = CaptureFile.create(cache);
        assertNotEquals(one, two);
        assertEquals(new File(cache, "camera-capture"), one.getParentFile());
        assertTrue(one.isFile());
        assertEquals(one, CaptureFile.find(cache, one.getName()));
        for (String other : Arrays.asList(null, "", "x.jpg", one.getPath(),
                "../" + one.getName(), "sub/" + one.getName(), one.getName() + ".jpg",
                "00000000-0000-0000-0000-000000000000.jpg")) {
            assertNull(CaptureFile.find(cache, other));
        }
        assertTrue(one.delete());
        assertNull(CaptureFile.find(cache, one.getName()));
        assertEquals(two, CaptureFile.find(cache, two.getName()));
    }

    @Test public void orphanScanPreservesTheRestoredFileNewerShotsAndUnrelatedData() throws Exception {
        File cache = folder.getRoot().getCanonicalFile();
        File old = CaptureFile.create(cache);
        File pending = CaptureFile.create(cache);
        File fresh = CaptureFile.create(cache);
        File other = new File(old.getParentFile(), "unrelated.jpg");
        assertTrue(other.createNewFile());
        long now = System.currentTimeMillis();
        for (File f : Arrays.asList(old, pending, other)) assertTrue(f.setLastModified(now - 90000000));
        assertEquals(Arrays.asList(old), CaptureFile.expired(cache, pending, now));
        assertTrue(pending.exists() && fresh.exists() && other.exists());
    }

    @Test public void aBlockedCacheDirectoryNeverOverwritesAnExistingFile() throws Exception {
        File cache = folder.getRoot();
        File kept = folder.newFile("camera-capture");
        Files.write(kept.toPath(), new byte[] {1, 2, 3});
        assertThrows(IOException.class, () -> CaptureFile.create(cache));
        assertArrayEquals(new byte[] {1, 2, 3}, Files.readAllBytes(kept.toPath()));
    }
}
