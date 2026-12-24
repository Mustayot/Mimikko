package com.android.launcher3;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/** Full v1 or category-limited v2. Never deserialize intents, profile serials, host IDs or provider content. */
final class DesktopSnapshot {
    static final int CLASSIC = 1;
    static final int DOCK_TINT = 2;
    static final int REVERSE = 4;
    static final int FAST_SCROLL = 8;
    static final int TOOLS_FIRST = 16;
    static final int HIDE_BIRD = 32;
    static final int WARM = 64;
    static final int FLOAT = 128;
    static final int DOCK = -1;
    static final int LIMIT = 512;
    static final int HOME = 1;
    static final int SETTINGS = 2;
    static final int BOTH = HOME | SETTINGS;
    static final int WALLPAPER = 4;
    private static final int MANAGED_MIXED = 0x4d4d4404;
    private static final int IMAGE_FILE = 0x4d4d4403;
    private static final int MAX_IMAGE = 2 * 1024 * 1024;
    private static final int FULL = 0x4d4d4401;
    private static final int PARTIAL = 0x4d4d4402;
    private static final int DIGEST = 32;
    private static final int MAX_BYTES = 9 + LIMIT * (DIGEST + 3) + DIGEST;

    static final class Spot {
        final int page, x, y;
        final String fingerprint;

        Spot(String component, int page, int x, int y) {
            this(hash(component.getBytes(StandardCharsets.UTF_8)), page, x, y);
        }

        private Spot(byte[] digest, int page, int x, int y) {
            this.fingerprint = new String(digest, StandardCharsets.ISO_8859_1);
            this.page = page;
            this.x = x;
            this.y = y;
        }
    }

    final int sections;
    final int flags;
    final boolean needsWidgets;
    private byte[] wallpaper;
    final Map<String, Spot> spots = new LinkedHashMap<>();

    DesktopSnapshot(int flags, boolean needsWidgets) {
        this(BOTH, flags, needsWidgets);
    }

    private DesktopSnapshot(int sections, int flags, boolean needsWidgets) {
        this.sections = sections;
        this.flags = flags;
        this.needsWidgets = needsWidgets;
    }

    static DesktopSnapshot wallpaper(byte[] jpeg) throws IOException {
        if (jpeg == null || jpeg.length < 4 || jpeg.length > MAX_IMAGE
                || jpeg[0] != (byte) 0xff || jpeg[1] != (byte) 0xd8
                || jpeg[jpeg.length - 2] != (byte) 0xff || jpeg[jpeg.length - 1] != (byte) 0xd9) {
            throw new IOException("Invalid wallpaper copy");
        }
        DesktopSnapshot file = new DesktopSnapshot(WALLPAPER, 0, false);
        file.wallpaper = jpeg.clone();
        return file;
    }

    byte[] wallpaperBytes() throws IOException {
        if (wallpaper == null) throw new IOException("No wallpaper in this copy");
        return wallpaper.clone();
    }

    boolean includes(int section) {
        return (sections & section) == section;
    }

    // A widget reminder is advice, not transferable state.
    int restorableSections(Set<String> localPins) {
        return Collections.disjoint(spots.keySet(), localPins) ? sections & ~HOME : sections;
    }

    DesktopSnapshot select(int selected) throws IOException {
        if (selected == 0 || !includes(selected)) throw new IOException("Unavailable selection");
        if (selected == sections) return this;
        boolean home = (selected & HOME) != 0;
        DesktopSnapshot subset = new DesktopSnapshot(selected, (selected & SETTINGS) != 0 ? flags : 0,
                home && needsWidgets);
        if (home) subset.spots.putAll(spots);
        if ((selected & WALLPAPER) != 0) subset.wallpaper = wallpaper;
        return subset;
    }

    static DesktopSnapshot combine(DesktopSnapshot desktop, DesktopSnapshot image) throws IOException {
        if (desktop.sections == 0 || (desktop.sections & ~BOTH) != 0 || image.sections != WALLPAPER) {
            throw new IOException("Invalid managed categories");
        }
        DesktopSnapshot result = new DesktopSnapshot(desktop.sections | WALLPAPER,
                desktop.flags, desktop.needsWidgets);
        result.spots.putAll(desktop.spots);
        result.wallpaper = image.wallpaper;
        return result;
    }

    void add(Spot spot) throws IOException {
        if (!includes(HOME) || spots.size() >= LIMIT || spots.containsKey(spot.fingerprint)
                || spot.page < DOCK || spot.page > 127 || spot.x < 0 || spot.x > 63
                || spot.y < 0 || spot.y > 63 || (spot.page == DOCK && spot.y != 0)) {
            throw new IOException("Invalid position");
        }
        for (Spot other : spots.values()) {
            if (other.page == spot.page && other.x == spot.x && other.y == spot.y) {
                throw new IOException("Duplicate position");
            }
        }
        spots.put(spot.fingerprint, spot);
    }

    byte[] encode() throws IOException {
        if (includes(WALLPAPER) && sections != WALLPAPER) {
            byte[] desktop = select(sections & BOTH).encode();
            byte[] image = select(WALLPAPER).encode();
            byte[] body = mixedBody(desktop, image);
            return ByteBuffer.allocate(body.length + DIGEST).put(body).put(hash(body)).array();
        }
        if (sections == WALLPAPER) {
            byte[] body = imageBody(wallpaper);
            return ByteBuffer.allocate(body.length + DIGEST).put(body).put(hash(body)).array();
        }
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        DataOutputStream out = new DataOutputStream(bytes);
        if (flags < 0 || flags > 255 || spots.size() > LIMIT || (!includes(HOME) && !spots.isEmpty())) {
            throw new IOException("Invalid snapshot");
        }
        out.writeInt(sections == BOTH ? FULL : PARTIAL);
        if (sections != BOTH) out.writeByte(sections);
        out.writeByte(flags);
        out.writeBoolean(needsWidgets);
        out.writeShort(spots.size());
        for (Spot spot : spots.values()) {
            out.write(spot.fingerprint.getBytes(StandardCharsets.ISO_8859_1));
            out.writeByte(spot.page);
            out.writeByte(spot.x);
            out.writeByte(spot.y);
        }
        out.write(hash(bytes.toByteArray()));
        return bytes.toByteArray();
    }

    /** A bounded list label only, never proof the record can be restored or shared. */
    static int declaredSections(InputStream source, long size) throws IOException {
        DataInputStream in = new DataInputStream(source);
        int signature = in.readInt(), extra = 0;
        if (signature == IMAGE_FILE) return size >= 12 + DIGEST && size <= 8 + MAX_IMAGE + DIGEST ? WALLPAPER : 0;
        if (signature == MANAGED_MIXED) {
            int desktopSize = in.readInt(), imageSize = in.readInt();
            if (desktopSize < 8 + DIGEST || desktopSize > MAX_BYTES || imageSize < 12 + DIGEST
                    || imageSize > 8 + MAX_IMAGE + DIGEST || size != 12L + desktopSize + imageSize + DIGEST) return 0;
            extra = WALLPAPER;
            size = desktopSize;
            signature = in.readInt();
        }
        if (size < 8 + DIGEST || size > MAX_BYTES) return 0;
        if (signature == FULL) return BOTH | extra;
        if (signature != PARTIAL) return 0;
        int desktop = in.readUnsignedByte();
        return desktop == HOME || desktop == SETTINGS ? desktop | extra : 0;
    }

    static DesktopSnapshot read(InputStream source) throws IOException {
        DataInputStream wire = new DataInputStream(source);
        int signature = wire.readInt();
        if (signature == MANAGED_MIXED) return readMixed(wire);
        if (signature == IMAGE_FILE) return readImage(wire);
        byte[] data = new byte[MAX_BYTES + 1];
        ByteBuffer.wrap(data).putInt(signature);
        int size = Integer.BYTES;
        while (size < data.length) {
            int count = source.read(data, size, data.length - size);
            if (count < 0) break;
            if (count == 0) throw new IOException("No data");
            size += count;
        }
        if (size < 8 + DIGEST || size > MAX_BYTES
                || !Arrays.equals(hash(Arrays.copyOf(data, size - DIGEST)),
                        Arrays.copyOfRange(data, size - DIGEST, size))) {
            throw new IOException("Damaged snapshot");
        }
        DataInputStream in = new DataInputStream(new ByteArrayInputStream(data, 0, size - DIGEST));
        int version = in.readInt();
        int sections = BOTH;
        if (version == PARTIAL) {
            sections = in.readUnsignedByte();
            if (sections != HOME && sections != SETTINGS) throw new IOException("Bad selection");
        } else if (version != FULL) {
            throw new IOException("Unsupported version");
        }
        int flags = in.readUnsignedByte();
        int widgets = in.readUnsignedByte();
        int entries = in.readUnsignedShort();
        if (widgets > 1 || entries > LIMIT || entries * (DIGEST + 3) != in.available()) {
            throw new IOException("Bad header");
        }
        if ((sections == HOME && flags != 0) || (sections == SETTINGS && (entries != 0 || widgets != 0))) {
            throw new IOException("Unexpected section");
        }
        DesktopSnapshot result = new DesktopSnapshot(sections, flags, widgets == 1);
        for (int i = 0; i < entries; i++) {
            byte[] digest = new byte[DIGEST];
            in.readFully(digest);
            result.add(new Spot(digest, in.readByte(), in.readUnsignedByte(), in.readUnsignedByte()));
        }
        return result;
    }

    private static byte[] mixedBody(byte[] desktop, byte[] image) {
        return ByteBuffer.allocate(12 + desktop.length + image.length).putInt(MANAGED_MIXED)
                .putInt(desktop.length).putInt(image.length).put(desktop).put(image).array();
    }

    private static DesktopSnapshot readMixed(DataInputStream source) throws IOException {
        int d = source.readInt(), i = source.readInt();
        if (d < 8 + DIGEST || d > MAX_BYTES || i < 12 + DIGEST || i > 8 + MAX_IMAGE + DIGEST) {
            throw new IOException("Invalid managed record lengths");
        }
        byte[] desktop = new byte[d], image = new byte[i], checksum = new byte[DIGEST];
        readExact(source, desktop);
        readExact(source, image);
        readExact(source, checksum);
        int version = ByteBuffer.wrap(desktop).getInt();
        if ((version != FULL && version != PARTIAL) || ByteBuffer.wrap(image).getInt() != IMAGE_FILE
                || source.read() != -1 || !Arrays.equals(checksum, hash(mixedBody(desktop, image)))) {
            throw new IOException("Invalid mixed backup");
        }
        return combine(read(new ByteArrayInputStream(desktop)), read(new ByteArrayInputStream(image)));
    }

    private static byte[] imageBody(byte[] jpeg) {
        return ByteBuffer.allocate(2 * Integer.BYTES + jpeg.length)
                .putInt(IMAGE_FILE).putInt(jpeg.length).put(jpeg).array();
    }

    private static DesktopSnapshot readImage(DataInputStream source) throws IOException {
        int length = source.readInt();
        if (length < 4 || length > MAX_IMAGE) throw new IOException("Invalid wallpaper size");
        byte[] jpeg = new byte[length];
        byte[] digest = new byte[DIGEST];
        readExact(source, jpeg);
        readExact(source, digest);
        if (source.read() != -1 || !Arrays.equals(hash(imageBody(jpeg)), digest)) {
            throw new IOException("Damaged wallpaper copy");
        }
        return wallpaper(jpeg);
    }

    private static void readExact(InputStream source, byte[] bytes) throws IOException {
        for (int read = 0; read < bytes.length;) {
            int count = source.read(bytes, read, bytes.length - read);
            if (count <= 0) throw new IOException("Incomplete wallpaper copy");
            read += count;
        }
    }

    private static byte[] hash(byte[] body) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(body);
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }
}
