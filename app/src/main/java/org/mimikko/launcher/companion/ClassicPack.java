package org.mimikko.launcher.companion;

import android.util.JsonReader;
import android.util.JsonToken;

import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.function.Predicate;

/** Bounded metadata and playback input. Not by itself qualification or readiness. */
final class ClassicPack {
    final ClassicVariant variant;
    final ClassicVisualPack visual;
    final ClassicActions actions;
    final ClassicVoiceProfile profile;
    // The already-proven Home and Assistant readers can share the exact same pack.
    // A different or cold local preparation does not borrow its input history.
    final ClassicSession.Admission admission = new ClassicSession.Admission();
    final ClassicGaze.View originalResetView;
    private final ClassicVerifiedFiles files;
    // L3 keeps this observation on its one live controller, including after a wardrobe reload.
    // Only an admitted L3 client can observe or update it; never retain a pack or surface here.
    private static final ClassicActionTiming.NightHistory night = new ClassicActionTiming.NightHistory();

    // Verified immutable inputs only. Budget every JSON document before native or GL decoding.
    ClassicPack(ClassicVerifiedFiles approved, String skin, String color, String language, int level,
            String nickname, Random random) throws IOException {
        files = approved;
        String setting = ClassicVariant.settingKey(skin, color);
        Map<String, Object> index = decodeIndex(approved, key -> key.equals(setting)
                || key.equals("meta.json") || key.equals("action_categories.json")
                || key.equals("actions.json"));
        variant = new ClassicVariant(index, skin, color);
        originalResetView = ClassicPagePlacement.originalResetView(index.get("meta.json"));
        visual = new ClassicVisualPack(files, variant.geometry);
        profile = new ClassicVoiceProfile(language, level, nickname);
        actions = variant.actions(profile.language, profile.level, profile.salutation, random);
    }

    ClassicActionTiming actionTiming(List<ClassicActionTiming.Band> bands, boolean l3Activities) {
        return l3Activities ? new ClassicActionTiming(bands, night) : new ClassicActionTiming(bands);
    }

    static Map<String, Object> decodeIndex(ClassicVerifiedFiles files, Predicate<String> retains)
            throws IOException {
        Map<String, Object> index = new HashMap<>();
        int[] remaining = {100_000};
        for (String key : files.keys()) {
            if (!key.endsWith(".json")) {
                index.put(key, Boolean.TRUE);
                continue;
            }
            Object value = decodeFile(files, key, remaining);
            index.put(key, retains.test(key) ? value : Boolean.TRUE);
        }
        return index;
    }

    static Object decodeFile(ClassicVerifiedFiles files, String key, int[] remaining)
            throws IOException {
        try (JsonReader reader = new JsonReader(new InputStreamReader(
                files.open(key), StandardCharsets.UTF_8))) {
            Object value = decode(reader, 0, remaining);
            if (reader.peek() != JsonToken.END_DOCUMENT) throw new IOException("Trailing input");
            return value;
        }
    }

    InputStream open(String key) { return files.open(key); }

    int size(String key) { return files.size(key); }

    int readAt(String key, long position, byte[] destination, int offset, int count) {
        return files.readAt(key, position, destination, offset, count);
    }

    private static String bounded(String value) throws IOException {
        if (value.length() > 8192) throw new IOException("Original JSON field too long");
        return value;
    }

    private static Object decode(JsonReader reader, int depth, int[] remaining) throws IOException {
        if (depth > 24 || --remaining[0] < 0) throw new IOException("Original JSON exceeds supported limits");
        switch (reader.peek()) {
            case BEGIN_OBJECT:
                Map<String, Object> fields = new HashMap<>();
                reader.beginObject();
                while (reader.hasNext()) {
                    String name = bounded(reader.nextName());
                    if (fields.containsKey(name)) throw new IOException("Repeated field");
                    fields.put(name, decode(reader, depth + 1, remaining));
                }
                reader.endObject();
                return fields;
            case BEGIN_ARRAY:
                ArrayList<Object> elements = new ArrayList<>();
                reader.beginArray();
                while (reader.hasNext()) elements.add(decode(reader, depth + 1, remaining));
                reader.endArray();
                return elements;
            case STRING:
                return bounded(reader.nextString());
            case NUMBER:
                String value = bounded(reader.nextString());
                try {
                    return Long.valueOf(value);
                } catch (NumberFormatException fractional) {
                    // Extra fields such as view matrix coefficients are not action counts.
                    return new java.math.BigDecimal(value);
                }
            case BOOLEAN:
                return reader.nextBoolean();
            case NULL:
                reader.nextNull();
                return null;
            default:
                throw new IOException("Unexpected character metadata");
        }
    }
}
