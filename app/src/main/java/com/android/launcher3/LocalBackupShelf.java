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
import java.util.Objects;

/** Only backups explicitly saved to this app's private location are listed here. */
final class LocalBackupShelf {
    static final Object LOCK = new Object();
    // A delayed confirmation must not authorize a later same-name save, even if
    // the filesystem reuses an inode. All managed writes and removals take LOCK.
    private static long revision;
    private final Path directory;
    private final boolean notesLocation;

    LocalBackupShelf(File privateFiles) {
        this(privateFiles, false);
    }

    static LocalBackupShelf notes(File noBackupFiles) {
        return new LocalBackupShelf(noBackupFiles, true);
    }

    private LocalBackupShelf(File privateFiles, boolean notesLocation) {
        this.notesLocation = notesLocation;
        directory = privateFiles.toPath().resolve(notesLocation ? "managed_notes_backups" : "local_backups");
    }

    boolean owns(Entry record) { return directory.equals(record.directory) && notesLocation == record.notesLocation; }

    boolean contains(String title) throws IOException {
        if (!isSnapshotTitle(title)) throw new IOException("Invalid backup name");
        synchronized (LOCK) {
            if (!Files.exists(directory, LinkOption.NOFOLLOW_LINKS)) return false;
            requireDirectory();
            return Files.exists(directory.resolve(title), LinkOption.NOFOLLOW_LINKS);
        }
    }

    List<String> list() throws IOException {
        List<String> labels = new ArrayList<>();
        for (Entry entry : entries()) labels.add(entry.name);
        return labels;
    }

    interface HeaderReader {
        int read(InputStream input, long size) throws IOException;
    }

    List<Entry> entries() throws IOException {
        return entries(DesktopSnapshot::declaredSections);
    }

    List<Entry> entries(HeaderReader header) throws IOException {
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
                        if (attrs.isRegularFile()) {
                            int declared = 0;
                            try (InputStream in = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
                                declared = header.read(in, attrs.size());
                            } catch (IOException unreadable) {
                                // A damaged copy remains removable. Never authorize actions by its header.
                            }
                            records.add(new Entry(directory, notesLocation, name, attrs, revision, declared));
                        }
                    }
                }
            }
            records.sort(Comparator.comparing((Entry entry) -> entry.time).reversed()
                    .thenComparing(entry -> entry.name));
            return records;
        }
    }

    DesktopSnapshot read(String title) throws IOException {
        if (!isSnapshotTitle(title)) throw new IOException("Invalid backup name");
        synchronized (LOCK) {
            requireDirectory();
            Path path = directory.resolve(title);
            if (!Files.isRegularFile(path, LinkOption.NOFOLLOW_LINKS)) throw new IOException();
            return readBackup(path);
        }
    }

    interface RecordReader {
        DesktopSnapshot read(LocalBackupRequest.Stream<InputStream> open) throws IOException;
    }

    DesktopSnapshot read(Entry record) throws IOException {
        return read(record, open -> {
            try (InputStream input = open.open()) {
                return DesktopSnapshot.read(input);
            }
        });
    }

    DesktopSnapshot read(Entry record, RecordReader reader) throws IOException {
        return readRecord(record, reader::read);
    }

    interface RecordAction<T> {
        T read(LocalBackupRequest.Stream<InputStream> open) throws IOException;
    }

    <T> T readRecord(Entry record, RecordAction<T> reader) throws IOException {
        synchronized (LOCK) {
            return reader.read(() -> Files.newInputStream(requireMatching(record),
                    LinkOption.NOFOLLOW_LINKS));
        }
    }

    int checkedHeader(Entry record, HeaderReader header) throws IOException {
        synchronized (LOCK) {
            Path path = requireMatching(record);
            try (InputStream in = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
                try {
                    return header.read(in, record.size);
                } catch (IOException malformed) {
                    return 0;
                }
            }
        }
    }

    private static DesktopSnapshot readBackup(Path path) throws IOException {
        try (InputStream input = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
            return DesktopSnapshot.read(input);
        }
    }

    int availableSections(Entry record) throws IOException {
        synchronized (LOCK) {
            Path path = requireMatching(record);
            try (InputStream input = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
                try {
                    return DesktopSnapshot.read(input).sections;
                } catch (IOException malformed) {
                    return 0;
                }
            }
        }
    }

    void remove(Entry record) throws IOException {
        synchronized (LOCK) {
            Files.delete(requireMatching(record));
            revision++;
        }
    }

    // Stable private record only, never a path, URI or another shelf supplied by the UI.
    private Path requireMatching(Entry record) throws IOException {
        if (!owns(record) || !isSnapshotTitle(record.name)
                || record.key == null || record.revision != revision) {
            throw new IOException("Backup list has changed");
        }
        requireDirectory();
        Path path = directory.resolve(record.name);
        BasicFileAttributes attrs = Files.readAttributes(path, BasicFileAttributes.class,
                LinkOption.NOFOLLOW_LINKS);
        if (!attrs.isRegularFile() || !Objects.equals(record.key, attrs.fileKey())
                || record.size != attrs.size() || !record.time.equals(attrs.lastModifiedTime())) {
            throw new IOException("Backup record has changed");
        }
        return path;
    }

    void save(LocalBackupRequest request, DesktopSnapshot snapshot) throws IOException {
        if (snapshot.sections != request.sections || !isSnapshotTitle(request.documentTitle)) {
            throw new IOException("Invalid backup scope or name");
        }
        saveRecord(request.documentTitle, (output, readback) ->
                LocalBackupRequest.export(snapshot, output, readback), Publish::run);
    }

    void saveWithNotesNameFence(File noBackupFiles, LocalBackupRequest request, DesktopSnapshot snapshot)
            throws IOException {
        synchronized (LOCK) {
            if (notes(noBackupFiles).contains(request.documentTitle)) {
                throw new FileAlreadyExistsException(request.documentTitle);
            }
            save(request, snapshot);
        }
    }

    interface RecordWriter {
        void write(LocalBackupRequest.Stream<java.io.OutputStream> output,
                LocalBackupRequest.Stream<InputStream> readback) throws IOException;
    }
    interface Publish { void run() throws IOException; }
    interface CommitFence { void publish(Publish mutation) throws IOException; }

    void saveRecord(String title, RecordWriter writer, CommitFence fence) throws IOException {
        if (!isSnapshotTitle(title)) throw new IOException("Invalid backup name");
        synchronized (LOCK) {
            if (!Files.exists(directory, LinkOption.NOFOLLOW_LINKS)) Files.createDirectory(directory);
            requireDirectory();
            Path target = directory.resolve(title);
            if (Files.exists(target, LinkOption.NOFOLLOW_LINKS)) {
                throw new FileAlreadyExistsException(title);
            }
            if (notesLocation) clearAbandonedNotesDrafts();
            Path temporary = Files.createTempFile(directory, "backup-", ".tmp");
            try {
                writer.write(() -> new FileOutputStream(temporary.toFile()) {
                    @Override public void close() throws IOException {
                        try {
                            getFD().sync();
                        } finally {
                            super.close();
                        }
                    }
                }, () -> Files.newInputStream(temporary));
                // Only this same-process owner writes the private directory. An ordinary or
                // Notes-specific fence must admit this exact atomic publication once.
                boolean[] published = {false};
                fence.publish(() -> {
                    if (published[0] || Files.exists(target, LinkOption.NOFOLLOW_LINKS)) {
                        throw new IOException("Backup already published or replaced");
                    }
                    Files.move(temporary, target, StandardCopyOption.ATOMIC_MOVE);
                    published[0] = true;
                    revision++;
                });
                if (!published[0]) throw new IOException("Backup publication not admitted");
            } finally {
                Files.deleteIfExists(temporary);
            }
        }
    }

    private void clearAbandonedNotesDrafts() throws IOException {
        // Only exact generated temp files in the dedicated root, under the same-process
        // writer lock. An interrupted process never published these as managed records.
        try (DirectoryStream<Path> drafts = Files.newDirectoryStream(directory, "backup-*.tmp")) {
            for (Path draft : drafts) {
                if (Files.isRegularFile(draft, LinkOption.NOFOLLOW_LINKS)) Files.delete(draft);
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

    static final class Entry {
        final String name;
        final int declaredSections;
        private final Path directory;
        final boolean notesLocation;
        private final FileTime time;
        private final long size, revision;
        private final Object key;

        long modifiedMillis() { return time.toMillis(); }
        String listKey() { return (notesLocation ? "notes:" : "desktop:") + name; }

        // UI continuity only. Opening or deleting still requires the fresh revision.
        boolean sameListedFile(Entry other) {
            return directory.equals(other.directory) && notesLocation == other.notesLocation
                    && name.equals(other.name) && key != null
                    && key.equals(other.key) && size == other.size && time.equals(other.time);
        }

        private Entry(Path directory, boolean notesLocation, String name, BasicFileAttributes attrs,
                long revision, int sections) {
            this.declaredSections = sections;
            this.directory = directory;
            this.notesLocation = notesLocation;
            this.name = name;
            this.time = attrs.lastModifiedTime();
            this.size = attrs.size();
            this.revision = revision;
            this.key = attrs.fileKey();
        }
    }
}
