package com.android.launcher3;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.math.BigInteger;
import java.security.DigestInputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Base64;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/** M150: local media only. No installed vendor app, resource table or executable input. */
final class DockIcons {
    // Docks.<clinit> order and type, then the slice in the private ut/uu/uv/uw PNG bundle.
    enum Icon {
        DEFAULT(0, 11697, 14528), ONE(1, 0, 3129), TWO(2, 3129, 7228), THREE(4, 7228, 11697);

        final int type;
        private final int start;
        private final int end;

        Icon(int type, int start, int end) {
            this.type = type;
            this.start = start;
            this.end = end;
        }

        static Icon from(int type) {
            for (Icon icon : values()) if (icon.type == type) return icon;
            return DEFAULT;
        }
    }

    private static final String ORIGINAL =
            "3f556a60d6298db063e6fab71b661fd58ae9f96e6a94be515ed6771a0ab64f1e";
    private static final String IMAGES =
            "115e33d2854f8271fcbbc7cb8614d30ddbdec673f196209f7e8d54b386467953";
    private static final int IMAGE_BYTES = 14528;
    private final byte[] images;

    private DockIcons(byte[] images) {
        this.images = images;
    }

    byte[] png(Icon icon) {
        return Arrays.copyOfRange(images, icon.start, icon.end);
    }

    String encode() {
        return Base64.getEncoder().encodeToString(images);
    }

    static DockIcons restore(String encoded) {
        if (encoded == null || encoded.length() != (IMAGE_BYTES + 2) / 3 * 4) return null;
        try {
            byte[] bytes = Base64.getDecoder().decode(encoded);
            return checked(bytes);
        } catch (IllegalArgumentException malformed) {
            return null;
        }
    }

    // The private comparison build supplies only the same four PNGs as the local picker.
    static DockIcons fromBundle(InputStream source) throws IOException {
        byte[] images = new byte[IMAGE_BYTES];
        new DataInputStream(source).readFully(images);
        return source.read() == -1 ? checked(images) : null;
    }

    private static DockIcons checked(byte[] bytes) {
        if (bytes.length != IMAGE_BYTES || !IMAGES.equals(hex(sha256().digest(bytes)))) return null;
        return new DockIcons(bytes);
    }

    // The exact L1 sample stores the four local ZIP records contiguously. Keep only
    // that window, hash the entire bounded stream first, then inflate the four images.
    static DockIcons read(InputStream input) throws IOException {
        final int firstRecord = 72623215;
        final int afterRecords = 72637367;
        final int apkLength = 75853825;
        byte[] records = new byte[afterRecords - firstRecord];
        byte[] buffer = new byte[32768];
        MessageDigest hash = sha256();
        DataInputStream source = new DataInputStream(new DigestInputStream(input, hash));
        discard(source, buffer, firstRecord);
        source.readFully(records);
        discard(source, buffer, apkLength - afterRecords);
        if (source.read() != -1 || !ORIGINAL.equals(hex(hash.digest()))) throw new IOException();

        byte[] images = new byte[IMAGE_BYTES];
        try (ZipInputStream zip = new ZipInputStream(new ByteArrayInputStream(records))) {
            DataInputStream data = new DataInputStream(zip);
            for (Icon icon : new Icon[]{Icon.ONE, Icon.TWO, Icon.THREE, Icon.DEFAULT}) {
                ZipEntry entry = zip.getNextEntry();
                if (entry == null || entry.getSize() != icon.end - icon.start) {
                    throw new IOException();
                }
                data.readFully(images, icon.start, icon.end - icon.start);
                zip.closeEntry();
            }
        }
        if (!IMAGES.equals(hex(sha256().digest(images)))) throw new IOException();
        return new DockIcons(images);
    }

    private static void discard(DataInputStream input, byte[] buffer, int count) throws IOException {
        // skip() would bypass DigestInputStream's hash.
        while (count > 0) {
            int size = Math.min(count, buffer.length);
            input.readFully(buffer, 0, size);
            count -= size;
        }
    }

    private static MessageDigest sha256() {
        try {
            return MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }

    private static String hex(byte[] digest) {
        return String.format(Locale.ROOT, "%064x", new BigInteger(1, digest));
    }
}
