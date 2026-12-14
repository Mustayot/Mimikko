package com.android.launcher3;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.DirectoryStream;
import java.nio.file.FileAlreadyExistsException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.BasicFileAttributes;
import java.nio.file.attribute.FileTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

/** Only backups explicitly saved to this app's private location are listed here. */
final class LocalBackupShelf {
    private static final Object LOCK = new Object();
    private final Path directory;

    LocalBackupShelf(File privateFiles) {
        directory = privateFiles.toPath().resolve("local_backups");
    }

    List<String> list() throws IOException {
        synchronized (LOCK) {
            List<Entry> records = new ArrayList<>();
            if (Files.exists(directory, LinkOption.NOFOLLOW_LINKS)) {
                requireDirectory();
                try (DirectoryStream<Path> paths = Files.newDirectoryStream(directory)) {
                    for (Path path : paths) {
                        String name = path.getFileName().toString();
                        if (!isSnapshotTitle(name)) continue;
                        BasicFileAttributes attrs = Files.readAttributes(path,
                                BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
                        if (attrs.isRegularFile()) records.add(new Entry(name, attrs.lastModifiedTime()));
                    }
                }
            }
            records.sort(Comparator.comparing((Entry entry) -> entry.time).reversed()
                    .thenComparing(entry -> entry.name));
            List<String> labels = new ArrayList<>();
            for (Entry record : records) labels.add(record.name);
            return labels;
        }
    }

    DesktopSnapshot read(String title) throws IOException {
        if (!isSnapshotTitle(title)) throw new IOException("Invalid backup name");
        synchronized (LOCK) {
            requireDirectory();
            Path path = directory.resolve(title);
            if (!Files.isRegularFile(path, LinkOption.NOFOLLOW_LINKS)) throw new IOException();
            try (InputStream input = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
                return DesktopSnapshot.read(input);
            }
        }
    }

    void save(LocalBackupRequest request, DesktopSnapshot snapshot) throws IOException {
        if (snapshot.sections != request.sections || !isSnapshotTitle(request.documentTitle)) {
            throw new IOException("Invalid backup scope or name");
        }
        synchronized (LOCK) {
            if (!Files.exists(directory, LinkOption.NOFOLLOW_LINKS)) Files.createDirectory(directory);
            requireDirectory();
            Path target = directory.resolve(request.documentTitle);
            if (Files.exists(target, LinkOption.NOFOLLOW_LINKS)) {
                throw new FileAlreadyExistsException(request.documentTitle);
            }
            Path temporary = Files.createTempFile(directory, "backup-", ".tmp");
            try {
                LocalBackupRequest.export(snapshot, () -> new FileOutputStream(temporary.toFile()) {
                    @Override public void close() throws IOException {
                        try {
                            getFD().sync();
                        } finally {
                            super.close();
                        }
                    }
                }, () -> Files.newInputStream(temporary));
                // Only this same-process owner writes the private directory.
                Files.move(temporary, target, StandardCopyOption.ATOMIC_MOVE);
            } finally {
                Files.deleteIfExists(temporary);
            }
        }
    }

    private void requireDirectory() throws IOException {
        if (!Files.isDirectory(directory, LinkOption.NOFOLLOW_LINKS)) throw new IOException();
    }

    private static boolean isSnapshotTitle(String name) {
        if (name == null || name.length() < 4
                || !name.regionMatches(true, name.length() - 4, ".mmd", 0, 4)) return false;
        // Accept a valid explicitly typed extension, or a valid unextended draft.
        return LocalBackupRequest.validName(name)
                || LocalBackupRequest.validName(name.substring(0, name.length() - 4));
    }

    private static final class Entry {
        final String name;
        final FileTime time;

        Entry(String name, FileTime time) {
            this.name = name;
            this.time = time;
        }
    }
}
