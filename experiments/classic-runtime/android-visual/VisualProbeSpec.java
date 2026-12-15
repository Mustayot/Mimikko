package org.mimikko.launcher.companion;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;

/** Fixed private manifest for the test package. No path is accepted in an Intent or argument. */
final class VisualProbeSpec {
    final Path appFiles;
    final String release, skin, color;
    final float[] placement;
    final ClassicGaze.View view;
    final Map<String, ClassicVerifiedFiles.Pin> pins;

    private VisualProbeSpec(Path root, String release, String skin, String color, float[] placement,
            ClassicGaze.View view, Map<String, ClassicVerifiedFiles.Pin> pins) {
        appFiles = root;
        this.release = release;
        this.skin = skin;
        this.color = color;
        this.placement = placement;
        this.view = view;
        this.pins = pins;
    }

    static VisualProbeSpec read(Path root) throws IOException {
        Path path = root.resolve("classic-visual-manifest.txt");
        if (!Files.isRegularFile(path, LinkOption.NOFOLLOW_LINKS)) throw new IOException("No test manifest");
        ByteArrayOutputStream data = new ByteArrayOutputStream();
        try (InputStream input = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
            byte[] buffer = new byte[2048];
            for (int n; (n = input.read(buffer)) != -1;) {
                if (n > 32768 - data.size()) throw new IOException("Test manifest too large");
                data.write(buffer, 0, n);
            }
        }
        String[] lines = new String(data.toByteArray(), StandardCharsets.US_ASCII).split("\\r?\\n");
        if (lines.length < 7 || !"classic-visual-v1".equals(lines[0])) throw new IOException("Bad test manifest");
        String release = ClassicAppearance.checkedId(value(lines[1], "release"));
        String skin = ClassicAppearance.checkedId(value(lines[2], "skin"));
        String color = ClassicAppearance.checkedId(value(lines[3], "color"));
        float[] placement = floats(value(lines[4], "placement"), 16);
        float[] gaze = floats(value(lines[5], "view"), 4);
        Map<String, ClassicVerifiedFiles.Pin> pins = new LinkedHashMap<>();
        for (int i = 6; i < lines.length; i++) {
            String[] pin = lines[i].split(" ", -1);
            if (pin.length != 3 || pins.containsKey(pin[0])) throw new IOException("Bad test file pin");
            pins.put(pin[0], new ClassicVerifiedFiles.Pin(Integer.parseInt(pin[1]), pin[2]));
        }
        return new VisualProbeSpec(root, release, skin, color, placement,
                new ClassicGaze.View(gaze[0], gaze[1], gaze[2], gaze[3]), ClassicVerifiedFiles.pins(pins));
    }

    private static String value(String line, String key) throws IOException {
        if (!line.startsWith(key + "=")) throw new IOException("Missing " + key + " in test manifest");
        return line.substring(key.length() + 1);
    }

    private static float[] floats(String text, int length) throws IOException {
        String[] values = text.split(",", -1);
        if (values.length != length) throw new IOException("Bad transform arity");
        float[] result = new float[length];
        for (int i = 0; i < length; i++) {
            result[i] = Float.parseFloat(values[i]);
            if (!Float.isFinite(result[i])) throw new IOException("Bad transform coefficient");
        }
        return result;
    }
}
