package com.android.launcher3;

import static org.junit.Assert.*;

import org.junit.Rule;
import org.junit.Test;
import org.junit.rules.TemporaryFolder;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;
import java.util.Arrays;

public class LocalBackupShelfTest {
    @Rule public TemporaryFolder folder = new TemporaryFolder();

    private LocalBackupShelf shelf() {
        return new LocalBackupShelf(folder.getRoot());
    }

    private DesktopSnapshot save(String name, int mask) throws IOException {
        DesktopSnapshot snapshot = new DesktopSnapshot(0, false).select(mask);
        shelf().save(new LocalBackupRequest(name, mask), snapshot);
        return snapshot;
    }

    @Test public void newlyOpenedShelfListsAndReloadsOnlySavedFiles() throws IOException {
        assertTrue(shelf().list().isEmpty());
        DesktopSnapshot home = save("旧桌面", DesktopSnapshot.HOME);
        DesktopSnapshot both = save("New layout.mmd", DesktopSnapshot.BOTH);
        Path directory = folder.getRoot().toPath().resolve("local_backups");
        Files.setLastModifiedTime(directory.resolve("旧桌面.mmd"), FileTime.fromMillis(10));
        Files.setLastModifiedTime(directory.resolve("New layout.mmd"), FileTime.fromMillis(20));
        Files.write(directory.resolve("partial.tmp"), new byte[]{0});
        Files.createDirectory(directory.resolve("directory.mmd"));
        assertEquals(Arrays.asList("New layout.mmd", "旧桌面.mmd"), shelf().list());
        assertArrayEquals(home.encode(), shelf().read("旧桌面.mmd").encode());
        assertArrayEquals(both.encode(), shelf().read("New layout.mmd").encode());
    }

    @Test public void duplicateCannotOverwriteEvenWhenItsSectionsDiffer() throws IOException {
        DesktopSnapshot old = save("Layout", DesktopSnapshot.HOME);
        assertThrows(java.nio.file.FileAlreadyExistsException.class, () ->
                save("Layout.mmd", DesktopSnapshot.SETTINGS));
        assertArrayEquals(old.encode(), shelf().read("Layout.mmd").encode());
        assertEquals(1, shelf().list().size());
    }

    @Test public void malformedDataAndPathsNeverBecomeAUsableRestore() throws IOException {
        save("Layout", DesktopSnapshot.SETTINGS);
        Path dir = folder.getRoot().toPath().resolve("local_backups");
        Files.write(dir.resolve("Layout.mmd"), new byte[]{0, 1, 2});
        assertThrows(IOException.class, () -> shelf().read("Layout.mmd"));
        assertThrows(IOException.class, () -> shelf().read("../Layout.mmd"));
        assertThrows(IOException.class, () -> shelf().read("unknown.mmd"));
        assertThrows(IOException.class, () -> shelf().read("Layout.shed"));
    }

    @Test public void roleAndShapeMustBeConsistentBeforeWriting() throws IOException {
        LocalBackupRequest request = new LocalBackupRequest("No partial", DesktopSnapshot.HOME);
        DesktopSnapshot bogus = new DesktopSnapshot(0, false);
        assertThrows(IOException.class, () -> shelf().save(request, bogus));
        assertTrue(shelf().list().isEmpty());
    }
}
