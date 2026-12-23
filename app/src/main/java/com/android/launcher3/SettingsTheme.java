package com.android.launcher3;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.zip.CRC32;

/** M202/M203 local settings appearance. No source URI, account state or Home flag is stored. */
final class SettingsTheme {
    private static final int FORMAT = 0x4d4d5401;
    // A dormant custom picture is never interpreted as an active legacy custom theme.
    private static final int DORMANT_FORMAT = 0x4d4d5402;
    private static final Object LOCK = new Object();
    private static final Map<Path, State> STATES = new HashMap<>();
    static final int MAX_PHOTO = 3 * 1024 * 1024;
    static final int MAX_OPACITY = 201;
    static final int MAX_BLUR = 250;
    private static final int[] COLORS = {
        0xff313737, 0xffd33931, 0xfff63f3b, 0xfff7657c, 0xffff7547, 0xffff883a,
        0xffffc40e, 0xffcbeb26, 0xff68c917, 0xff14c895, 0xff389ee9, 0xff5179f2,
        0xff7a67ff, 0xffaf71ec, 0xffe571ec, 0xfff99db4, 0xfffe76c8
    };

    private static final class State {
        long revision;
        final Map<SettingsTheme, Runnable> observers = new HashMap<>();
    }

    interface DraftDelete { void delete(Path draft) throws IOException; }

    private static final class Draft {
        final Path path;
        final BasicFileAttributes attributes;

        Draft(Path path, BasicFileAttributes attributes) {
            this.path = path;
            this.attributes = attributes;
        }

        boolean matches(BasicFileAttributes other) {
            return other.isRegularFile() && attributes.size() == other.size()
                    && attributes.lastModifiedTime().equals(other.lastModifiedTime())
                    && Objects.equals(attributes.fileKey(), other.fileKey());
        }

        @Override public boolean equals(Object other) {
            if (!(other instanceof Draft)) return false;
            Draft draft = (Draft) other;
            return path.equals(draft.path) && matches(draft.attributes);
        }

        @Override public int hashCode() { return path.hashCode(); }
    }

    static final class Read {
        final Snapshot snapshot; // Null means our bounded regular record is corrupt, not missing.
        private final State state;
        private final long revision;
        private final byte[] wire;
        private final List<Draft> drafts;

        private Read(State state, byte[] wire, Snapshot snapshot, List<Draft> drafts) {
            this.state = state;
            this.revision = state.revision;
            this.wire = wire;
            this.snapshot = snapshot;
            this.drafts = drafts;
        }

        long revision() { return revision; }

        boolean canForget() {
            return snapshot == null || snapshot.hasPhoto() || !drafts.isEmpty();
        }
    }

    private final Path path;
    private final State state;
    private final DraftDelete deleteDraft;

    SettingsTheme(File privateFiles) {
        this(privateFiles, Files::delete);
    }

    SettingsTheme(File privateFiles, DraftDelete deleteDraft) {
        path = privateFiles.toPath().toAbsolutePath().normalize().resolve("settings-theme.mmt");
        this.deleteDraft = deleteDraft;
        synchronized (LOCK) {
            state = STATES.computeIfAbsent(path, key -> new State());
        }
    }

    static int paletteSize() {
        return COLORS.length;
    }

    static int color(int index) {
        return COLORS[index];
    }

    static final class Snapshot {
        final int color, opacity, blur;
        private final byte[] picture;
        private final boolean active;

        private Snapshot(boolean active, int color, int opacity, int blur, byte[] picture) {
            this.active = active;
            this.color = color;
            this.opacity = opacity;
            this.blur = blur;
            this.picture = picture;
        }

        static Snapshot defaults() {
            return new Snapshot(false, -1, 0, 0, new byte[0]);
        }

        static Snapshot custom(int color, int opacity, int blur, byte[] picture) {
            if (color < 0 || color >= COLORS.length || opacity < 0 || opacity > MAX_OPACITY
                    || blur < 0 || blur > MAX_BLUR || picture == null
                    || picture.length == 0 || picture.length > MAX_PHOTO) {
                throw new IllegalArgumentException("Unsupported Settings theme");
            }
            return new Snapshot(true, color, opacity, blur, picture.clone());
        }

        Snapshot useDefault() {
            return active ? new Snapshot(false, color, opacity, blur, picture) : this;
        }

        boolean custom() { return active; }
        boolean hasPhoto() { return picture.length > 0; }
        private boolean dormant() { return !active && hasPhoto(); }
        int accent() { return color(color); }
        int imageAlpha() { return 51 + opacity; }
        int radius() { return blur / 10; }
        byte[] photo() { return picture.clone(); }

        boolean same(Snapshot other) {
            return other != null && active == other.active && color == other.color
                    && opacity == other.opacity && blur == other.blur && Arrays.equals(picture, other.picture);
        }
    }

    Snapshot read() throws IOException {
        synchronized (LOCK) {
            return decode(readWire(path));
        }
    }

    Read inspect() throws IOException {
        synchronized (LOCK) {
            byte[] wire = readWire(path);
            Snapshot snapshot;
            try {
                snapshot = decode(wire);
            } catch (IOException corrupt) {
                snapshot = null;
            }
            return new Read(state, wire, snapshot, ownedDrafts());
        }
    }

    Read inspectForDisplay() throws IOException {
        synchronized (LOCK) {
            byte[] wire = readWire(path);
            return new Read(state, wire, decode(wire), java.util.Collections.emptyList());
        }
    }

    void observe(Runnable postChange) {
        synchronized (LOCK) { state.observers.put(this, postChange); }
    }

    void unobserve() {
        synchronized (LOCK) { state.observers.remove(this); }
    }

    long revision() {
        synchronized (LOCK) { return state.revision; }
    }

    boolean current(Read expected) {
        synchronized (LOCK) {
            return expected != null && expected.state == state && expected.revision == state.revision;
        }
    }

    boolean publish(Read expected, Runnable ui) {
        synchronized (LOCK) {
            if (!current(expected)) return false;
            ui.run();
            return true;
        }
    }

    void requireCurrent(Read expected) throws IOException {
        synchronized (LOCK) {
            if (!current(expected) || !Arrays.equals(expected.wire, readWire(path))) {
                throw new IOException("Settings theme changed");
            }
        }
    }

    void apply(Snapshot expected, Snapshot desired) throws IOException {
        synchronized (LOCK) {
            if (!read().same(expected)) throw new IOException("Settings theme changed");
            replace(desired);
        }
    }

    Read apply(Read expected, Snapshot desired, boolean forget) throws IOException {
        synchronized (LOCK) {
            requireCurrent(expected);
            List<Draft> drafts = ownedDrafts();
            if (forget) {
                if (!expected.canForget() || !expected.drafts.equals(drafts)
                        || !desired.same(Snapshot.defaults())) {
                    throw new IOException("Settings theme changed");
                }
                // No success while an owned abandoned image remains. The canonical
                // record stays intact if cleanup fails or its write fails to commit.
                for (Draft draft : drafts) {
                    if (!draft.matches(Files.readAttributes(draft.path, BasicFileAttributes.class,
                            LinkOption.NOFOLLOW_LINKS))) throw new IOException("Settings theme draft changed");
                    deleteDraft.delete(draft.path);
                }
                if (!ownedDrafts().isEmpty()) throw new IOException("Settings theme copies remain");
                drafts.clear();
            } else if (expected.snapshot == null) {
                throw new IOException("Cannot replace an unreadable theme without removal");
            }
            byte[] wire = replace(desired);
            return new Read(state, wire, desired, drafts);
        }
    }

    private List<Draft> ownedDrafts() throws IOException {
        List<Draft> drafts = new ArrayList<>();
        try (DirectoryStream<Path> entries = Files.newDirectoryStream(path.getParent(), "settings-theme-*.draft")) {
            for (Path path : entries) {
                BasicFileAttributes attributes = Files.readAttributes(path, BasicFileAttributes.class,
                        LinkOption.NOFOLLOW_LINKS);
                if (!attributes.isRegularFile()) continue;
                try (DataInputStream in = new DataInputStream(Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS))) {
                    int magic = in.readInt();
                    if (magic == FORMAT || magic == DORMANT_FORMAT) {
                        drafts.add(new Draft(path, attributes));
                    }
                } catch (java.io.EOFException empty) {
                    // Fewer than four bytes cannot contain a picture. Unknown files are not ours.
                }
            }
        }
        drafts.sort((a, b) -> a.path.compareTo(b.path));
        return drafts;
    }

    private byte[] replace(Snapshot desired) throws IOException {
        final Path temp = Files.createTempFile(path.getParent(), "settings-theme-", ".draft");
        boolean moved = false;
        try {
            try (FileOutputStream file = new FileOutputStream(temp.toFile());
                    DataOutputStream out = new DataOutputStream(file)) {
                out.writeInt(desired.dormant() ? DORMANT_FORMAT : FORMAT);
                out.writeByte(desired.color);
                out.writeByte(desired.opacity);
                out.writeByte(desired.blur);
                out.writeInt(desired.picture.length);
                out.write(desired.picture);
                out.writeInt(checksum(desired.dormant(), desired.color, desired.opacity,
                        desired.blur, desired.picture));
                out.flush();
                file.getFD().sync();
            }
            byte[] wire = readWire(temp);
            if (!decode(wire).same(desired)) throw new IOException("Settings theme failed verification");
            Files.move(temp, path, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
            moved = true;
            state.revision++;
            for (Map.Entry<SettingsTheme, Runnable> entry : state.observers.entrySet()) {
                if (entry.getKey() != this) entry.getValue().run(); // Posts UI retirement only.
            }
            return wire;
        } finally {
            if (!moved) Files.deleteIfExists(temp);
        }
    }

    private static byte[] readWire(Path file) throws IOException {
        try {
            BasicFileAttributes attributes = Files.readAttributes(file, BasicFileAttributes.class,
                    LinkOption.NOFOLLOW_LINKS);
            if (!attributes.isRegularFile() || attributes.size() > MAX_PHOTO + 15L) {
                throw new IOException("Unidentifiable Settings theme record");
            }
            byte[] wire = new byte[(int) attributes.size()];
            try (DataInputStream input = new DataInputStream(Files.newInputStream(file, LinkOption.NOFOLLOW_LINKS))) {
                input.readFully(wire);
                if (input.read() != -1) throw new IOException("Settings theme changed during read");
                return wire;
            }
        } catch (NoSuchFileException missing) {
            return null;
        }
    }

    private static Snapshot decode(byte[] wire) throws IOException {
        if (wire == null) return Snapshot.defaults();
        try (DataInputStream in = new DataInputStream(new ByteArrayInputStream(wire))) {
            int format = in.readInt();
            if (format != FORMAT && format != DORMANT_FORMAT) throw new IOException("Unknown Settings theme");
            boolean dormant = format == DORMANT_FORMAT;
            int color = in.readByte();
            int opacity = in.readUnsignedByte();
            int blur = in.readUnsignedByte();
            int size = in.readInt();
            if (size < 0 || size > MAX_PHOTO || wire.length != size + 15) {
                throw new IOException("Invalid Settings theme image");
            }
            byte[] picture = new byte[size];
            in.readFully(picture);
            if (in.readInt() != checksum(dormant, color, opacity, blur, picture) || in.read() != -1) {
                throw new IOException("Damaged Settings theme");
            }
            if (!dormant && color == -1 && opacity == 0 && blur == 0 && size == 0) {
                return Snapshot.defaults();
            }
            try {
                Snapshot saved = Snapshot.custom(color, opacity, blur, picture);
                return dormant ? saved.useDefault() : saved;
            } catch (IllegalArgumentException invalid) {
                throw new IOException("Damaged Settings theme values", invalid);
            }
        }
    }

    private static int checksum(boolean dormant, int color, int opacity, int blur, byte[] picture) {
        CRC32 value = new CRC32();
        // Check the new mode together with the payload. Preserve the exact legacy wire record.
        if (dormant) value.update(DORMANT_FORMAT);
        value.update(color);
        value.update(opacity);
        value.update(blur);
        value.update(picture);
        return (int) value.getValue();
    }
}
