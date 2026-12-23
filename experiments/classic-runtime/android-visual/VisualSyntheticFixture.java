package org.mimikko.launcher.companion;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.stream.Stream;
import java.util.zip.CRC32;
import java.util.zip.DeflaterOutputStream;

/** Source-authored input only for the standalone visual test APK. No original images or data. */
final class VisualSyntheticFixture {
    static final int WIDTH = 400, HEIGHT = 560;
    static final int VISIBLE_X = 120, VISIBLE_Y = 168, HIDDEN_X = 248, HIDDEN_Y = 347;
    static final int BLUE = 0xff30b0e0;
    private static final String RELEASE = "synthetic-part-pose-v1";
    private static final String SKIN = "skins/sample/";
    private static final String COLOR = SKIN + "test/";
    private static final String PLACEMENT = ".02,0,0,0,0,-.028,0,0,0,0,1,0,-.64,.896,0,1";

    interface Pixels { int at(int x, int y); }

    private VisualSyntheticFixture() {}

    static VisualProbeSpec load(Path cache) throws IOException {
        Path fresh = Files.createTempDirectory(cache, "classic-synthetic-");
        try {
            write(fresh);
            // Same manifest and pinned file reader as the private art probe, not a ready role.
            return VisualProbeSpec.read(fresh);
        } finally {
            try (Stream<Path> files = Files.walk(fresh)) {
                for (Path path : (Iterable<Path>) files.sorted(Comparator.reverseOrder())::iterator) {
                    Files.delete(path);
                }
            }
        }
    }

    static void requireVisible(int width, int height, Pixels pixels) throws IOException {
        if (width != WIDTH || height != HEIGHT) throw new IOException("Unexpected synthetic view size");
        int visible = pixels.at(VISIBLE_X, VISIBLE_Y);
        if ((visible >>> 24) < 240 || !near(visible, BLUE, 16) || !near(visible, BLUE, 8)
                || !near(visible, BLUE, 0)) {
            throw new IOException("Synthetic visible triangle did not retain its atlas color");
        }
        if ((pixels.at(HIDDEN_X, HIDDEN_Y) >>> 24) != 0) {
            throw new IOException("Synthetic pose did not hide its second triangle");
        }
        if ((pixels.at(20, 20) >>> 24) != 0) {
            throw new IOException("Synthetic background is not transparent");
        }
    }

    private static boolean near(int value, int expected, int shift) {
        return Math.abs(((value >> shift) & 255) - ((expected >> shift) & 255)) <= 16;
    }

    private static byte[] json(String value) { return value.getBytes(StandardCharsets.UTF_8); }

    static void write(Path root) throws IOException {
        Map<String, byte[]> files = new LinkedHashMap<>();
        files.put(COLOR + "test.model.json", json("{\"model\":\"../sample.moc\","
                + "\"physics\":\"../sample.physics.json\",\"hit_areas\":\"../sample.hitarea.json\","
                + "\"pose\":\"../sample.pose.json\",\"textures\":[\"textures/blue.png\","
                + "\"textures/orange.png\"]}"));
        files.put(SKIN + "sample.moc", model());
        files.put(SKIN + "sample.physics.json", json("{\"physics_hair\":[]}"));
        files.put(SKIN + "sample.hitarea.json", json("{\"hitareas\":[]}"));
        files.put(SKIN + "sample.pose.json", json("{\"parts_visible\":[{\"group\":"
                + "[{\"id\":\"P\"},{\"id\":\"Q\"}]}]}"));
        files.put(COLOR + "textures/blue.png", png(BLUE));
        files.put(COLOR + "textures/orange.png", png(0xffff8830));

        StringBuilder manifest = new StringBuilder("classic-visual-v1\nrelease=")
                .append(RELEASE).append("\nskin=sample\ncolor=test\nplacement=")
                .append(PLACEMENT).append("\nview=1,1,0,0\n");
        for (Map.Entry<String, byte[]> entry : files.entrySet()) {
            Path file = root.resolve("classic-verified-work").resolve(RELEASE).resolve(entry.getKey());
            Files.createDirectories(file.getParent());
            byte[] bytes = entry.getValue();
            Files.write(file, bytes, java.nio.file.StandardOpenOption.CREATE_NEW);
            manifest.append(entry.getKey()).append(' ').append(bytes.length).append(' ')
                    .append(ClassicVerifiedFiles.hex(ClassicVerifiedFiles.sha256().digest(bytes))).append('\n');
        }
        Files.write(root.resolve("classic-visual-manifest.txt"), json(manifest.toString()),
                java.nio.file.StandardOpenOption.CREATE_NEW);
    }

    static byte[] model() throws IOException {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        try (DataOutputStream out = new DataOutputStream(bytes)) {
            out.writeBytes("moc"); out.writeByte(8);
            out.writeByte(0x81); out.writeByte(8); // Cubism 2 model
            out.writeByte(0); // No predefined parameters
            out.writeByte(15); out.writeByte(2); // Two independent parts
            part(out, "P", "T", 0, 4);
            part(out, "Q", "U", 1, 36);
            out.writeInt(64); out.writeInt(64);
            out.writeInt(0x88888888);
        }
        return bytes.toByteArray();
    }

    private static void part(DataOutputStream out, String id, String mesh, int slot, int origin)
            throws IOException {
        out.writeByte(0x81); out.writeByte(5); out.writeByte(0x40); // Part, visible
        out.writeByte(0x81); out.writeByte(6); out.writeByte(1); out.writeBytes(id);
        out.writeByte(15); out.writeByte(0); // No deformers
        out.writeByte(15); out.writeByte(1); out.writeByte(70); // One mesh
        out.writeByte(50); out.writeByte(1); out.writeBytes(mesh);
        out.writeByte(0); // No parent
        // Both synthetic vertices use the same values on either side of this pivot.
        // Cubism's drawable scratch arrays still need a declared pivot.
        out.writeByte(66); out.writeByte(15); out.writeByte(1);
        out.writeByte(67); out.writeByte(60); out.writeByte(1); out.writeBytes("X");
        out.writeInt(2);
        out.writeByte(27); out.writeByte(2); out.writeFloat(0); out.writeFloat(1);
        out.writeInt(0);
        out.writeByte(2); out.writeInt(0); out.writeInt(0); // Draw order
        out.writeByte(2); out.writeFloat(1); out.writeFloat(1); // Opacity
        out.writeInt(slot); out.writeInt(3); out.writeInt(1);
        out.writeByte(16); out.writeByte(3);
        out.writeInt(0); out.writeInt(1); out.writeInt(2);
        out.writeByte(15); out.writeByte(2);
        coordinates(out, origin, 24);
        coordinates(out, origin, 24);
        coordinates(out, 0, 1);
        out.writeInt(0); // Options
    }

    private static void coordinates(DataOutputStream out, int start, int size) throws IOException {
        out.writeByte(27); out.writeByte(6);
        for (float axis : new float[] {start, start, start + size, start, start, start + size}) {
            out.writeFloat(axis);
        }
    }

    private static byte[] png(int color) throws IOException {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        try (DataOutputStream out = new DataOutputStream(bytes)) {
            out.writeLong(0x89504e470d0a1a0aL);
            ByteArrayOutputStream header = new ByteArrayOutputStream();
            try (DataOutputStream ihdr = new DataOutputStream(header)) {
                ihdr.writeInt(8); ihdr.writeInt(4);
                ihdr.write(new byte[] {8, 6, 0, 0, 0}); // 8-bit RGBA
            }
            chunk(out, "IHDR", header.toByteArray());
            ByteArrayOutputStream data = new ByteArrayOutputStream();
            try (DeflaterOutputStream zipped = new DeflaterOutputStream(data)) {
                for (int y = 0; y < 4; y++) {
                    zipped.write(0); // No PNG row filter
                    for (int x = 0; x < 8; x++) {
                        for (int shift : new int[]{16, 8, 0, 24}) zipped.write((color >> shift) & 255);
                    }
                }
            }
            chunk(out, "IDAT", data.toByteArray());
            chunk(out, "IEND", new byte[0]);
        }
        return bytes.toByteArray();
    }

    private static void chunk(DataOutputStream out, String type, byte[] content) throws IOException {
        byte[] key = type.getBytes(StandardCharsets.US_ASCII);
        CRC32 crc = new CRC32();
        crc.update(key);
        crc.update(content);
        out.writeInt(content.length);
        out.write(key);
        out.write(content);
        out.writeInt((int) crc.getValue());
    }
}
