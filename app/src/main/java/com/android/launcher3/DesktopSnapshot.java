package com.android.launcher3;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

/** Fixed-width v1. Never deserialize intents, profile serials, host IDs or provider content. */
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
    private static final int VERSION = 0x4d4d4401;
    private static final int DIGEST = 32;
    private static final int MAX_BYTES = 8 + LIMIT * (DIGEST + 3) + DIGEST;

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

    final int flags;
    final boolean needsWidgets;
    final Map<String, Spot> spots = new LinkedHashMap<>();

    DesktopSnapshot(int flags, boolean needsWidgets) {
        this.flags = flags;
        this.needsWidgets = needsWidgets;
    }

    void add(Spot spot) throws IOException {
        if (spots.size() >= LIMIT || spots.containsKey(spot.fingerprint)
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
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        DataOutputStream out = new DataOutputStream(bytes);
        out.writeInt(VERSION);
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

    static DesktopSnapshot read(InputStream source) throws IOException {
        byte[] data = new byte[MAX_BYTES + 1];
        int size = 0;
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
        if (in.readInt() != VERSION) throw new IOException("Unsupported version");
        int flags = in.readUnsignedByte();
        int widgets = in.readUnsignedByte();
        int entries = in.readUnsignedShort();
        if (widgets > 1 || entries > LIMIT || entries * (DIGEST + 3) != in.available()) {
            throw new IOException("Bad header");
        }
        DesktopSnapshot result = new DesktopSnapshot(flags, widgets == 1);
        for (int i = 0; i < entries; i++) {
            byte[] digest = new byte[DIGEST];
            in.readFully(digest);
            result.add(new Spot(digest, in.readByte(), in.readUnsignedByte(), in.readUnsignedByte()));
        }
        return result;
    }

    private static byte[] hash(byte[] body) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(body);
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }
}
