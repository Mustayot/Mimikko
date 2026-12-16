package org.mimikko.launcher.companion;

import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.util.HashSet;
import java.util.Objects;
import java.util.Set;

/** One small app-private record. UI commits after a qualified first frame; model I/O stays off UI. */
final class ClassicSelectionStore implements ClassicWardrobe.Store {
    private static final int LIMIT = 16 * 1024; // Active record plus last looks, no media.
    private final Path record;

    ClassicSelectionStore(Path record) { this.record = record; }

    @Override public String read() throws IOException {
        byte[] bytes = new byte[LIMIT];
        int length = 0;
        try (InputStream input = Files.newInputStream(record)) {
            while (length < bytes.length) {
                int count = input.read(bytes, length, bytes.length - length);
                if (count == -1) break;
                length += count;
            }
            if (input.read() != -1) throw new IOException("Classic selection record too large");
        } catch (NoSuchFileException absent) {
            return null;
        }
        String value = new String(bytes, 0, length, StandardCharsets.US_ASCII);
        check(value);
        return value;
    }

    @Override public synchronized boolean replace(String expected, String selection) throws IOException {
        check(selection);
        if (!Objects.equals(expected, read())) return false;
        Path temp = Files.createTempFile(record.getParent(), ".classic-selection-", ".pending");
        boolean moved = false;
        try {
            try (FileChannel channel = FileChannel.open(temp, StandardOpenOption.WRITE)) {
                ByteBuffer data = ByteBuffer.wrap(selection.getBytes(StandardCharsets.US_ASCII));
                while (data.hasRemaining()) channel.write(data);
                channel.force(true);
            }
            Files.move(temp, record, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
            moved = true;
            return true;
        } finally {
            if (!moved) Files.deleteIfExists(temp);
        }
    }

    private static void check(String selection) throws IOException {
        if (selection.length() > LIMIT) throw new IOException("Invalid Classic selection record");
        Set<String> roles = new HashSet<>();
        try {
            for (String row : selection.split("\n", -1)) {
                String[] parts = row.split(":", -1);
                if ((parts.length != 4 && parts.length != 5) || !roles.add(parts[1])) {
                    throw new IOException("Invalid Classic selection record");
                }
                for (String part : parts) ClassicAppearance.checkedId(part);
            }
        } catch (IllegalArgumentException invalid) {
            throw new IOException("Invalid Classic selection record");
        }
    }
}
