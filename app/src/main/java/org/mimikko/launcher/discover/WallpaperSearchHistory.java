package org.mimikko.launcher.discover;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.util.ArrayList;
import java.util.List;

/** Private MRU list for explicit wallpaper searches, separate from the selected scene. */
final class WallpaperSearchHistory {
    static final int MAX_LENGTH = 160;
    private static final int LIMIT = 8;
    private static final int VERSION = 1;
    private static final int MAX_BYTES = 8 + LIMIT * (2 + 3 * MAX_LENGTH);
    // One owner process, including when a previous activity is being dismissed and replaced.
    private static final Object STORAGE = new Object();
    private final Path record;
    private final Path pending;

    WallpaperSearchHistory(Path noBackupDirectory) {
        record = noBackupDirectory.resolve("wallpaper-search");
        pending = noBackupDirectory.resolve("wallpaper-search.pending");
    }

    List<String> read() throws IOException {
        synchronized (STORAGE) {
            // Opening search also recovers a process cut with no final record to clear.
            Files.deleteIfExists(pending);
            return readLocked();
        }
    }

    private List<String> readLocked() throws IOException {
        List<String> terms = new ArrayList<>();
        try (DataInputStream in = new DataInputStream(Files.newInputStream(record))) {
            if (Files.size(record) > MAX_BYTES || in.readInt() != VERSION) {
                throw new IOException("Invalid wallpaper search history");
            }
            int count = in.readInt();
            if (count < 0 || count > LIMIT) throw new IOException("Invalid history count");
            for (int i = 0; i < count; i++) {
                String term = in.readUTF();
                if (term.isEmpty() || term.length() > MAX_LENGTH || !term.equals(term.trim())
                        || terms.contains(term)) {
                    throw new IOException("Invalid history entry");
                }
                terms.add(term);
            }
            if (in.read() != -1) throw new IOException("Unexpected history suffix");
        } catch (NoSuchFileException absent) {
            // No searches yet.
        }
        return terms;
    }

    String submit(String draft) throws IOException {
        String term = draft.trim();
        if (term.isEmpty()) return null;
        if (term.length() > MAX_LENGTH) throw new IllegalArgumentException("Query too long");
        synchronized (STORAGE) {
            List<String> terms = readLocked();
            terms.remove(term);
            terms.add(0, term);
            if (terms.size() > LIMIT) terms.remove(LIMIT);
            writeLocked(terms);
            return term;
        }
    }

    void remove(String term) throws IOException {
        synchronized (STORAGE) {
            List<String> terms = readLocked();
            if (terms.remove(term)) writeLocked(terms);
        }
    }

    void clear() throws IOException {
        synchronized (STORAGE) {
            // A terminated writer may have left this exact private file without a final record.
            Files.deleteIfExists(pending);
            Files.deleteIfExists(record);
        }
    }

    private void writeLocked(List<String> terms) throws IOException {
        Files.deleteIfExists(pending); // incomplete writes are never promoted or read
        try {
            try (DataOutputStream out = new DataOutputStream(Files.newOutputStream(pending,
                    StandardOpenOption.CREATE_NEW, StandardOpenOption.WRITE))) {
                out.writeInt(VERSION);
                out.writeInt(terms.size());
                for (String term : terms) out.writeUTF(term);
            }
            Files.move(pending, record, StandardCopyOption.ATOMIC_MOVE,
                    StandardCopyOption.REPLACE_EXISTING);
        } finally {
            Files.deleteIfExists(pending);
        }
    }
}
