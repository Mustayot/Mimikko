package com.android.launcher3;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Arrays;
import java.util.zip.CRC32;

/** M202/M203 local settings appearance. No source URI, account state or Home flag is stored. */
final class SettingsTheme {
    private static final int FORMAT = 0x4d4d5401;
    private static final Object LOCK = new Object();
    static final int MAX_PHOTO = 3 * 1024 * 1024;
    static final int MAX_OPACITY = 201;
    static final int MAX_BLUR = 250;
    private static final int[] COLORS = {
        0xff313737, 0xffd33931, 0xfff63f3b, 0xfff7657c, 0xffff7547, 0xffff883a,
        0xffffc40e, 0xffcbeb26, 0xff68c917, 0xff14c895, 0xff389ee9, 0xff5179f2,
        0xff7a67ff, 0xffaf71ec, 0xffe571ec, 0xfff99db4, 0xfffe76c8
    };

    private final Path path;

    SettingsTheme(File privateFiles) {
        path = privateFiles.toPath().resolve("settings-theme.mmt");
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

        private Snapshot(int color, int opacity, int blur, byte[] picture) {
            this.color = color;
            this.opacity = opacity;
            this.blur = blur;
            this.picture = picture.clone();
        }

        static Snapshot defaults() {
            return new Snapshot(-1, 0, 0, new byte[0]);
        }

        static Snapshot custom(int color, int opacity, int blur, byte[] picture) {
            if (color < 0 || color >= COLORS.length || opacity < 0 || opacity > MAX_OPACITY
                    || blur < 0 || blur > MAX_BLUR || picture == null
                    || picture.length == 0 || picture.length > MAX_PHOTO) {
                throw new IllegalArgumentException("Unsupported Settings theme");
            }
            return new Snapshot(color, opacity, blur, picture);
        }

        boolean custom() { return color >= 0; }
        int accent() { return color(color); }
        int imageAlpha() { return 51 + opacity; }
        int radius() { return blur / 10; }
        byte[] photo() { return picture.clone(); }

        boolean same(Snapshot other) {
            return other != null && color == other.color && opacity == other.opacity
                    && blur == other.blur && Arrays.equals(picture, other.picture);
        }
    }

    Snapshot read() throws IOException {
        synchronized (LOCK) {
            try {
                return decode(path);
            } catch (NoSuchFileException missing) {
                return Snapshot.defaults();
            }
        }
    }

    void apply(Snapshot expected, Snapshot desired) throws IOException {
        synchronized (LOCK) {
            if (!read().same(expected)) throw new IOException("Settings theme changed");
            final Path temp = Files.createTempFile(path.getParent(), "settings-theme-", ".draft");
            try {
                try (FileOutputStream file = new FileOutputStream(temp.toFile());
                        DataOutputStream out = new DataOutputStream(file)) {
                    out.writeInt(FORMAT);
                    out.writeByte(desired.color);
                    out.writeByte(desired.opacity);
                    out.writeByte(desired.blur);
                    out.writeInt(desired.picture.length);
                    out.write(desired.picture);
                    out.writeInt(checksum(desired.color, desired.opacity, desired.blur, desired.picture));
                    out.flush();
                    file.getFD().sync();
                }
                if (!decode(temp).same(desired)) throw new IOException("Settings theme failed verification");
                Files.move(temp, path, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
            } finally {
                Files.deleteIfExists(temp);
            }
        }
    }

    private static Snapshot decode(Path file) throws IOException {
        try (DataInputStream in = new DataInputStream(Files.newInputStream(file, LinkOption.NOFOLLOW_LINKS))) {
            if (in.readInt() != FORMAT) throw new IOException("Unknown Settings theme");
            int color = in.readByte();
            int opacity = in.readUnsignedByte();
            int blur = in.readUnsignedByte();
            int size = in.readInt();
            if (size < 0 || size > MAX_PHOTO) throw new IOException("Invalid Settings theme image");
            byte[] picture = new byte[size];
            in.readFully(picture);
            if (in.readInt() != checksum(color, opacity, blur, picture) || in.read() != -1) {
                throw new IOException("Damaged Settings theme");
            }
            if (color == -1 && opacity == 0 && blur == 0 && size == 0) return Snapshot.defaults();
            try {
                return Snapshot.custom(color, opacity, blur, picture);
            } catch (IllegalArgumentException invalid) {
                throw new IOException("Damaged Settings theme values", invalid);
            }
        }
    }

    private static int checksum(int color, int opacity, int blur, byte[] picture) {
        CRC32 value = new CRC32();
        value.update(color);
        value.update(opacity);
        value.update(blur);
        value.update(picture);
        return (int) value.getValue();
    }
}
