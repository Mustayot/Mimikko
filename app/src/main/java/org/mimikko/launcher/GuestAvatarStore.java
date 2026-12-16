package org.mimikko.launcher;

import java.io.DataInputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.attribute.BasicFileAttributes;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;

import static java.nio.file.LinkOption.NOFOLLOW_LINKS;
import static java.nio.file.StandardCopyOption.ATOMIC_MOVE;
import static java.nio.file.StandardCopyOption.REPLACE_EXISTING;
import static java.nio.file.StandardOpenOption.WRITE;

/** One private guest-only avatar record, not a launcher profile, account or asset package. */
public final class GuestAvatarStore {
    public static final int SIZE = 200;
    private static final int MAX_PNG = 192 * 1024;
    private static final int MAGIC = 0x47415601; // GAV1
    private static final int HASH = 32;
    private static final int HEADER = 4 + 8 + 4 + HASH;
    private static final byte[] PNG = {(byte) 137, 80, 78, 71, 13, 10, 26, 10};
    private static final Object LOCK = new Object();
    private final Path record;

    public interface Fence { void check() throws IOException; }
    public static final class Stale extends IOException { }
    public static final class Interrupted extends IOException { }

    public static final class Snapshot {
        public final long generation;
        private final byte[] image;
        private Snapshot(long generation, byte[] image) {
            this.generation = generation;
            this.image = image;
        }
        public boolean hasImage() { return image != null; }
        public byte[] png() { return image == null ? null : image.clone(); }
    }

    public GuestAvatarStore(Path noBackupFiles) {
        record = noBackupFiles.resolve("guest-avatar");
    }

    public Snapshot read() throws IOException {
        synchronized (LOCK) {
            return current();
        }
    }

    public Snapshot replace(long expected, byte[] croppedPng, Fence fence) throws IOException {
        if (croppedPng == null || croppedPng.length > MAX_PNG) throw new IOException("Invalid guest avatar");
        byte[] image = croppedPng.clone();
        validateImage(image);
        return save(expected, image, fence);
    }

    public Snapshot clear(long expected, Fence fence) throws IOException {
        return save(expected, null, fence);
    }

    private Snapshot save(long expected, byte[] image, Fence fence) throws IOException {
        synchronized (LOCK) {
            Snapshot prior = current();
            if (prior.generation != expected) throw new Stale();
            fence.check();
            long revision = Math.incrementExact(prior.generation);
            byte[] bytes = image == null ? new byte[0] : image;
            ByteBuffer content = ByteBuffer.allocate(HEADER + bytes.length);
            content.putInt(MAGIC).putLong(revision).putInt(bytes.length).put(digest(bytes)).put(bytes).flip();
            Path draft = Files.createTempFile(record.getParent(), "guest-avatar-", ".pending");
            try {
                try (FileChannel file = FileChannel.open(draft, WRITE, NOFOLLOW_LINKS)) {
                    while (content.hasRemaining()) if (file.write(content) == 0) throw new IOException();
                    file.force(true);
                }
                fence.check();
                Files.move(draft, record, ATOMIC_MOVE, REPLACE_EXISTING);
            } finally {
                try { Files.deleteIfExists(draft); }
                catch (IOException | SecurityException unavailable) {
                    // A confirmed record was already published, or the draft was never visible.
                }
            }
            return new Snapshot(revision, image);
        }
    }

    private Snapshot current() throws IOException {
        BasicFileAttributes attrs;
        try {
            attrs = Files.readAttributes(record, BasicFileAttributes.class, NOFOLLOW_LINKS);
        } catch (NoSuchFileException empty) {
            return new Snapshot(0, null);
        }
        if (!attrs.isRegularFile() || attrs.size() < HEADER || attrs.size() > HEADER + MAX_PNG) {
            throw new IOException("Invalid guest avatar record");
        }
        try (DataInputStream file = new DataInputStream(Files.newInputStream(record, NOFOLLOW_LINKS))) {
            if (file.readInt() != MAGIC) throw new IOException("Unknown guest avatar version");
            long revision = file.readLong();
            int length = file.readInt();
            if (revision <= 0 || length < 0 || length != attrs.size() - HEADER) throw new IOException();
            byte[] hash = new byte[HASH], image = new byte[length];
            file.readFully(hash);
            file.readFully(image);
            if (file.read() != -1 || !MessageDigest.isEqual(hash, digest(image))) throw new IOException();
            if (length != 0) validateImage(image);
            return new Snapshot(revision, length == 0 ? null : image);
        }
    }

    private static void validateImage(byte[] png) throws IOException {
        if (png.length < 45 || png.length > MAX_PNG || !Arrays.equals(PNG, Arrays.copyOf(png, 8))) {
            throw new IOException("Invalid guest avatar PNG");
        }
        ByteBuffer header = ByteBuffer.wrap(png);
        header.position(8);
        if (header.getInt() != 13 || header.getInt() != 0x49484452) throw new IOException();
        int width = header.getInt(), height = header.getInt();
        if (width < 1 || width > SIZE || width != height) throw new IOException("Guest avatar must be square");
        if (header.getInt(png.length - 12) != 0 || header.getInt(png.length - 8) != 0x49454e44) {
            throw new IOException("Incomplete guest avatar PNG");
        }
    }

    private static byte[] digest(byte[] png) {
        try { return MessageDigest.getInstance("SHA-256").digest(png); }
        catch (NoSuchAlgorithmException unavailable) { throw new IllegalStateException(unavailable); }
    }
}
