package org.mimikko.launcher.companion;

import android.content.Context;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Random;
import java.util.stream.Stream;

/** Standalone generated inputs only. Creates neither an original catalog nor a replay receipt. */
final class SyntheticPack {
    static final String IDLE = "motions/idle.mimikko.mtn";
    static final String BODY = "motions/probe.mimikko.mtn";
    static final String LIP = "lipsync/probe.mimikko.mtn";
    private static final String VOICE = "sounds/probe.mimikko.ogg";
    private static final String RELEASE = "synthetic-smoke";

    private SyntheticPack() {}

    static ClassicPack load(Context context) throws IOException {
        Path appFiles = Files.createTempDirectory(context.getCacheDir().toPath(), "classic-smoke-");
        try {
            Path release = Files.createDirectories(appFiles.resolve("classic-verified-work").resolve(RELEASE));
            Map<String, ClassicVerifiedFiles.Pin> pins = new LinkedHashMap<>();
            write(pins, release, "meta.json", "{\"id\":\"synthetic\"}");
            write(pins, release, "action_categories.json",
                    "[{\"id\":\"a\",\"machineName\":\"idle\",\"priority\":1},"
                            + "{\"id\":\"b\",\"machineName\":\"tap_probe\",\"priority\":2}]");
            write(pins, release, "actions.json", "[" + action("a", IDLE, null)
                    + "," + action("b", BODY, VOICE) + "]");
            write(pins, release, ClassicVariant.settingKey("test", "base"),
                    "{\"model\":\"../test.moc\",\"physics\":\"../test.physics.json\","
                            + "\"hit_areas\":\"../test.hitarea.json\",\"textures\":[\"textures/mock.png\"]}");
            write(pins, release, "skins/test/test.physics.json", "{}");
            write(pins, release, "skins/test/test.hitarea.json", "{}");

            // Opaque keys for ProbeModel. These are not claimed to decode as Cubism files.
            for (String key : new String[] {IDLE, BODY, LIP, "skins/test/test.moc",
                    "skins/test/base/textures/mock.png"}) {
                write(pins, release, key, new byte[] {0});
            }

            ClassicVerifiedFiles.Pin tone = tonePin(context);
            try (InputStream audio = context.getAssets().open("probe.ogg")) {
                byte[] bytes = bounded(audio, tone.length);
                if (bytes.length != tone.length) throw new IOException("Generated tone length changed");
                stage(release, VOICE, bytes);
            }
            pins.put(VOICE, tone);
            // Uses the real byte/digest checks before parsing. The pin was produced with the
            // generated fixture; it supplies no authority to qualify or register this pack.
            ClassicVerifiedFiles files = ClassicVerifiedFiles.read(appFiles, RELEASE, pins);
            return new ClassicPack(files, "test", "base", "en", 1, "", new Random(1));
        } finally {
            // Test-owned scratch only. Playback uses the verified snapshot, not these paths.
            try (Stream<Path> paths = Files.walk(appFiles)) {
                for (Path path : (Iterable<Path>) paths.sorted(Comparator.reverseOrder())::iterator) {
                    Files.deleteIfExists(path);
                }
            }
        }
    }

    private static ClassicVerifiedFiles.Pin tonePin(Context context) throws IOException {
        try (InputStream input = context.getAssets().open("probe.pin")) {
            String record = new String(bounded(input, 96), StandardCharsets.US_ASCII);
            if (!record.matches("[1-9][0-9]{0,4} [a-f0-9]{64}\\n")) {
                throw new IOException("Invalid generated tone pin");
            }
            int split = record.indexOf(' ');
            int size = Integer.parseInt(record.substring(0, split));
            if (size > 65536) throw new IOException("Unsupported generated tone length");
            return new ClassicVerifiedFiles.Pin(size, record.substring(split + 1, record.length() - 1));
        }
    }

    private static byte[] bounded(InputStream input, int limit) throws IOException {
        ByteArrayOutputStream contents = new ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        for (int count; (count = input.read(buffer)) != -1;) {
            if (count > limit - contents.size()) throw new IOException("Test asset length changed");
            contents.write(buffer, 0, count);
        }
        return contents.toByteArray();
    }

    private static String action(String category, String body, String voice) {
        return "{\"categoryId\":\"" + category + "\",\"servantId\":\"synthetic\",\"motionPath\":\""
                + body + "\",\"soundPath\":" + (voice == null ? "null" : "\"" + voice + "\"")
                + ",\"durMsec\":20000,\"fadeInMsec\":25,\"fadeOutMsec\":25,"
                + "\"salutation\":\"\",\"language\":\"en\",\"level\":1}";
    }

    private static void write(Map<String, ClassicVerifiedFiles.Pin> pins, Path release, String key,
            String value) throws IOException {
        write(pins, release, key, value.getBytes(StandardCharsets.UTF_8));
    }

    private static void write(Map<String, ClassicVerifiedFiles.Pin> pins, Path release, String key,
            byte[] bytes) throws IOException {
        stage(release, key, bytes);
        pins.put(key, new ClassicVerifiedFiles.Pin(bytes.length,
                ClassicVerifiedFiles.hex(ClassicVerifiedFiles.sha256().digest(bytes))));
    }

    private static void stage(Path release, String key, byte[] bytes) throws IOException {
        Path file = release.resolve(key);
        Files.createDirectories(file.getParent());
        Files.write(file, bytes);
    }
}
