package org.mimikko.launcher.companion;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/** Reads only a pinned index within the app-owned private work area. Never scans or follows links. */
final class ClassicVerifiedFiles {
    private static final String WORK_AREA = "classic-verified-work";
    private static final int MAX_FILES = 800;
    private static final int MIB = 1024 * 1024;
    private static final int MAX_TOTAL = 64 * MIB;
    private static final Pattern KEY_PART = Pattern.compile("[a-zA-Z0-9_.-]{1,128}");
    private static final Pattern SHA256 = Pattern.compile("[a-f0-9]{64}");

    static final class Pin {
        final int length;
        final String digest;

        Pin(int length, String sha256) {
            if (length < 1 || !validDigest(sha256)) throw new IllegalArgumentException("Invalid file pin");
            this.length = length;
            digest = sha256;
        }
    }

    private final Map<String, byte[]> entries;

    private ClassicVerifiedFiles(Map<String, byte[]> entries) { this.entries = entries; }

    static boolean validDigest(String value) { return value != null && SHA256.matcher(value).matches(); }

    static Map<String, Pin> pins(Map<String, Pin> entries) {
        if (entries.isEmpty() || entries.size() > MAX_FILES) throw new IllegalArgumentException("File count");
        Map<String, Pin> snapshot = new LinkedHashMap<>();
        long total = 0;
        for (Map.Entry<String, Pin> entry : entries.entrySet()) {
            String key = entry.getKey();
            String[] parts = key.split("/", -1);
            if (parts.length > 5) throw new IllegalArgumentException("Export path depth");
            for (String part : parts) {
                if (!KEY_PART.matcher(part).matches() || part.equals(".") || part.equals("..")) {
                    throw new IllegalArgumentException("Invalid export key");
                }
            }
            Pin pin = entry.getValue();
            if (pin == null || pin.length > limit(key)) throw new IllegalArgumentException("File size or type");
            total += pin.length;
            if (total > MAX_TOTAL) throw new IllegalArgumentException("Export size");
            snapshot.put(key, pin);
        }
        return Collections.unmodifiableMap(snapshot);
    }

    private static int limit(String key) {
        if (key.endsWith(".png")) return 12 * MIB;
        if (key.endsWith(".moc") || key.endsWith(".ogg")) return 8 * MIB;
        if (key.endsWith(".mtn") || key.endsWith(".json")) return MIB;
        return 0;
    }

    /** appFiles is Context.getFilesDir(), not a pickable directory. release is a trusted ID. */
    static ClassicVerifiedFiles read(Path appFiles, String release, Map<String, Pin> declared,
            String... exportFolders) throws IOException {
        Map<String, Pin> pins = pins(declared);
        Path area = directory(appFiles.resolve(WORK_AREA));
        Path root = directory(area.resolve(ClassicAppearance.checkedId(release)));
        for (String folder : exportFolders) root = directory(root.resolve(ClassicAppearance.checkedId(folder)));
        Map<String, byte[]> bytes = new LinkedHashMap<>();
        for (Map.Entry<String, Pin> entry : pins.entrySet()) {
            String[] parts = entry.getKey().split("/");
            Path dir = root;
            for (int j = 0; j < parts.length - 1; j++) dir = directory(dir.resolve(parts[j]));
            Path path = dir.resolve(parts[parts.length - 1]);
            Pin pin = entry.getValue();
            if (!Files.isRegularFile(path, LinkOption.NOFOLLOW_LINKS)) {
                throw new IOException("Approved file unavailable");
            }
            try (InputStream stream = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
                bytes.put(entry.getKey(), verifiedBytes(stream, pin));
            }
        }
        return new ClassicVerifiedFiles(Collections.unmodifiableMap(bytes));
    }

    static final String FOUR_ATLAS = "historical-four-atlas-geometry-v1";

    /** Load only signed debug geometry assets, without persistent staging or readiness. */
    static ClassicVerifiedFiles historicalGeometry(String release, Map<String, Pin> declared,
            OpenGeometry source)
            throws IOException {
        Map<String, Pin> files = pins(declared);
        int count;
        if ("historical-formula-geometry-v1".equals(release)) count = 7;
        else if (FOUR_ATLAS.equals(release)) count = 8;
        else throw new IOException("Unexpected historical geometry release");
        if (files.size() != count) throw new IOException("Historical geometry file count");
        Map<String, byte[]> bytes = new LinkedHashMap<>();
        for (Map.Entry<String, Pin> entry : files.entrySet()) {
            String key = entry.getKey();
            if (!key.startsWith("skins/") || entry.getValue().length > 2 * MIB
                    || (!key.endsWith(".moc") && !key.endsWith(".model.json")
                    && !key.endsWith(".physics.json") && !key.endsWith(".hitarea.json")
                    && !key.endsWith(".png"))) {
                throw new IOException("Unexpected historical geometry file");
            }
            try (InputStream input = source.open(key)) {
                bytes.put(key, verifiedBytes(input, entry.getValue()));
            }
        }
        return new ClassicVerifiedFiles(Collections.unmodifiableMap(bytes));
    }

    interface OpenGeometry { InputStream open(String key) throws IOException; }

    static byte[] verifiedBytes(InputStream stream, Pin pin) throws IOException {
        byte[] stable = new byte[pin.length];
        int used = 0;
        while (used < stable.length) {
            int n = stream.read(stable, used, stable.length - used);
            if (n <= 0) throw new IOException("Approved file length mismatch");
            used += n;
        }
        if (stream.read() != -1) throw new IOException("Approved file length mismatch");
        if (!pin.digest.equals(hex(sha256().digest(stable)))) {
            throw new IOException("Approved file digest mismatch");
        }
        return stable;
    }

    private static Path directory(Path path) throws IOException {
        if (!Files.isDirectory(path, LinkOption.NOFOLLOW_LINKS)) throw new IOException("Original work area unavailable");
        return path;
    }

    Set<String> keys() { return entries.keySet(); }

    InputStream open(String key) { return new ByteArrayInputStream(entry(key)); }

    int size(String key) { return entry(key).length; }

    int readAt(String key, long position, byte[] destination, int offset, int count) {
        if (position < 0 || offset < 0 || count < 0 || count > destination.length - offset) {
            throw new IndexOutOfBoundsException();
        }
        byte[] bytes = entry(key);
        if (count == 0) return 0;
        if (position >= bytes.length) return -1;
        int copied = Math.min(count, bytes.length - (int) position);
        System.arraycopy(bytes, (int) position, destination, offset, copied);
        return copied;
    }

    private byte[] entry(String key) {
        byte[] content = entries.get(key);
        if (content == null) throw new IllegalArgumentException("Unknown export key");
        return content;
    }

    static MessageDigest sha256() {
        try {
            return MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException unavailable) {
            throw new IllegalStateException("SHA-256 unavailable", unavailable);
        }
    }

    static String hex(byte[] bytes) {
        StringBuilder output = new StringBuilder(bytes.length * 2);
        String digits = "0123456789abcdef";
        for (byte value : bytes) output.append(digits.charAt((value >>> 4) & 15)).append(digits.charAt(value & 15));
        return output.toString();
    }
}
