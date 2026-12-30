package com.android.launcher3;

import java.io.File;
import java.io.IOException;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;

/** Verified, bounded copy for M159. Never grant access to the managed file itself. */
final class BackupShare {
    private static final int MAX_COPIES = 16;
    private static final long RETENTION = 24 * 60 * 60 * 1000L;

    static synchronized Copy prepare(File cache, LocalBackupShelf shelf, LocalBackupShelf.Entry record,
            long now) throws IOException {
        if (cache == null) throw new IOException("App cache unavailable");
        if (record.notesLocation) throw new IOException("Private Notes shelf cannot be shared");
        DesktopSnapshot snapshot = shelf.read(record);
        if (snapshot.includes(DesktopSnapshot.WALLPAPER)) throw new IOException("Private wallpaper copy");
        Path directory = cache.toPath().resolve("backup-share");
        if (!Files.exists(directory, LinkOption.NOFOLLOW_LINKS)) Files.createDirectory(directory);
        if (!Files.isDirectory(directory, LinkOption.NOFOLLOW_LINKS)) throw new IOException();

        int retained = 0;
        // Do not remove a recent copy: the receiver may still be reading it.
        try (DirectoryStream<Path> slots = Files.newDirectoryStream(directory, "share-*")) {
            for (Path slot : slots) {
                if (!Files.isDirectory(slot, LinkOption.NOFOLLOW_LINKS)) continue;
                if (Files.getLastModifiedTime(slot, LinkOption.NOFOLLOW_LINKS).toMillis() < now - RETENTION) {
                    removeExpiredSlot(slot);
                }
                if (Files.exists(slot, LinkOption.NOFOLLOW_LINKS)) retained++;
            }
        }
        if (retained >= MAX_COPIES) throw new IOException("Backup share cache is full");

        Path slot = Files.createTempDirectory(directory, "share-");
        Copy copy = new Copy(slot.resolve(record.name));
        boolean ready = false;
        try {
            LocalBackupRequest.export(snapshot, () -> Files.newOutputStream(copy.path),
                    () -> Files.newInputStream(copy.path, LinkOption.NOFOLLOW_LINKS));
            Files.setLastModifiedTime(slot, FileTime.fromMillis(now));
            ready = true;
            return copy;
        } finally {
            if (!ready) copy.discard();
        }
    }

    private static void removeExpiredSlot(Path slot) throws IOException {
        try (DirectoryStream<Path> contents = Files.newDirectoryStream(slot)) {
            for (Path file : contents) {
                if (!Files.isRegularFile(file, LinkOption.NOFOLLOW_LINKS)) return;
                Files.delete(file);
            }
        }
        Files.delete(slot);
    }

    static final class Copy {
        private final Path path;

        private Copy(Path path) {
            this.path = path;
        }

        File file() {
            return path.toFile();
        }

        void discard() {
            synchronized (BackupShare.class) {
                try {
                    Files.deleteIfExists(path);
                    Files.deleteIfExists(path.getParent());
                } catch (IOException | SecurityException unavailable) {
                    // Expired copies can be reaped at the next explicit share.
                }
            }
        }
    }
}
