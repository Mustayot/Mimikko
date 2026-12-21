package org.mimikko.launcher.companion;

import java.io.IOException;
import java.io.InputStream;
import java.io.StringReader;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.attribute.BasicFileAttributes;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

/** Data-only handoff. Neither a catalogue nor a hash is proof that media played. */
final class ClassicReviewedCatalog {
    static final String RELEASE = "classic-2_7_6";
    private static final int MAX_BYTES = 1024 * 1024;
    private int remaining = 64;

    interface BackendSource {
        ClassicExport.Backend get(List<ClassicActionTiming.Band> schedule) throws IOException;
    }

    private final Properties fields = new Properties() {
        @Override public synchronized Object put(Object key, Object value) {
            if (containsKey(key)) throw new IllegalArgumentException("Duplicate catalog field");
            return super.put(key, value);
        }
    };

    static ClassicExport.ApprovedCatalog load(Path appFiles, String digest, BackendSource backend)
            throws IOException {
        Path file = appFiles.resolve("classic-original-catalog.properties");
        BasicFileAttributes attrs;
        try {
            attrs = Files.readAttributes(file, BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
        } catch (NoSuchFileException absent) {
            return null; // The configured catalog has not been provisioned on this device.
        }
        if (!attrs.isRegularFile() || attrs.size() < 1 || attrs.size() > MAX_BYTES
                || !ClassicVerifiedFiles.validDigest(digest)) throw new IOException("Reviewed catalog unavailable");
        try (InputStream in = Files.newInputStream(file, LinkOption.NOFOLLOW_LINKS)) {
            byte[] data = ClassicVerifiedFiles.verifiedBytes(in, new ClassicVerifiedFiles.Pin((int) attrs.size(), digest));
            String text = StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(data)).toString();
            ClassicReviewedCatalog reader = new ClassicReviewedCatalog();
            reader.fields.load(new StringReader(text));
            return reader.catalog(appFiles, backend);
        } catch (NoSuchFileException removedBeforeOpen) {
            return null;
        } catch (IllegalArgumentException invalid) {
            throw new IOException("Invalid reviewed catalog", invalid);
        }
    }

    private ClassicExport.ApprovedCatalog catalog(Path appFiles, BackendSource source) throws IOException {
        if (!"1".equals(text("format")) || !"2.7.6".equals(text("release"))
                || !"l3-java-gles-v1".equals(text("runtime"))) {
            throw new IOException("Unsupported catalog release, format or runtime");
        }
        List<ClassicActionTiming.Band> schedule = schedule();
        // Parse and verify every independent receipt before any binding opens media or loads the adapter.
        ClassicExport.Backend backend = (pack, tap, placement, view) ->
                source.get(schedule).bind(pack, tap, placement, view);
        List<ClassicExport.Assistant> roles = new ArrayList<>();
        int count = count("roles", 16);
        for (int i = 1; i <= count; i++) roles.add(role(appFiles, "role." + i + ".", backend));
        if (!fields.isEmpty()) throw new IOException("Unknown catalog fields");
        return ClassicExport.roster(roles);
    }

    private List<ClassicActionTiming.Band> schedule() throws IOException {
        int count = number("bands");
        if (count > 32) throw new IOException("Catalog schedule count");
        List<ClassicActionTiming.Band> result = new ArrayList<>();
        for (int i = 1; i <= count; i++) {
            String key = "band." + i + ".";
            result.add(new ClassicActionTiming.Band(time(key + "start"), time(key + "end"), id(key + "code")));
        }
        return Collections.unmodifiableList(result);
    }

    private LocalTime time(String key) throws IOException {
        String time = text(key);
        if (!time.matches("(?:[01][0-9]|2[0-3]):[0-5][0-9]")) throw new IOException("Invalid schedule time");
        return LocalTime.parse(time);
    }

    private ClassicExport.Assistant role(Path appFiles, String key, ClassicExport.Backend backend)
            throws IOException {
        String servant = id(key + "id"), name = text(key + "name");
        int count = count(key + "voices", 16);
        List<ClassicExport.VoicePackage> voices = new ArrayList<>();
        for (int i = 1; i <= count; i++) {
            String row = key + "voice." + i + ".";
            String voice = id(row + "id");
            String languageLabel = text(row + "languageLabel"), levelLabel = text(row + "levelLabel");
            ClassicVoiceProfile profile = new ClassicVoiceProfile(text(row + "language"),
                    number(row + "level"), text(row + "salutation"));
            ClassicAppearance original = new ClassicAppearance(servant, id(row + "defaultSkin"), id(row + "defaultColor"));
            int size = count(row + "variants", remaining);
            remaining -= size;
            List<ClassicExport.Variant> variants = new ArrayList<>();
            for (int j = 1; j <= size; j++) variants.add(variant(row + "variant." + j + ".", servant, backend));
            ClassicExport.ApprovedCatalog approved = ClassicExport.catalog(appFiles, RELEASE, original, profile,
                    variants, servant, voice);
            voices.add(new ClassicExport.VoicePackage(voice, languageLabel, levelLabel, approved));
        }
        return new ClassicExport.Assistant(name, voices);
    }

    private ClassicExport.Variant variant(String row, String servant, ClassicExport.Backend backend)
            throws IOException {
        ClassicAppearance look = new ClassicAppearance(servant, id(row + "skin"), id(row + "color"));
        String outfit = text(row + "outfit"), color = text(row + "colorLabel");
        float[] placement = vector(row + "placement", 16), view = vector(row + "view", 4);
        String swatch = optional(row + "swatchArgb");
        if (swatch != null && !swatch.matches("[a-fA-F0-9]{8}")) throw new IOException("Invalid catalog swatch");
        Integer argb = swatch == null ? null : Integer.parseUnsignedInt(swatch, 16);
        Map<String, ClassicVerifiedFiles.Pin> pins = new LinkedHashMap<>();
        int count = count(row + "files", 800);
        for (int i = 1; i <= count; i++) {
            String[] pin = text(row + "file." + i).split(" ", -1);
            if (pin.length != 3 || pins.put(pin[0],
                    new ClassicVerifiedFiles.Pin(nonnegative(pin[1]), pin[2])) != null) {
                throw new IOException("Invalid catalog file record");
            }
        }
        ClassicPlaybackProof proof = new ClassicPlaybackProof(id(row + "receipt.id"), text(row + "receipt.digest"),
                order(row + "idle."), id(row + "tapName"), order(row + "tap."));
        return new ClassicExport.Variant(look, outfit, color, argb, pins, placement,
                new ClassicGaze.View(view[0], view[1], view[2], view[3]), proof, backend);
    }

    private ClassicSession.Order order(String key) throws IOException {
        return new ClassicSession.Order(number(key + "priority"), number(key + "duration"),
                optional(key + "voice"), optional(key + "lip"), text(key + "body"),
                number(key + "fadeIn"), number(key + "fadeOut"));
    }

    private String optional(String name) throws IOException {
        String value = (String) fields.remove(name);
        if (value != null && (value.trim().isEmpty() || value.length() > 2048
                || value.chars().anyMatch(Character::isISOControl))) throw new IOException("Invalid catalog field");
        return value;
    }

    private String text(String name) throws IOException {
        String value = optional(name);
        if (value == null) throw new IOException("Missing catalog field");
        return value;
    }

    private String id(String name) throws IOException { return ClassicAppearance.checkedId(text(name)); }
    private int number(String name) throws IOException { return nonnegative(text(name)); }

    private static int nonnegative(String value) throws IOException {
        int result = Integer.parseInt(value);
        if (result < 0) throw new IOException("Negative catalog number");
        return result;
    }

    private int count(String name, int max) throws IOException {
        int count = number(name);
        if (count < 1 || count > max) throw new IOException("Catalog row count");
        return count;
    }

    private float[] vector(String name, int size) throws IOException {
        String[] parts = text(name).split(",", -1);
        if (parts.length != size) throw new IOException("Catalog transform dimensions");
        float[] values = new float[size];
        for (int i = 0; i < size; i++) {
            values[i] = Float.parseFloat(parts[i]);
            if (!Float.isFinite(values[i])) throw new IOException("Non-finite catalog transform");
        }
        return values;
    }
}
