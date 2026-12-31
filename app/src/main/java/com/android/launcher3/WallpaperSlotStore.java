package com.android.launcher3;

import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.attribute.BasicFileAttributes;
import java.time.Instant;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import java.util.function.IntSupplier;
import java.util.function.Supplier;

import static java.nio.file.LinkOption.NOFOLLOW_LINKS;
import static java.nio.file.StandardCopyOption.ATOMIC_MOVE;
import static java.nio.file.StandardCopyOption.REPLACE_EXISTING;
import static java.nio.file.StandardOpenOption.CREATE_NEW;
import static java.nio.file.StandardOpenOption.WRITE;

/** Versioned, app-private M234 slots. Never writes to any imported document. */
final class WallpaperSlotStore {
    static final int MAX_IMAGE = 2 * 1024 * 1024;
    private static final Object LOCK = new Object();
    private static final String NO_ACCEPTED_SLOT = "";
    // Under LOCK. A newer OS acknowledgement (or a confirmed restore with no slot)
    // outranks the older durable receipt if changing that receipt fails.
    private static final Map<Path, String> UNPERSISTED_ACK = new HashMap<>();
    private final Path root, record, accepted, backupCurrent;

    interface MutationFence {
        void check() throws IOException;
    }

    interface HomeEffect {
        int apply(byte[] checkedImage) throws IOException;
    }

    interface ScheduledHomeEffect {
        int apply(byte[] checkedImage, MutationFence fence) throws IOException;
    }

    static final class Stale extends IOException { }
    static final class Interrupted extends IOException { }

    static final class Offer {
        final WallpaperSlots.Mode deck;
        final int slot;
        private final long generation;
        private final String id;
        private final boolean fromNext;
        private boolean taken;
        private Offer(WallpaperSlots state, WallpaperSlots.Mode deck, int slot, boolean fromNext) {
            this.deck = deck;
            this.slot = slot;
            generation = state.generation;
            id = state.get(deck, slot);
            this.fromNext = fromNext;
        }
    }

    static final class Applied {
        final boolean cursorRecorded;
        final WallpaperSlots state;
        private Applied(boolean cursorRecorded, WallpaperSlots state) {
            this.cursorRecorded = cursorRecorded;
            this.state = state;
        }
    }

    WallpaperSlotStore(Path noBackupFiles) {
        root = noBackupFiles.toAbsolutePath().normalize().resolve("wallpaper-slots");
        record = root.resolve("slots");
        accepted = root.resolve("accepted");
        backupCurrent = root.resolve("backup-current");
    }

    WallpaperSlots load() throws IOException {
        synchronized (LOCK) {
            return loadLocked();
        }
    }

    private WallpaperSlots loadLocked() throws IOException {
        try {
            if (!Files.readAttributes(root, BasicFileAttributes.class, NOFOLLOW_LINKS).isDirectory()) {
                throw new IOException();
            }
            return WallpaperSlots.decode(read(record, WallpaperSlots.MAX_RECORD_BYTES));
        } catch (NoSuchFileException empty) {
            return WallpaperSlots.empty();
        } catch (IllegalArgumentException invalid) {
            throw new IOException("Invalid wallpaper slot record", invalid);
        }
    }

    WallpaperSlots mode(long expected, WallpaperSlots.Mode mode, MutationFence fence) throws IOException {
        synchronized (LOCK) {
            WallpaperSlots previous = current(expected);
            return publish(previous, previous.mode(mode), fence);
        }
    }

    WallpaperSlots automaticWeekly(long expected, boolean enabled, MutationFence fence) throws IOException {
        synchronized (LOCK) {
            WallpaperSlots previous = current(expected);
            return publish(previous, previous.automaticWeekly(enabled), fence);
        }
    }

    WallpaperSlots automaticRotating(long expected, boolean enabled, MutationFence fence) throws IOException {
        synchronized (LOCK) {
            WallpaperSlots previous = current(expected);
            return publish(previous, previous.automaticRotating(enabled), fence);
        }
    }

    WallpaperSlots save(long expected, WallpaperSlots.Mode deck, int slot, byte[] imageBytes,
            MutationFence fence) throws IOException {
        WallpaperImageFormat format = WallpaperImageFormat.of(imageBytes, MAX_IMAGE);
        synchronized (LOCK) {
            WallpaperSlots previous = current(expected);
            String id = UUID.randomUUID().toString().replace("-", "");
            WallpaperSlots changed = previous.replace(deck, slot, id);
            fence.check();
            directory();
            Path asset = root.resolve(id + format.extension);
            boolean added = false;
            try {
                fence.check();
                try (FileChannel output = FileChannel.open(asset, CREATE_NEW, WRITE, NOFOLLOW_LINKS)) {
                    added = true;
                    write(output, imageBytes);
                }
                return publish(previous, changed, fence);
            } catch (IOException | RuntimeException unavailable) {
                if (added) removePrivate(asset);
                throw unavailable;
            }
        }
    }

    WallpaperSlots clear(long expected, WallpaperSlots.Mode deck, int slot, MutationFence fence) throws IOException {
        synchronized (LOCK) {
            WallpaperSlots previous = current(expected);
            return publish(previous, previous.replace(deck, slot, null), fence);
        }
    }

    Offer offer(long expected, WallpaperSlots.Mode deck, int slot) throws IOException {
        synchronized (LOCK) {
            WallpaperSlots state = current(expected);
            Offer offer = new Offer(state, deck, slot, false);
            if (!readable(offer.id)) throw new IOException("Wallpaper image unavailable");
            return offer;
        }
    }

    Offer next(long expected, Instant now) throws IOException {
        synchronized (LOCK) {
            WallpaperSlots state = current(expected);
            int slot = state.next(now, this::readable);
            if (slot == -1) throw new IOException("No wallpaper in the configured position");
            return new Offer(state, state.mode, slot, true);
        }
    }

    byte[] preview(Offer offer) throws IOException {
        synchronized (LOCK) {
            current(offer.generation);
            return image(offer.id);
        }
    }

    Applied apply(Offer offer, Instant now, MutationFence fence, HomeEffect ownedAndroid) throws IOException {
        synchronized (LOCK) {
            WallpaperSlots state = current(offer.generation);
            if (offer.taken || (offer.fromNext && state.next(now, this::readable) != offer.slot)) throw new Stale();
            offer.taken = true;
            byte[] imageBytes = image(offer.id);
            // An OS ID > 0 is its acceptance receipt; never guess success or retry.
            fence.check();
            int receipt = ownedAndroid.apply(imageBytes);
            if (receipt <= 0) throw new IOException("Android did not confirm wallpaper");
            rememberApplied(offer.id);
            rememberBackupSource(receipt, imageBytes);
            if (offer.fromNext && offer.deck == WallpaperSlots.Mode.ROTATING) {
                try {
                    return new Applied(true, publish(state, state.rotated(offer.slot), fence));
                } catch (IOException | RuntimeException notRecorded) {
                    // Android already accepted the system effect. This is not rollback or permission to retry.
                    return new Applied(false, state);
                }
            }
            return new Applied(true, state);
        }
    }

    /** One consented Home visit: no fallback for an empty weekday and no inferred OS receipt. */
    boolean applyWeekly(Supplier<Instant> now, MutationFence live, ScheduledHomeEffect effect) throws IOException {
        synchronized (LOCK) {
            live.check();
            WallpaperSlots state = loadLocked();
            if (!state.automaticWeekly) return false;
            int slot = state.next(now.get(), this::readable);
            if (slot < 0) return false;
            String id = state.get(WallpaperSlots.Mode.WEEKLY, slot);
            if (id.equals(acceptedId())) return false;
            byte[] imageBytes = image(id);
            MutationFence currentDay = () -> {
                live.check();
                if (WallpaperSlots.weekday(now.get()) != slot) throw new Stale();
            };
            currentDay.check();
            int receipt = effect.apply(imageBytes, currentDay);
            if (receipt <= 0) throw new IOException("Android did not confirm wallpaper");
            rememberApplied(id);
            rememberBackupSource(receipt, imageBytes);
            return true;
        }
    }

    /** A committed page change, never initial render or an implicit settings change. */
    boolean applyRotating(MutationFence live, ScheduledHomeEffect effect) throws IOException {
        synchronized (LOCK) {
            live.check();
            WallpaperSlots state = loadLocked();
            if (!state.automaticRotating) return false;
            int slot = state.next(Instant.EPOCH, this::readable);
            if (slot < 0) return false;
            String id = state.get(WallpaperSlots.Mode.ROTATING, slot);
            if (id.equals(acceptedId())) {
                // The last acknowledged image already owns this position. Reconcile
                // the cursor if its earlier write did not finish; never resend it.
                publish(state, state.rotated(slot), live);
                return false;
            }
            byte[] imageBytes = image(id);
            live.check();
            int receipt = effect.apply(imageBytes, live);
            if (receipt <= 0) throw new IOException("Android did not confirm wallpaper");
            rememberApplied(id);
            rememberBackupSource(receipt, imageBytes);
            try {
                publish(state, state.rotated(slot), live);
            } catch (IOException | RuntimeException notRecorded) {
                // An accepted OS call stays accepted even if the retired visit
                // cannot save a cursor. The receipt above fences repetition.
            }
            return true;
        }
    }

    /** Only the bytes previously accepted from this app, for the still-current system ID. */
    byte[] backupCurrent(IntSupplier systemId) throws IOException {
        synchronized (LOCK) {
            if (!Files.isDirectory(root, NOFOLLOW_LINKS)) throw new IOException("No app-owned wallpaper");
            int current = systemId.getAsInt();
            if (current <= 0) throw new IOException("No app-owned wallpaper");
            byte[] receipt = read(backupCurrent, Integer.BYTES + MAX_IMAGE);
            if (receipt.length < Integer.BYTES + 4) throw new IOException("Invalid wallpaper receipt");
            ByteBuffer data = ByteBuffer.wrap(receipt);
            if (current != data.getInt() || current != systemId.getAsInt()) throw new Stale();
            byte[] imageBytes = new byte[data.remaining()];
            data.get(imageBytes);
            WallpaperImageFormat.of(imageBytes, MAX_IMAGE);
            return imageBytes;
        }
    }

    /** Applies only the reviewed still image. No slot, cursor or schedule preference is restored. */
    void applyBackup(byte[] imageBytes, int reviewedId, IntSupplier systemId, MutationFence owner,
            ScheduledHomeEffect effect) throws IOException {
        WallpaperImageFormat.of(imageBytes, MAX_IMAGE);
        synchronized (LOCK) {
            MutationFence edge = () -> {
                if (systemId.getAsInt() != reviewedId) throw new Stale();
                owner.check();
            };
            edge.check();
            int receipt = effect.apply(imageBytes, edge);
            if (receipt <= 0) throw new IOException("Android did not confirm wallpaper");
            // The restored image is not a scheduler slot, even if its bytes match one.
            retireAcceptedSlot();
            rememberBackupSource(receipt, imageBytes);
        }
    }

    private void retireAcceptedSlot() {
        // Explicit restore supersedes any earlier in-process and durable acknowledgement.
        UNPERSISTED_ACK.put(root, NO_ACCEPTED_SLOT);
        try {
            if (Files.exists(root, NOFOLLOW_LINKS) && !Files.isDirectory(root, NOFOLLOW_LINKS)) return;
            Files.deleteIfExists(accepted);
            UNPERSISTED_ACK.remove(root);
        } catch (IOException | RuntimeException unavailable) {
            // A failed deletion is not permission to reuse that receipt in this process.
        }
    }

    private void rememberBackupSource(int receipt, byte[] imageBytes) {
        try {
            directory();
            Path pending = Files.createTempFile(root, "state-", ".pending");
            try {
                byte[] record = ByteBuffer.allocate(Integer.BYTES + imageBytes.length)
                        .putInt(receipt).put(imageBytes).array();
                try (FileChannel output = FileChannel.open(pending, WRITE, NOFOLLOW_LINKS)) {
                    write(output, record);
                }
                Files.move(pending, backupCurrent, ATOMIC_MOVE, REPLACE_EXISTING);
            } finally {
                removePrivate(pending);
            }
        } catch (IOException | RuntimeException unavailable) {
            // Capture is optional. A positively acknowledged system write remains successful.
            if (Files.isDirectory(root, NOFOLLOW_LINKS)) removePrivate(backupCurrent);
        }
    }

    private String acceptedId() throws IOException {
        String newer = UNPERSISTED_ACK.get(root);
        if (newer != null) return NO_ACCEPTED_SLOT.equals(newer) ? null : newer;
        try {
            String key = new String(read(accepted, 32), StandardCharsets.US_ASCII);
            if (!WallpaperSlots.validId(key)) throw new IOException("Invalid wallpaper receipt");
            return key;
        } catch (NoSuchFileException absent) {
            return null;
        }
    }

    private void rememberApplied(String id) {
        try {
            Path pending = Files.createTempFile(root, "state-", ".pending");
            try {
                try (FileChannel output = FileChannel.open(pending, WRITE, NOFOLLOW_LINKS)) {
                    write(output, id.getBytes(StandardCharsets.US_ASCII));
                }
                Files.move(pending, accepted, ATOMIC_MOVE, REPLACE_EXISTING);
            } finally {
                removePrivate(pending);
            }
            UNPERSISTED_ACK.remove(root);
        } catch (IOException | RuntimeException unavailable) {
            // Record the positive OS acknowledgement in process. A failed metadata
            // replacement is neither a rollback nor permission to reapply this image.
            UNPERSISTED_ACK.put(root, id);
        }
    }

    private WallpaperSlots current(long expected) throws IOException {
        WallpaperSlots state = loadLocked();
        if (state.generation != expected) throw new Stale();
        return state;
    }

    private WallpaperSlots publish(WallpaperSlots previous, WallpaperSlots changed, MutationFence fence)
            throws IOException {
        fence.check();
        if (previous == changed) return previous;
        directory();
        Path pending = Files.createTempFile(root, "state-", ".pending");
        try {
            try (FileChannel output = FileChannel.open(pending, WRITE, NOFOLLOW_LINKS)) {
                write(output, changed.encode());
            }
            fence.check();
            Files.move(pending, record, ATOMIC_MOVE, REPLACE_EXISTING);
        } finally {
            removePrivate(pending);
        }
        prune(changed, fence);
        return changed;
    }

    private void directory() throws IOException {
        if (!Files.exists(root, NOFOLLOW_LINKS)) Files.createDirectory(root);
        if (!Files.isDirectory(root, NOFOLLOW_LINKS)) throw new IOException();
    }

    private void prune(WallpaperSlots kept, MutationFence fence) {
        try (DirectoryStream<Path> paths = Files.newDirectoryStream(root)) {
            for (Path path : paths) {
                String name = path.getFileName().toString();
                if (!Files.isRegularFile(path, NOFOLLOW_LINKS)) continue;
                if (name.matches("state-[A-Za-z0-9_-]+\\.pending")
                        || (name.matches("[a-f0-9]{32}\\.(jpg|webp)") && !kept.references(name.substring(0, 32)))) {
                    fence.check();
                    removePrivate(path);
                }
            }
        } catch (IOException | RuntimeException unavailable) {
            // The record already committed. Leave deferred cleanup to another owned operation.
        }
    }

    private boolean readable(String id) {
        return asset(id) != null;
    }

    // Existing MWS records name immutable opaque IDs. Discover their file format without migration.
    private Path asset(String id) {
        if (!WallpaperSlots.validId(id)) return null;
        Path jpg = root.resolve(id + ".jpg"), webp = root.resolve(id + ".webp");
        boolean old = Files.exists(jpg, NOFOLLOW_LINKS), fresh = Files.exists(webp, NOFOLLOW_LINKS);
        if (old == fresh) return null;
        Path file = old ? jpg : webp;
        return Files.isRegularFile(file, NOFOLLOW_LINKS) ? file : null;
    }

    private byte[] image(String id) throws IOException {
        Path file = asset(id);
        if (file == null) throw new IOException("Wallpaper image unavailable");
        byte[] bytes = read(file, MAX_IMAGE);
        if (!file.getFileName().toString().equals(id + WallpaperImageFormat.of(bytes, MAX_IMAGE).extension)) {
            throw new IOException("Wallpaper format mismatch");
        }
        return bytes;
    }

    private static byte[] read(Path file, int max) throws IOException {
        BasicFileAttributes attrs = Files.readAttributes(file, BasicFileAttributes.class, NOFOLLOW_LINKS);
        if (!attrs.isRegularFile() || attrs.size() > max) throw new IOException();
        try (InputStream in = Files.newInputStream(file, NOFOLLOW_LINKS)) {
            byte[] bytes = new byte[(int) attrs.size()];
            new java.io.DataInputStream(in).readFully(bytes);
            if (in.read() != -1) throw new IOException();
            return bytes;
        }
    }

    private static void write(FileChannel out, byte[] bytes) throws IOException {
        ByteBuffer buf = ByteBuffer.wrap(bytes);
        while (buf.hasRemaining()) if (out.write(buf) == 0) throw new IOException();
        out.force(true);
    }

    private static void removePrivate(Path file) {
        try {
            Files.deleteIfExists(file);
        } catch (IOException | SecurityException unavailable) {
            // Only app-managed files are ever candidates for cleanup.
        }
    }
}
