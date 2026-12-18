package org.mimikko.launcher.planner;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;

import static java.nio.file.LinkOption.NOFOLLOW_LINKS;
import static java.nio.file.StandardCopyOption.ATOMIC_MOVE;

/** App-private Notes copies. A fresh slot is the no-replacement boundary, not a provider receipt. */
final class NotebookBackupFiles {
    private static final String NAME = "Notes.mnb";
    private static final String DRAFT = "writing";
    private static final int LIMIT = 16;
    private static final long SHARE_LIFETIME = 24 * 60 * 60 * 1000L;
    private static final Object LOCK = new Object();
    private final Path root;

    static final class Saved {
        final String id;
        final long created;
        private Saved(String id, long created) { this.id = id; this.created = created; }
    }

    NotebookBackupFiles(File noBackupDirectory) {
        root = noBackupDirectory.toPath().resolve("notes-backups");
    }

    List<Saved> list() throws IOException {
        synchronized (LOCK) {
            return listLocked();
        }
    }

    private List<Saved> listLocked() throws IOException {
        List<Saved> result = new ArrayList<>();
        if (!Files.exists(root, NOFOLLOW_LINKS)) return result;
        if (!Files.isDirectory(root, NOFOLLOW_LINKS)) throw new IOException();
        try (DirectoryStream<Path> slots = Files.newDirectoryStream(root, "note-*")) {
            for (Path slot : slots) {
                Path file = slot.resolve(NAME);
                if (Files.isDirectory(slot, NOFOLLOW_LINKS) && Files.isRegularFile(file, NOFOLLOW_LINKS)) {
                    result.add(new Saved(slot.getFileName().toString(),
                            Files.getLastModifiedTime(file, NOFOLLOW_LINKS).toMillis()));
                }
            }
        }
        result.sort(Comparator.comparingLong((Saved record) -> record.created).reversed()
                .thenComparing(record -> record.id));
        return result;
    }

    interface Publish { void run() throws IOException; }
    interface CommitFence { void publish(Publish mutation) throws IOException; }

    Saved save(byte[] bytes, CommitFence owner) throws IOException {
        // Reject outside this app's own MNB1 data contract before creating any disk entry.
        NotebookArchive.read(new ByteArrayInputStream(bytes));
        synchronized (LOCK) {
            directory(root);
            if (listLocked().size() >= LIMIT) throw new IOException("Managed Notes backup shelf is full");
            // Interrupted drafts never count as backups. Clean only this app's exact unfinished slots.
            try (DirectoryStream<Path> slots = Files.newDirectoryStream(root, "note-*")) {
                for (Path slot : slots) {
                    if (Files.isDirectory(slot, NOFOLLOW_LINKS)
                            && !Files.exists(slot.resolve(NAME), NOFOLLOW_LINKS)) clearSlot(slot, false);
                }
            }
            Path slot = Files.createTempDirectory(root, "note-");
            Path file = commit(slot, bytes, owner);
            return new Saved(slot.getFileName().toString(), Files.getLastModifiedTime(file, NOFOLLOW_LINKS).toMillis());
        }
    }

    NotebookArchive read(Saved record) throws IOException {
        synchronized (LOCK) {
            return readFile(file(record));
        }
    }

    void delete(Saved record) throws IOException {
        synchronized (LOCK) {
            Path file = file(record);
            // The owner elected to delete this one immutable slot, not an entry or any other copy.
            Files.delete(file);
            clearSlot(file.getParent(), false);
        }
    }

    File stage(Saved record, File cache, long now) throws IOException {
        synchronized (LOCK) {
            // Never grant the managed file (in noBackupFilesDir), even temporarily.
            byte[] bytes = readFile(file(record)).encode();
            Path shares = cache.toPath().resolve("backup-share");
            directory(shares);
            int active = 0;
            try (DirectoryStream<Path> slots = Files.newDirectoryStream(shares, "notes-*")) {
                for (Path slot : slots) {
                    if (!Files.isDirectory(slot, NOFOLLOW_LINKS)) continue;
                    if (Files.getLastModifiedTime(slot, NOFOLLOW_LINKS).toMillis() < now - SHARE_LIFETIME) {
                        clearSlot(slot, true);
                    }
                    if (Files.exists(slot, NOFOLLOW_LINKS)) active++;
                }
            }
            if (active >= LIMIT) throw new IOException("Notes share cache is full");
            Path slot = Files.createTempDirectory(shares, "notes-");
            Path file = commit(slot, bytes, Publish::run);
            Files.setLastModifiedTime(slot, FileTime.fromMillis(now));
            return file.toFile();
        }
    }

    private Path file(Saved record) throws IOException {
        Path slot = root.resolve(record.id);
        Path file = slot.resolve(NAME);
        if (!Files.isDirectory(root, NOFOLLOW_LINKS) || !Files.isDirectory(slot, NOFOLLOW_LINKS)
                || !Files.isRegularFile(file, NOFOLLOW_LINKS)) throw new IOException("Notes backup no longer exists");
        return file;
    }

    private static NotebookArchive readFile(Path path) throws IOException {
        try (InputStream input = Files.newInputStream(path, NOFOLLOW_LINKS)) {
            return NotebookArchive.read(input);
        }
    }

    private static void directory(Path path) throws IOException {
        if (!Files.exists(path, NOFOLLOW_LINKS)) Files.createDirectories(path);
        if (!Files.isDirectory(path, NOFOLLOW_LINKS)) throw new IOException();
    }

    private static Path commit(Path freshSlot, byte[] bytes, CommitFence owner) throws IOException {
        Path file = freshSlot.resolve(NAME);
        Path draft = freshSlot.resolve(DRAFT);
        boolean done = false;
        try {
            Files.createFile(draft);
            try (FileOutputStream out = new FileOutputStream(draft.toFile())) {
                out.write(bytes);
                out.getFD().sync();
            }
            if (!Arrays.equals(bytes, readFile(draft).encode())) throw new IOException();
            // Only within a newly allocated app-private slot. No fallback to a non-atomic publish.
            owner.publish(() -> Files.move(draft, file, ATOMIC_MOVE));
            done = true;
            return file;
        } finally {
            if (!done) clearSlot(freshSlot, false);
        }
    }

    private static void clearSlot(Path slot, boolean cachedCopy) {
        try {
            if (cachedCopy && Files.isRegularFile(slot.resolve(NAME), NOFOLLOW_LINKS)) Files.delete(slot.resolve(NAME));
            if (Files.isRegularFile(slot.resolve(DRAFT), NOFOLLOW_LINKS)) Files.delete(slot.resolve(DRAFT));
            Files.deleteIfExists(slot);
        } catch (IOException | SecurityException unavailable) {
            // Never delete anything beyond the two fixed filenames in this known slot.
        }
    }
}
